//
//  SudokuLevel.swift
//  sudoku
//
//  Created by Lucas Peterson on 1/5/26.
//
import SwiftData

import Foundation
final class SudokuLevel {
    let name: String
    let startData: String
    let solutionData: String
    var currentData: String
    
    init(name: String, startData: String, solutionData: String, currentData: String?) {
        self.name = name
        assert(startData.count == 81)
        assert(solutionData.count == 81)
        assert(currentData?.count == 81 || currentData == nil)
        self.startData = startData
        self.solutionData = solutionData
        self.currentData = currentData ?? startData
    }
}
