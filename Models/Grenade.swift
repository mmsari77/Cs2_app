import Foundation
import SwiftUI

// Перечисление типов гранат (Enum)
// CaseIterable позволяет использовать их в Picker (например, в фильтрах)
enum UtilityType: String, Codable, CaseIterable, Identifiable {
    case smoke = "Smoke"
    case flash = "Flash"
    case molotov = "Molotov"
    case he = "HE Grenade"
    
    var id: String { self.rawValue }
    
    // Вычисляемое свойство для иконки (SF Symbols)
    var icon: String {
        switch self {
        case .smoke: return "cloud.fill"     // Облако для смока
        case .flash: return "bolt.fill"      // Молния для флешки
        case .molotov: return "flame.fill"   // Огонь для молотова
        case .he: return "burst.fill"
        }
    }
    
    // Вычисляемое свойство для цвета
    var color: Color {
        switch self {
        case .smoke: return .gray
        case .flash: return .yellow
        case .molotov: return .orange
        case .he: return .green
        }
    }
}

// Основная модель данных (Struct)
struct Grenade: Identifiable, Codable {
    var id: String
    let mapName: String      // Название карты (Mirage, Dust 2)
    let name: String         // Название раскидки (Window Smoke)
    let type: UtilityType    // Тип (Smoke, Flash...)
    
    // Координаты на карте (от 0.0 до 1.0)
    // Используются в GeometryReader для расстановки кнопок
    let x: Double
    let y: Double
    
    let description: String  // Текстовое описание
    let videoURL: String     // Ссылка на видео
}
