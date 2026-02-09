//
//  GrenadeDetailView.swift
//  cs2App
//
//  Created by Meyrambek Turegeldiev on 08.02.2026.
//

import SwiftUI

struct GrenadeDetailView: View {
    let grenade: Grenade
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Имитация видеоплеера
                ZStack {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.black)
                        .frame(height: 220)
                    
                    Image(systemName: "play.circle.fill")
                        .font(.system(size: 60))
                        .foregroundColor(.white)
                }
                
                HStack {
                    Text(grenade.name)
                        .font(.title).bold()
                    
                    Spacer()
                    
                    // Бейдж типа гранаты
                    Text(grenade.type.rawValue)
                        .font(.caption)
                        .fontWeight(.bold)
                        .padding(8)
                        .background(grenade.type.color.opacity(0.2))
                        .foregroundColor(grenade.type.color)
                        .cornerRadius(8)
                }
                
                Divider()
                
                Text("How to throw:")
                    .font(.headline)
                
                Text(grenade.description)
                    .font(.body)
                    .foregroundColor(.secondary)
                    .padding(.bottom)
                
                Spacer()
            }
            .padding()
        }
        .navigationTitle("Lineup Details")
    }
}
