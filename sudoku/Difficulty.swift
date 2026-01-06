//
//  Difficulty.swift
//  sudoku
//
//  Created by Lucas Peterson on 1/5/26.
//

import SwiftUI

enum Difficulty: String, CaseIterable, Identifiable {
    case easy, medium, hard, extreme
    var id: String { rawValue }

    var title: String {
        switch self {
        case .easy: return "Easy"
        case .medium: return "Medium"
        case .hard: return "Hard"
        case .extreme: return "Extreme"
        }
    }

    var color: Color {
        switch self {
        case .easy: return .green
        case .medium: return .yellow
        case .hard: return .red
        case .extreme: return .purple
        }
    }
}
