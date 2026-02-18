//
//  CalculateManager.swift
//  Calculator
//
//  Created by Zopping on 13/02/26.
//


 
import Foundation

enum OperatorType: String {
    case add = "+"
    case subtract = "-"
    case multiply = "*"
    case divide = "/"
}

class CalculateManager {
    
    var history: [Calculation] = []
    var calculator = Calculator()
    
    func calculate(_ operand: OperatorType, _ numbers: Int...) -> Int {
        
        var result: Int = 0
        
        switch operand {
        case .add:
            result = calculator.add(numbers)
            print("Addition")
            
        case .subtract:
            result = calculator.subtract(numbers)
            print("Subtraction")
            
        case .multiply:
            result = calculator.multiply(numbers)
            print("Multiplication")
            
        case .divide:
            result = calculator.divide(numbers)
            print("Division")
        }
        
        let calculation = Calculation(
            numbers: numbers,
            operand: operand.rawValue,
            result: result,
            date: Date()
        )
        
        history.append(calculation)
        
        return result
    }
    
    func showHistory() {
        
        for item in history {
            
            var expression = ""
            
            for i in 0..<item.numbers.count {
                expression += "\(item.numbers[i])"
                
                if i != item.numbers.count - 1 {
                  expression += " \(item.operand) "
                }
            }
            
            print("\(expression) = \(item.result)")
        }
    }
}

