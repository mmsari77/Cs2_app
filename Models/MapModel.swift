//
//  MapModel.swift
//  cs2App
//
//  Created by Meyrambek Turegeldiev on 08.02.2026.
//

import Foundation

struct MapModel: Identifiable {
    let id = UUID()
    let name: String
    let imageName: String // Имя картинки в Assets
}

// Данные для списка карт
extension MapModel {
    static let allMaps: [MapModel] = [
        MapModel(name: "Mirage", imageName: "mirage_icon"),
        MapModel(name: "Dust 2", imageName: "dust2_icon"),
        MapModel(name: "Inferno", imageName: "inferno_icon"),
        MapModel(name: "Nuke", imageName: "nuke_icon"),
        MapModel(name: "Overpass", imageName: "overpass_icon"),
        MapModel(name: "Vertigo", imageName: "vertigo_icon"),
        MapModel(name: "Ancient", imageName: "ancient_icon")
    ]
}
