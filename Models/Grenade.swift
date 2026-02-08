//
//  Grenade.swift
//  cs2App
//
//  Created by Meyrambek Turegeldiev on 08.02.2026.
//

import Foundation

enum GrenadeType: String, Codable, CaseIterable {
    case smoke = "Smoke"
    case flash = "Flash"
    case molotov = "Molotov"
}

struct Grenade: Identifiable, Codable {
    let id: String
    let name: String        // Название (например "Stairs")
    let type: GrenadeType   // Тип
    let x: Double           // Координата X (0.0 - 1.0)
    let y: Double           // Координата Y (0.0 - 1.0)
    let videoUrl: String
    let description: String
}
