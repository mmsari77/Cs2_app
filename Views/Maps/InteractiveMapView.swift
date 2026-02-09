//
//  InteractiveMapView.swift
//  cs2App
//
//  Created by Meyrambek Turegeldiev on 08.02.2026.
//

import SwiftUI

struct InteractiveMapView: View {
    let mapName: String
    @ObservedObject var viewModel: MapsViewModel
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                // 1. ФОН КАРТЫ
                // В Assets должны быть картинки с именами "Mirage_radar", "Dust 2_radar" и т.д.
                // Пока ставим заглушку Rectangle
                Color.gray.opacity(0.2)
                    .ignoresSafeArea()
                
                Image(systemName: "map") // Замени на Image("\(mapName)_radar")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: geometry.size.width)
                    .opacity(0.3) // Прозрачность для примера
                
                // 2. КНОПКИ ГРАНАТ (Смоки, Флешки)
                // Фильтруем гранаты только для текущей карты
                ForEach(viewModel.getGrenades(for: mapName)) { grenade in
                    NavigationLink(destination: GrenadeDetailView(grenade: grenade)) {
                        GrenadeMarker(type: grenade.type) // Компонент кнопки
                    }
                    .position(
                        x: geometry.size.width * grenade.x,
                        y: geometry.size.height * grenade.y
                    )
                    // Анимация появления (Требование 5: Animation)
                    .transition(.scale)
                }
            }
        }
        .navigationTitle(mapName)
        .navigationBarTitleDisplayMode(.inline)
    }
}
