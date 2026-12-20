import Foundation

/// Bounds background AX discovery without retaining AX objects or forgetting
/// a process that previously published a menu extra. Explicit user actions can
/// still request a full inventory immediately.
struct MenuBarInventoryRefreshPolicy {
    struct Application: Hashable, Sendable {
        let processIdentifier: pid_t
        let bundleIdentifier: String
        let launchDate: Date?
    }

    struct Selection: Sendable {
        let applications: Set<Application>
        let runningApplications: Set<Application>
        let isFullSweep: Bool
        let startedAt: TimeInterval
    }

    private let discoveryGrace: TimeInterval
    private let fullSweepInterval: TimeInterval
    private var firstObservedAt: [Application: TimeInterval] = [:]
    private var knownMenuExtraApplications: Set<Application> = []
    private var lastFullSweep: TimeInterval?
    private(set) var runningApplications: Set<Application> = []

    func importRevalidationApplications(
        among applications: Set<Application>
    ) -> Set<Application> {
        applications.filter {
            $0.bundleIdentifier == "com.apple.MenuBarAgent"
                || knownMenuExtraApplications.contains($0)
        }
    }

    init(
        discoveryGrace: TimeInterval = 30,
        fullSweepInterval: TimeInterval = 30
    ) {
        precondition(discoveryGrace.isFinite && discoveryGrace > 0)
        precondition(fullSweepInterval.isFinite && fullSweepInterval > 0)
        self.discoveryGrace = discoveryGrace
        self.fullSweepInterval = fullSweepInterval
    }

    mutating func selection(
        runningApplications applications: [Application],
        now: TimeInterval,
        force: Bool = false,
        discoveryOnly: Bool = false
    ) -> Selection {
        runningApplications = Set(applications)
        firstObservedAt = firstObservedAt.filter {
            runningApplications.contains($0.key)
        }
        knownMenuExtraApplications.formIntersection(runningApplications)
        for application in applications where firstObservedAt[application] == nil {
            firstObservedAt[application] = now
        }
        let isFullSweep = force || lastFullSweep.map {
            now - $0 >= fullSweepInterval
        } ?? true
        let known = importRevalidationApplications(among: runningApplications)
        let selected = runningApplications.filter { application in
            if isFullSweep { return true }
            if known.contains(application) { return !discoveryOnly }
            return now - (firstObservedAt[application] ?? now) < discoveryGrace
        }
        return Selection(
            applications: selected,
            runningApplications: runningApplications,
            isFullSweep: isFullSweep,
            startedAt: now
        )
    }

    mutating func recordCompletion(
        of selection: Selection,
        completedApplications: Set<Application>,
        applicationsWithMenuExtras: Set<Application>
    ) {
        // A transient AX failure must not stop the next background refresh of
        // a known menu-extra owner. Forget it only when its process exits.
        knownMenuExtraApplications.formUnion(
            applicationsWithMenuExtras
                .intersection(completedApplications)
                .intersection(runningApplications)
        )
        if selection.isFullSweep,
           completedApplications.isSuperset(of: selection.applications) {
            lastFullSweep = selection.startedAt
        }
    }

    /// A completed empty scan replaces that process's old snapshots, while a
    /// cancelled/incomplete process scan supplies no entry and preserves them.
    /// Generation keys discard terminated or reused PIDs before any merge.
    static func merging<Value>(
        _ scanned: [Application: [Value]],
        into cached: [Application: [Value]],
        runningApplications: Set<Application>
    ) -> [Application: [Value]] {
        var merged = cached.filter { runningApplications.contains($0.key) }
        for (application, snapshots) in scanned
            where runningApplications.contains(application) {
            merged[application] = snapshots
        }
        return merged
    }
}

/// Only the panel may reuse an old image. Never publish its frame as a live
/// AX result for capture, hit testing, or event forwarding.
struct MenuBarImageRetentionPolicy {
    typealias Application = MenuBarInventoryRefreshPolicy.Application
    private var emptyReads: [Application: Int] = [:]

    mutating func retainedOwners(
        cached: Set<Application>,
        observed: Set<Application>,
        running: Set<Application>,
        incomplete: Set<Application>
    ) -> Set<Application> {
        var next: [Application: Int] = [:]
        let observedBundles = Set(observed.map(\.bundleIdentifier))
        for owner in cached.intersection(running) {
            guard owner.launchDate != nil, !owner.bundleIdentifier.isEmpty,
                  !observedBundles.contains(owner.bundleIdentifier) else { continue }
            // A failed read cannot confirm removal. Allow two complete but
            // empty polls while an application rebuilds its menu bar.
            next[owner] = incomplete.contains(owner) ? 0 : min(3, (emptyReads[owner] ?? 0) + 1)
        }
        emptyReads = next
        return Set(next.filter { $0.value < 3 }.keys)
    }
}
