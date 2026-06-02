import SwiftUI

struct InterviewProjectModel: Identifiable, Hashable {
    let id: Int
    let title: String
    let owner: String
    let status: ProjectStatus
    let summary: String
}

enum ProjectStatus: String {
    case planned = "Planned"
    case inProgress = "In progress"
    case done = "Done"

    var color: Color {
        switch self {
        case .planned:
            .blue
        case .inProgress:
            .orange
        case .done:
            .green
        }
    }
}
