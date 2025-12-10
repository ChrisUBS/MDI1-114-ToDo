//
//  ContentView.swift
//  MDI1-114-ToDo
//
//  Created by Christian Bonilla on 09/12/25.
//

import SwiftUI

struct ContentView: View {
    @State private var taskGroups = TaskGroup.sampleData // See MockData
    @State private var selectedGroup: TaskGroup? // Selected group
    @State private var columnVisibility: NavigationSplitViewVisibility = .all // Navigation side panel
    
    var body: some View {
        NavigationSplitView(columnVisibility: $columnVisibility) {
            List(selection: $selectedGroup) {
                ForEach(taskGroups) { group in
                    NavigationLink(value: group) {
                        Label(group.title, systemImage: group.symbolName)
                    }
                }
            }
            .navigationTitle("ToDo App")
            .listStyle(.sidebar)
        } detail: {
            if let group = selectedGroup {
                if let index = taskGroups.firstIndex(where: { $0.id == group.id }) {
                    TaskGroupDetailView(groups: $taskGroups[index])
                }
            } else {
                ContentUnavailableView("Select a Group" , systemImage: "sidebar.left")
            }
        }
    }
}
