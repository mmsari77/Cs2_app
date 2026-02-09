//
//  GrenadeMarker.swift
//  cs2App
//
//  Created by Meyrambek Turegeldiev on 08.02.2026.
//

import SwiftUI

struct GrenadeMarker: View {
    let type: UtilityType // Enum из Models
    
    var body: some View {
        ZStack {
            Circle()
                .fill(Color.white)
                .frame(width: 34, height: 34)
                .shadow(radius: 3)
            
            Image(systemName: type.icon) // Иконка из Enum
                .resizable()
                .scaledToFit()
                .frame(width: 20, height: 20)
                .foregroundColor(type.color)
        }
    }
}
