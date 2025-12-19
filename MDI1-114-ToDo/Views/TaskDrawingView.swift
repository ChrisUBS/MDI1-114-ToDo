//
//  TaskDrawingView.swift
//  ToDo
//
//  Created by Christian Bonilla on 19/12/25.
//

import SwiftUI
import PencilKit

struct TaskDrawingView: View {
    @Binding var task: TaskItem
    @Environment(\.dismiss) private var dismiss

    @State private var canvasView = PKCanvasView()
    @State private var toolPicker = PKToolPicker()

    var body: some View {
        VStack(spacing: 0) {
            CanvasView(
                canvasView: $canvasView,
                toolPicker: $toolPicker
            )
            .onAppear {
                loadDrawing()
                setUpToolPicker()
            }
        }
        .navigationTitle("Task Drawing")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            // Clear
            ToolbarItem(placement: .navigationBarLeading) {
                Button {
                    clearDrawing()
                } label: {
                    Label("Clear", systemImage: "trash")
                }
                .keyboardShortcut("k", modifiers: .command)
            }

            // Undo / Redo
            ToolbarItemGroup(placement: .navigationBarTrailing) {
                Button {
                    undo()
                } label: {
                    Image(systemName: "arrow.uturn.backward")
                }
                .keyboardShortcut("z", modifiers: .command)

                Button {
                    redo()
                } label: {
                    Image(systemName: "arrow.uturn.forward")
                }
                .keyboardShortcut("z", modifiers: [.command, .shift])
            }
        }
        .onDisappear {
            saveDrawing()
        }
    }

    // MARK: - PencilKit Helpers

    private func setUpToolPicker() {
        DispatchQueue.main.async {
            toolPicker.setVisible(true, forFirstResponder: canvasView)
            toolPicker.addObserver(canvasView)
            canvasView.becomeFirstResponder()
        }
    }

    private func loadDrawing() {
        if let data = task.drawingData,
           let drawing = try? PKDrawing(data: data) {
            canvasView.drawing = drawing
        }
    }

    private func saveDrawing() {
        task.drawingData = canvasView.drawing.dataRepresentation()
    }

    private func clearDrawing() {
        canvasView.drawing = PKDrawing()
    }

    private func undo() {
        canvasView.undoManager?.undo()
    }

    private func redo() {
        canvasView.undoManager?.redo()
    }
}
