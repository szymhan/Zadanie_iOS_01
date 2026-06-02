//
//  ContentView.swift
//  Zadanie_iOS_01
//
//  Created by Szymon Hanzel on 01/06/2026.
//

import SwiftUI

struct ContentView: View {
    private let service = ProjectsService()

    @State private var projects: [InterviewProjectModel] = []
    @State private var isLoading = false
    @State private var message: String?

    var body: some View {
        NavigationStack {
            List {
                if isLoading {
                    ProgressView("Loading projects")
                }

                if let message {
                    Text(message)
                        .foregroundStyle(.secondary)
                }

                ForEach(projects) { project in
                    NavigationLink(value: project) {
                        ProjectRow(project: project)
                    }
                }
            }
            .navigationTitle("Projects")
            .toolbar {
                Button("Reload") {
                    loadProjects()
                }
            }
            .navigationDestination(for: InterviewProjectModel.self) { project in
                ProjectDetailView(project: project)
            }
            .refreshable {
                loadProjects()
            }
            .onAppear {
                loadProjects()
            }
        }
    }

    private func loadProjects() {
        isLoading = true
        message = nil

        do {
            projects = try await service.fetchProjects()
        } catch {
            message = "Could not load projects. Pull to retry."
        }

        isLoading = false
    }
}

#Preview {
    ContentView()
}
