//
//  MapsViewModel.swift
//  cs2App
//
//  Created by Meyrambek Turegeldiev on 08.02.2026.
//

import Foundation
import SwiftUI

// @MainActor гарантирует, что обновление UI происходит в главном потоке (важно для Networking)
@MainActor
class MapsViewModel: ObservableObject {
    
    // @Published свойства автоматически обновляют View при изменении
    @Published var grenades: [Grenade] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    
    // Ссылка на сервис данных (Networking Layer)
    private let dataService = DataService()
    
    // Функция загрузки данных (вызывается при старте приложения)
    func loadGrenades() {
        self.isLoading = true
        self.errorMessage = nil
        
        // Asynchronous Task (Networking Requirement 3.1)
        Task {
            do {
                // Пытаемся получить данные из сервиса
                let fetchedData = try await dataService.fetchGrenades()
                
                // Если успешно — обновляем массив
                self.grenades = fetchedData
                self.isLoading = false
            } catch {
                // Если ошибка — показываем сообщение пользователю
                self.errorMessage = "Failed to load data: \(error.localizedDescription)"
                self.isLoading = false
            }
        }
    }
    
    // Функция фильтрации (Requirement 2.2: Closure-based operation)
    // Возвращает только те гранаты, которые относятся к выбранной карте
    func getGrenades(for map: String) -> [Grenade] {
        return grenades.filter { grenade in
            return grenade.mapName == map
        }
    }
}
