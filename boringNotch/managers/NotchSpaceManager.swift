//
//  NotchSpaceManager.swift
//  boringNotch
//
//  Created by Alexander on 2024-10-27.
//

import Foundation

class NotchSpaceManager {
    static let shared = NotchSpaceManager()
    let notchSpace: CGSSpace
    private var eventTap: CFMachPort?
    private var runLoopSource: CFRunLoopSource?

    private init() {
        notchSpace = CGSSpace(level: 2_147_483_647) // Max level
    }
}
