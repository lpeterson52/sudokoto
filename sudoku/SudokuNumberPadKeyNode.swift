//
//  SudokuNumberPadKeyNode.swift
//  sudoku
//
//  Created by Lucas Peterson on 1/1/26.
//

import Foundation
import SpriteKit
class SudokuNumberPadKeyNode: SKSpriteNode {
    let value: Character?
    var onPressed: ((Character?) -> Void)?
    var isTappable: Bool
    
    private let label = SKLabelNode()
    
    init(value: Character, size: CGSize) {
        self.value = value
        self.isTappable = true
        super.init(texture: nil, color: .white, size: size)
        setup(value: value)
        isUserInteractionEnabled = true
    }
    
    func setup(value: Character?) {
        let border = SKShapeNode(rectOf:size)
        border.strokeColor = .black
        border.lineWidth = 3
        border.fillColor = .clear
        border.zPosition = 1
        addChild(border)
        
        // Number Label
        label.text = value != nil ? String(value ?? "N") : "D"
        label.fontName = "Arial"
        label.fontColor = .black
        label.fontSize = size.height * 0.6
        label.verticalAlignmentMode = .center
        label.horizontalAlignmentMode = .center
        label.zPosition = 2
        
        addChild(label)
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        if (self.isTappable) {
            self.color = .yellow
        }
        onPressed?(value)
        if (value != nil) {
            print("Numkey \(String(describing: value)) tapped")
        } else {
            print("Numkey Delete tapped")
        }
    }
    
    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        self.color = .white
    }
}
