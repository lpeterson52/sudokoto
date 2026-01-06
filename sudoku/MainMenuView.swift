//
//  MainMenuScene.swift
//  sudoku
//
//  Created by Lucas Peterson on 1/2/26.
//

import Foundation
import SwiftUI


struct MainMenuView: View {
    
    var body: some View {

        NavigationStack {
            
            // Title
            Text("Sudokoto")
                .font(.largeTitle)
            NavigationLink("Level Select", destination: DifficultySelectView())
                .padding(10)
                .frame(minWidth:120, idealWidth: 200, minHeight: 50, idealHeight: 100)
                .background(Color.blue)
                .foregroundStyle(Color.white)
                .clipShape(Capsule())
                
        }
    }
}

#Preview {
    MainMenuView()
}
