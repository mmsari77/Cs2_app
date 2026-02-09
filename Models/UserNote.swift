//
//  UserNote.swift
//  cs2App
//
//  Created by Meyrambek Turegeldiev on 08.02.2026.
//

import Foundation

// Модель для пользовательской заметки
struct UserNote: Identifiable, Codable {
    var id: UUID = UUID()       // Уникальный ID для List
    var title: String           // Название (например, "My Fast Cat Smoke")
    var map: String             // Карта
    var isJumpthrow: Bool       // Нужен ли Jumpthrow бинд
    var dateCreated: Date       // Дата создания
    var content: String         // Описание тактики
}
