//
//  SudokuBoardNode.swift
//  sudoku
//
//  Created by Lucas Peterson on 12/31/25.
//

import Foundation
import SpriteKit
final class SudokuBoardNode: SKNode{
    private var cellNodes: [[SudokuCellNode]] = []
    private(set) var selected: SudokuBoard.Position?
    
    private let cellSize: CGFloat = 60
    private let spacing: CGFloat = 0
    
    var onCellSelected: ((SudokuBoard.Position) -> Void)?
    
    init(startData: [[Character]]) {
        super.init()
        buildGrid(startData: startData)
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func buildGrid(startData: [[Character]]) {
        for row in 0..<9 {
            var rowNodes: [SudokuCellNode] = []
            
            for col in 0..<9 {
                let value = startData[row][col]
                let editable = value == "0"
                
                let cell = SudokuCellNode(row: row, 
                                          col: col,
                                          value: value,
                                          isEditable: editable,
                                          size: CGSize(width: cellSize, height: cellSize))
                let x = CGFloat(col) * (cellSize + spacing)
                let y = CGFloat(8 - row) * (cellSize + spacing)
                cell.position = CGPoint(x: x, y: y)
                // what boardNode does when a cell is tapped
                cell.onTap = { [weak self] row, col in
                    guard let self = self else { return }
                    self.selectCell(at: SudokuBoard.Position(row: row, col:col))
                    print("Cell tapped at \(row), \(col)")
                    onCellSelected?(SudokuBoard.Position(row: row, col: col))
                }
                cell.zPosition = 1
                
                addChild(cell)
                rowNodes.append(cell)
            }
            cellNodes.append(rowNodes)
        }
        
    }
    
    func selectCell(at position: SudokuBoard.Position) {
        if let old = selected {
            cellNodes[old.row][old.col].setSelected(false)
        }
        selected = position
        cellNodes[position.row][position.col].setSelected(true)
    }
    
    func updateCell(at position: SudokuBoard.Position, with value: Character) {
        cellNodes[position.row][position.col].setValue(value)
    }
    
    func drawGridLines() {
        let boardSize = CGFloat(9) * cellSize + CGFloat(8) * spacing
        let halfCell = cellSize / 2

        let gridNode = SKNode()
        gridNode.zPosition = 2  // draw above cells

        // Thin lines (cell borders)
        for i in 0...9 {
            let p = CGFloat(i) * (cellSize + spacing) - halfCell

            // Vertical thin line
            let vPath = CGMutablePath()
            vPath.move(to: CGPoint(x: p, y: -halfCell))
            vPath.addLine(to: CGPoint(x: p, y: boardSize - halfCell))
            let vLine = SKShapeNode(path: vPath)
            vLine.strokeColor = .black
            vLine.lineWidth = 1
            vLine.fillColor = .clear
            gridNode.addChild(vLine)

            // Horizontal thin line
            let hPath = CGMutablePath()
            hPath.move(to: CGPoint(x: -halfCell, y: p))
            hPath.addLine(to: CGPoint(x: boardSize - halfCell, y: p))
            let hLine = SKShapeNode(path: hPath)
            hLine.strokeColor = .black
            hLine.lineWidth = 1
            hLine.fillColor = .clear
            gridNode.addChild(hLine)
        }

        // Bold 3x3 lines
        for i in stride(from: 0, through: 9, by: 3) {
            let p = CGFloat(i) * (cellSize + spacing) - halfCell

            // Vertical bold line
            let vPath = CGMutablePath()
            vPath.move(to: CGPoint(x: p, y: -halfCell))
            vPath.addLine(to: CGPoint(x: p, y: boardSize - halfCell))
            let vLine = SKShapeNode(path: vPath)
            vLine.strokeColor = .black
            vLine.lineWidth = 4
            vLine.fillColor = .clear
            gridNode.addChild(vLine)

            // Horizontal bold line
            let hPath = CGMutablePath()
            hPath.move(to: CGPoint(x: -halfCell, y: p))
            hPath.addLine(to: CGPoint(x: boardSize - halfCell, y: p))
            let hLine = SKShapeNode(path: hPath)
            hLine.strokeColor = .black
            hLine.lineWidth = 4
            hLine.fillColor = .clear
            gridNode.addChild(hLine)
        }

        addChild(gridNode)
    }




}
