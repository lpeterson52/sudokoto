//
//  MainMenuScene.swift
//  sudoku
//
//  Created by Lucas Peterson on 1/2/26.
//

import Foundation
import SwiftUI

struct MainMenuView: View {
    @State private var startGame = false
    
    var body: some View {
        VStack {
            Text("Sudokoto")
                .font(.largeTitle)
            Button("Start Game") {
                self.startGame.toggle()
            }   .padding(10)
                .font(.headline)
                .foregroundColor(.white)
                .background(Color.blue)
                .clipShape(Capsule())
                .shadow(radius: 4)
            if self.startGame {
                
            }
            Button("Settings") {
                
            }   .padding(10)
                .font(.headline)
                .foregroundColor(.white)
                .background(Color.blue)
                .clipShape(Capsule())
                .shadow(radius: 4)
        }
    }
}

#Preview {
    MainMenuView()
}
