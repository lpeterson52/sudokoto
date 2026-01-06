//
//  GameScene.swift
//  sudoku
//
//  Created by Lucas Peterson on 12/31/25.
//

import SpriteKit
import GameplayKit

class GameScene: SKScene {
    
    let start: String = "000900000000020030200541608890370500027068190600090000102000040004600820365004000"
    let solution: String = "718936452456827931239541678891372564527468193643195287182759346974613825365284719"
   
    // "230408056507000000000100002006840500340015700700309000000060000002700089000000140"
    
    override func didMove(to view: SKView) {
        // Build sudoku board
        var board: SudokuBoard
        do {
            board = try SudokuBoard(
                boardStartData: start,
                boardSolutionData: solution
            )
        } catch {
            fatalError("Invalid sudoku board data")
        }
        
        var selected: SudokuBoard.Position?
        
        let youWin = SKSpriteNode(imageNamed: "YouWin")
        youWin.position = CGPoint(x: frame.midX, y: frame.midY + 4 * 60 + youWin.size.height / 2)
        youWin.isHidden = true
        addChild(youWin)
        
        let boardNode = SudokuBoardNode(startData: board.cellData)
        boardNode.position = CGPoint(x: frame.midX - 4 * 60, y: frame.midY - 4 * 60)
        boardNode.drawGridLines()
        
        boardNode.onCellSelected = { [weak self] pos in
            selected = pos
            print(selected ?? "None selected")
        }
        
        let numberPadNode = SudokuNumberPadNode()
        numberPadNode.position = CGPoint(x: frame.midX - 1 * 80, y: frame.midY - 5 * 60 - 3 * 60)
        
        numberPadNode.onNumberSelected = { [weak self] value in
            guard selected != nil else { return }
            boardNode.updateCell(at: selected!, with: value)
            board.setValue(row: selected!.row, col: selected!.col, value: value)
            if (board.isComplete()) {
                print("You Win!")
                youWin.isHidden = false
            }
        }
        addChild(boardNode)
        addChild(numberPadNode)
        
        board.printCells()
        board.printGivens()
    }
}
