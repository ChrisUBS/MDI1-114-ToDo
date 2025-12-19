//
//  TaskGroupDetailView.swift
//  MDI1-114-ToDo
//
//  Created by Christian Bonilla on 09/12/25.
//

import SwiftUI

struct TaskGroupDetailView: View {
    @Binding var groups: TaskGroup
    @Environment(\.horizontalSizeClass) var sizeClass
    
    var body: some View {
        VStack {
            List {
                if sizeClass == .regular {
                    GroupStatsView(tasks: groups.tasks)
                }
                ForEach($groups.tasks) { $task in
                    NavigationLink {
                        TaskDrawingView(task: $task)
                    } label: {
                        HStack {
                            TaskDrawingPreview(drawingData: task.drawingData)
                                .frame(width: 60, height: 60)
                                .background(Color.gray.opacity(0.2))
                                .clipShape(RoundedRectangle(cornerRadius: 8))

                            Text(task.isCompleted ? "Completed" : "Tap to draw")
                                .foregroundStyle(task.isCompleted ? .secondary : .primary)

                            Spacer()

                            Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                                .foregroundStyle(task.isCompleted ? .cyan : .gray)
                                .onTapGesture {
                                    withAnimation {
                                        task.isCompleted.toggle()
                                    }
                                }
                        }
                    }
                }
                .onDelete { indexSet in
                    groups.tasks.remove(atOffsets: indexSet)
                }
            }
        }
        .ignoresSafeArea(.container, edges: .bottom)
        .navigationTitle(groups.title)
        .toolbar {
            Button("Add Task") {
                withAnimation {
                    groups.tasks.append(TaskItem(drawingData: nil))
                }
            }
        }
    }
}
