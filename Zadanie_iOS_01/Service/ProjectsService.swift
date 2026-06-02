struct ProjectsService {
    func fetchProjects() async throws -> [InterviewProjectModel] {
        try await Task.sleep(for: .milliseconds(700))

        return [
            .init(
                id: 1,
                title: "Offline invoices",
                owner: "Finance",
                status: .inProgress,
                summary: "Cache invoice drafts locally and sync them after the device regains connectivity."
            ),
            .init(
                id: 2,
                title: "Receipt scanner",
                owner: "Expenses",
                status: .planned,
                summary: "Add a camera-based receipt capture flow with lightweight validation before upload."
            ),
            .init(
                id: 3,
                title: "Approval timeline",
                owner: "Operations",
                status: .done,
                summary: "Show every approval step in chronological order with the responsible person and timestamp."
            )
        ]
    }
}
