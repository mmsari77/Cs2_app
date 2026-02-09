//
//  MainTabView.swift
//  cs2App
//
//  Created by Meyrambek Turegeldiev on 08.02.2026.
//


import SwiftUI
import Combine

// MARK: - Temporary stubs to fix "Cannot find in scope" errors
// Remove these when real implementations exist

final class MapsViewModel: ObservableObject {}
final class NotesViewModel: ObservableObject {}

struct MapListView: View {
    @ObservedObject var viewModel: MapsViewModel
    var body: some View {
        Text("Maps Screen")
    }
}

struct NotesListView: View {
    @ObservedObject var viewModel: NotesViewModel
    var body: some View {
        Text("Notes Screen")
    }
}

struct MainTabView: View {
    // Инициализация ViewModel
    @StateObject private var mapsViewModel = MapsViewModel()
    @StateObject private var notesViewModel = NotesViewModel()
    
    var body: some View {
        TabView {
            // Вкладка 1: Карты
            NavigationStack {
                MapListView(viewModel: mapsViewModel)
            }
            .tabItem {
                Label("Maps", systemImage: "map.fill")
            }
            
            // Вкладка 2: Заметки
            NavigationStack {
                NotesListView(viewModel: notesViewModel)
            }
            .tabItem {
                Label("My Strat Book", systemImage: "notebook.fill")
            }
        }
        .accentColor(.orange)
        .preferredColorScheme(.dark)
    }
}
