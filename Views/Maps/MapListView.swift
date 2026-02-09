//
//  MapListView.swift
//  cs2App
//
//  Created by Meyrambek Turegeldiev on 08.02.2026.
//

import SwiftUI

struct MapListView: View {
    @ObservedObject var viewModel: MapsViewModel
    
    // Список карт (можно тоже вынести в модель, но для простоты здесь)
    let availableMaps = ["Mirage", "Dust 2", "Inferno", "Nuke", "Overpass", "Ancient", "Vertigo"]
    
    var body: some View {
        VStack {
            if viewModel.isLoading {
                ProgressView("Loading Tactics...") // UI State: Loading
                    .scaleEffect(1.5)
            } else if let error = viewModel.errorMessage {
                Text(error) // UI State: Error
                    .foregroundColor(.red)
            } else {
                List {
                    ForEach(availableMaps, id: \.self) { mapName in
                        NavigationLink(destination: InteractiveMapView(mapName: mapName, viewModel: viewModel)) {
                            HStack {
                                // Заглушка для картинки карты (нужно добавить в Assets)
                                Image(systemName: "map")
                                    .resizable()
                                    .frame(width: 50, height: 50)
                                    .cornerRadius(8)
                                    .foregroundColor(.gray)
                                
                                Text(mapName)
                                    .font(.headline)
                                    .padding(.leading, 10)
                            }
                            .padding(.vertical, 8)
                        }
                    }
                }
                .listStyle(.plain)
            }
        }
        .navigationTitle("CS2 Maps")
        .onAppear {
            viewModel.loadGrenades() // Загрузка данных при появлении
        }
    }
}
