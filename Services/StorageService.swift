//
//  StorageService.swift
//  cs2App
//
//  Created by Meyrambek Turegeldiev on 08.02.2026.
//

import Foundation

// Класс для сохранения данных (Data Persistence)
class StorageService {
    
    private let key = "user_notes_storage_key"
    
    // Сохранение массива заметок
    func saveNotes(_ notes: [UserNote]) {
        // Кодируем [UserNote] в JSON (Data)
        if let encoded = try? JSONEncoder().encode(notes) {
            UserDefaults.standard.set(encoded, forKey: key)
            print("Data saved successfully!")
        }
    }
    
    // Загрузка массива заметок
    func loadNotes() -> [UserNote] {
        // Пытаемся получить Data из UserDefaults
        guard let data = UserDefaults.standard.data(forKey: key) else {
            return [] // Если данных нет, возвращаем пустой массив
        }
        
        // Декодируем обратно в массив [UserNote]
        if let decoded = try? JSONDecoder().decode([UserNote].self, from: data) {
            return decoded
        }
        
        return []
    }
    
    // Очистка данных (на всякий случай, если нужно будет реализовать кнопку "Reset")
    func clearAll() {
        UserDefaults.standard.removeObject(forKey: key)
    }
}
