//
//  DragDropView.swift
//  boringNotch
//
//  Created by Richard Kunkli on 2024. 10. 19..
//

import AppKit
import SwiftUI

class DragDropView: NSView {
    var onDragEntered: () -> Void = {}
    var onDragExited: () -> Void = {}
    var onDrop: () -> Void = {}

    override init(frame frameRect: NSRect) {
        super.init(frame: frameRect)
        registerForDraggedTypes([.fileURL])
    }

    @available(*, unavailable)
    required init?(coder _: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func draggingEntered(_: NSDraggingInfo) -> NSDragOperation {
        onDragEntered()
        return .copy
    }

    override func draggingExited(_: NSDraggingInfo?) {
        onDragExited()
    }

    override func performDragOperation(_: NSDraggingInfo) -> Bool {
        onDrop()
        return true
    }
}

struct DragDropViewRepresentable: NSViewRepresentable {
    @Binding var isTargeted: Bool
    var onDrop: () -> Void

    func makeNSView(context _: Context) -> DragDropView {
        let view = DragDropView()
        view.onDragEntered = { isTargeted = true }
        view.onDragExited = { isTargeted = false }
        view.onDrop = onDrop

        view.autoresizingMask = [.width, .height]

        return view
    }

    func updateNSView(_: DragDropView, context _: Context) {}
}
