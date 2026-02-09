//
//  NotesViewModel.swift
//  cs2App
//
//  Created by Meyrambek Turegeldiev on 08.02.2026.
//

import Foundation
import SwiftUI

class NotesViewModel: ObservableObject {
    
    // Массив заметок пользователя.
    // didSet срабатывает каждый раз, когда массив меняется -> сохраняем в память.
    @Published var userNotes: [UserNote] = [] {
        didSet {
            storageService.saveNotes(userNotes)
        }
    }
    
    // Ссылка на сервис хранения (Persistence Layer)
    private let storageService = StorageService()
    
    // Инициализатор: при создании ViewModel сразу загружаем сохраненные данные
    init() {
        self.userNotes = storageService.loadNotes()
    }
    
    // MARK: - CRUD Operations
    
    // CREATE: Добавление новой заметки
    func addNote(title: String, map: String, isJumpthrow: Bool, content: String, date: Date) {
        let newNote = UserNote(
            id: UUID(),
            title: title,
            map: map,
            isJumpthrow: isJumpthrow,
            dateCreated: date,
            content: content
        )
        
        // Требование 5.2: UI Animation (withAnimation)
        withAnimation(.spring()) {
            // Вставляем новую заметку в начало списка
            userNotes.insert(newNote, at: 0)
        }
    }
    
    // DELETE: Удаление заметки (используется в List .onDelete)
    func deleteNote(at offsets: IndexSet) {
        withAnimation(.easeOut) {
            userNotes.remove(atOffsets: offsets)
        }
    }
    
    // UPDATE: (Опционально) Можно добавить функцию редактирования
    func updateNote(note: UserNote) {
        if let index = userNotes.firstIndex(where: { $0.id == note.id }) {
            userNotes[index] = note
        }
    }
}
