//
//  NotesListView.swift
//  cs2App
//
//  Created by Meyrambek Turegeldiev on 08.02.2026.
//

import SwiftUI

struct NotesListView: View {
    @ObservedObject var viewModel: NotesViewModel
    @State private var showingForm = false // State для открытия формы
    
    var body: some View {
        ZStack {
            if viewModel.userNotes.isEmpty {
                VStack {
                    Image(systemName: "note.text.badge.plus")
                        .font(.largeTitle)
                        .foregroundColor(.gray)
                    Text("No strategies yet.\nAdd your first one!")
                        .multilineTextAlignment(.center)
                        .foregroundColor(.secondary)
                        .padding()
                }
            } else {
                List {
                    ForEach(viewModel.userNotes) { note in
                        VStack(alignment: .leading, spacing: 5) {
                            Text(note.title)
                                .font(.headline)
                                .foregroundColor(.primary)
                            
                            HStack {
                                Text(note.map)
                                    .font(.caption)
                                    .padding(4)
                                    .background(Color.gray.opacity(0.2))
                                    .cornerRadius(4)
                                
                                if note.isJumpthrow {
                                    Text("Jumpthrow")
                                        .font(.caption)
                                        .foregroundColor(.blue)
                                }
                                Spacer()
                                Text(note.dateCreated, style: .date)
                                    .font(.caption2)
                                    .foregroundColor(.gray)
                            }
                        }
                        .padding(.vertical, 4)
                    }
                    // Удаление свайпом (Требование CRUD: Delete)
                    .onDelete(perform: viewModel.deleteNote)
                }
            }
        }
        .navigationTitle("My Strat Book")
        .toolbar {
            Button(action: { showingForm = true }) {
                Image(systemName: "plus.circle.fill")
                    .font(.title2)
            }
        }
        // Модальное окно создания (Требование CRUD: Create)
        .sheet(isPresented: $showingForm) {
            NoteFormView(viewModel: viewModel)
        }
    }
}
