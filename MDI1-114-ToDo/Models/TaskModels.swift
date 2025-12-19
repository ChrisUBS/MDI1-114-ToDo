//
//  TaskModels.swift
//  MDI1-114-ToDo
//
//  Created by Christian Bonilla on 09/12/25.
//

import Foundation
import PencilKit

struct TaskItem: Identifiable, Hashable, Codable {
    var id = UUID()
    // Stores the PencilKit drawing as Data
    var drawingData: Data?
    var isCompleted: Bool = false
}

struct TaskGroup: Identifiable, Hashable, Codable {
    var id = UUID()
    var title: String
    var symbolName: String
    var tasks: [TaskItem]
}

// MARK: - MOCK DATA
extension TaskGroup {
    static let sampleData: [TaskGroup] = [
        TaskGroup(
            title: "Groceries",
            symbolName: "storefront.circle.fill",
            tasks: [
                TaskItem(drawingData: nil)
            ]
        ),
        TaskGroup(
            title: "Home",
            symbolName: "house.fill",
            tasks: [
                TaskItem(drawingData: nil, isCompleted: true)
            ]
        )
    ]
}
