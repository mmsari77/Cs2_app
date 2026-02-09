//
//  cs2AppApp.swift
//  cs2App
//
//  Created by Meyrambek Turegeldiev on 08.02.2026.
//

import SwiftUI

@main
struct cs2AppApp: App {
    var body: some Scene {
        WindowGroup {
            // ИСПРАВЛЕНИЕ: Вызываем MainTabView вместо ContentView
            MainTabView()
                .preferredColorScheme(.dark) // Темная тема CS2
        }
    }
}
