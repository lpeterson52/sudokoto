//
//  SudokuNumberPadNode.swift
//  sudoku
//
//  Created by Lucas Peterson on 1/1/26.
//

import Foundation
import SpriteKit

class SudokuNumberPadNode: SKNode {
    private let keySize: CGSize = CGSize(width: 80, height: 60)
    private var numberKeyNodes: [[SudokuNumberPadKeyNode]] = []
    private let spacing: CGFloat = 0
    
    var onNumberSelected: ((Character) -> Void)?
    
    override init() {
        super.init()
        buildPad()
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func buildPad() {
        var i: Int = 1
        for row in 0..<3{
            var numberKeyRow: [SudokuNumberPadKeyNode] = []
            for col in 0..<3 {
                let numberKey: SudokuNumberPadKeyNode = SudokuNumberPadKeyNode(value: Character(String(i)), size: keySize)
                let x = CGFloat(col) * (keySize.width + spacing)
                let y = CGFloat(2 - row) * (keySize.height + spacing)
                numberKey.position = CGPoint(x: x, y: y)
                numberKey.onPressed = { [weak self] value in
                    self?.onNumberSelected?(value!)
                }
                
                addChild(numberKey)
                numberKeyRow.append(numberKey)
                i += 1
            }
            numberKeyNodes.append(numberKeyRow)
        }
    }
    
}
