//
//  LevelSelectView.swift
//  sudoku
//
//  Created by Lucas Peterson on 1/5/26.
//
import Foundation
import SwiftUI

struct DifficultySelectView: View {
    @State var numEasySolved: Int = 0
    @State var numMediumSolved: Int = 0
    @State var numHardSolved: Int = 0
    @State var numExtremeSolved: Int = 0
    let numEasyLevels: Int = 10
    let numMediumLevels: Int = 11
    let numHardLevels: Int = 9
    let numExtremeLevels: Int = 7
    
    var body: some View {
        ZStack {
            Color.gray.ignoresSafeArea(edges: .all)
            NavigationStack {
                NavigationLink(destination: LevelSelectView(difficulty: Difficulty.easy)) {
                    HStack {
                        Text("Easy")
                        Spacer()
                        Text(numEasySolved.description + "/" + numEasyLevels.description)
                    }
                    
                } .padding(10)
                    .frame(width: 200, height: 50, alignment: .leading)
                    .background(.green)
                    .foregroundStyle(Color.white)
                    .clipShape(Capsule())
                NavigationLink(destination: LevelSelectView(difficulty: Difficulty.medium)) {
                    HStack {
                        Text("Medium")
                        Spacer()
                        Text(numMediumSolved.description + "/" + numMediumLevels.description)
                    }
                    
                } .padding(10)
                    .frame(width: 200, height: 50, alignment: .leading)
                    .background(.yellow)
                    .foregroundStyle(Color.white)
                    .clipShape(Capsule())
                NavigationLink(destination: LevelSelectView(difficulty: Difficulty.hard)) {
                    HStack {
                        Text("Hard")
                        Spacer()
                        Text(numHardSolved.description + "/" + numHardLevels.description)
                    }
                    
                } .padding(10)
                    .frame(width: 200, height: 50, alignment: .leading)
                    .background(.red)
                    .foregroundStyle(Color.white)
                    .clipShape(Capsule())
                NavigationLink(destination: LevelSelectView(difficulty: Difficulty.extreme)) {
                    HStack {
                        Text("Extreme")
                        Spacer()
                        Text(numExtremeSolved.description + "/" + numExtremeLevels.description)
                    }
                    
                } .padding(10)
                    .frame(width: 200, height: 50, alignment: .leading)
                    .background(.purple)
                    .foregroundStyle(Color.white)
                    .clipShape(Capsule())
            }
        }
    }
}

#Preview {
    DifficultySelectView()
}
