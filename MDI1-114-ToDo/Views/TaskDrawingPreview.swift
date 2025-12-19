//
//  TaskDrawingPreview.swift
//  ToDo
//
//  Created by Christian Bonilla on 19/12/25.
//

import SwiftUI
import PencilKit

struct TaskDrawingPreview: View {
    let drawingData: Data?

    var body: some View {
        if let data = drawingData,
           let drawing = try? PKDrawing(data: data) {
            Image(uiImage: drawing.image(from: drawing.bounds, scale: 1.0))
                .resizable()
                .scaledToFit()
        } else {
            Image(systemName: "pencil.tip")
                .foregroundStyle(.gray)
        }
    }
}
