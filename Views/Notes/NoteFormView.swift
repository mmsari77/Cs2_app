//
//  NoteFormView.swift
//  cs2App
//
//  Created by Meyrambek Turegeldiev on 08.02.2026.
//

import SwiftUI

struct NoteFormView: View {
    @Environment(\.dismiss) var dismiss // Чтобы закрыть окно
    @ObservedObject var viewModel: NotesViewModel
    
    // Локальные состояния формы
    @State private var title = ""
    @State private var selectedMap = "Mirage"
    @State private var isJumpthrow = false
    @State private var content = ""
    @State private var date = Date()
    
    let mapOptions = ["Mirage", "Dust 2", "Inferno", "Nuke", "Overpass", "Ancient", "Vertigo"]
    
    var body: some View {
        NavigationView {
            Form {
                // Секция 1: Основное
                Section(header: Text("Lineup Info")) {
                    TextField("Title (e.g. Window Smoke)", text: $title)
                    
                    Picker("Select Map", selection: $selectedMap) {
                        ForEach(mapOptions, id: \.self) { map in
                            Text(map).tag(map)
                        }
                    }
                }
                
                // Секция 2: Детали (Toggle, DatePicker)
                Section(header: Text("Details")) {
                    Toggle("Jumpthrow Bind Required", isOn: $isJumpthrow)
                        .toggleStyle(SwitchToggleStyle(tint: .orange))
                    
                    DatePicker("Date Created", selection: $date, displayedComponents: .date)
                }
                
                // Секция 3: Описание (TextEditor)
                Section(header: Text("Description")) {
                    TextEditor(text: $content)
                        .frame(height: 120)
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                        )
                }
            }
            .navigationTitle("New Strategy")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        // Вызов функции ViewModel (Create)
                        viewModel.addNote(
                            title: title,
                            map: selectedMap,
                            isJumpthrow: isJumpthrow,
                            content: content,
                            date: date
                        )
                        dismiss() // Закрыть окно
                    }
                    .disabled(title.isEmpty) // Валидация
                }
            }
        }
    }
}
