//
//  LevelSelectView.swift
//  sudoku
//
//  Created by Lucas Peterson on 1/5/26.
//

import Foundation
import SwiftUI

struct LevelSelectView: View {
    let difficulty: Difficulty

    var body: some View {
        Text("\(difficulty.title) Levels")
            .foregroundStyle(difficulty.color)
            .font(.largeTitle)
    }
}
#Preview {
    LevelSelectView(difficulty: Difficulty.easy)
}
