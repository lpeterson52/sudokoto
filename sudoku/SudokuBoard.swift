//
//  SudokuBoard.swift
//  sudoku
//
//  Created by Lucas Peterson on 12/31/25.
//

import Foundation

final class SudokuBoard {
    
    struct Position: Hashable {
        let row: Int
        let col: Int
    }
    
    private(set) var cellData: [[Character]]
    private var solutionData: [[Character]]
    private var givens: Set<Position>
    
    enum SudokuBoardError: Error {
        case invalidInputCharError
        case invalidInputLengthError
    }
    
    init(boardStartData: String, boardSolutionData: String) throws {
        cellData = []
        solutionData = []
        givens = []
        try loadBoardData(boardStartData: boardStartData, boardSolutionData: boardSolutionData)
    }
    
    // Function to loard board data from string format into cellData, solutionData, and givens
    private func loadBoardData(boardStartData: String, boardSolutionData: String) throws {
        var i = 0
        let validChars: Set<Character> = ["0", "1", "2", "3", "4", "5", "6", "7", "8", "9"]
        
        guard (boardStartData.count == 81) else { throw SudokuBoardError.invalidInputLengthError }
        guard (boardSolutionData.count == 81) else { throw SudokuBoardError.invalidInputLengthError }
        
        for c in boardStartData {
            if (!validChars.contains(c)) {
                throw SudokuBoardError.invalidInputCharError
            }
            if (i % 9 == 0) {
                cellData.append([])
            }
            if (c != "0") {
                givens.insert(Position(row: i / 9, col: i % 9))
            }
            i += 1
            cellData[cellData.count - 1].append(c)
        }
        
        // build solution matrix
        i = 0
        for c in boardSolutionData {
            if (!validChars.contains(c)) {
                throw SudokuBoardError.invalidInputCharError
            }
            if (i % 9 == 0) {
                solutionData.append([])
            }
            i += 1
            solutionData[solutionData.count - 1].append(c)
        }
    }
    
    func setValue(row: Int, col: Int, value: Character) -> Bool {
        guard isEditable(row: row, col: col) else { return false }
        cellData[row][col] = value
        return true
    }
    
    
    // Getter Methods ---------------------------------------------------------
    func isComplete() -> Bool {
        return cellData == solutionData
    }
    
    func isEditable(row: Int, col: Int) -> Bool {
        !givens.contains(Position(row: row, col: col))
    }
    
    // Print Methods ----------------------------------------------------------
    func printCells() {
        for row in cellData {
            print(row)
        }
    }
    func printGivens() {
        for given in givens {
            print("(\(given.row), \(given.col))")
        }
    }
}
