//
//  SudokuCellNode.swift
//  sudoku
//
//  Created by Lucas Peterson on 12/31/25.
//

import Foundation
import SpriteKit

class SudokuCellNode: SKSpriteNode {
    let row: Int
    let col: Int
    let isEditable: Bool
    private let label: SKLabelNode
    
    // closure for tapping the cell
    var onTap: ((Int, Int) -> Void)?
    
    // consts
    private let fontName: String = "Arial"
    
    init(row: Int, col: Int, value: Character, isEditable: Bool, size: CGSize) {
        self.row = row
        self.col = col
        self.isEditable = isEditable
        self.label = SKLabelNode(fontNamed: fontName)
        super.init(texture: nil, color: .white, size: size)
        setup(value: value)
        isUserInteractionEnabled = true
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setup(value: Character) {

        // Number label
        label.text = value == "0" ? "" : "\(value)"
        label.fontSize = size.height * 0.6
        label.fontColor = isEditable ? .blue : .black
        label.verticalAlignmentMode = .center
        label.horizontalAlignmentMode = .center
        label.zPosition = 1

        addChild(label)
    }
    
    func setValue(_ value: Character) {
        label.text = value == "0" ? "" : "\(value)"
    }
    
    func setSelected(_ selected: Bool) {
        guard isEditable else { return }
        color = selected ? .systemYellow : .white
    }
    
    
    // handling touches and selection
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        if (self.isEditable) {
            self.color = .yellow
        }
        onTap?(row, col)
        print("Cell tapped at (\(row), \(col))")
    }
}
