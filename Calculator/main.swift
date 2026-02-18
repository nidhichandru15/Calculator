//
//  main.swift
//  Calculator
//
//  Created by Zopping on 13/02/26.
//
import Foundation


let manager = CalculateManager()

print(manager.calculate(.add, 11, 20, 30))
print(manager.calculate(.subtract, 50, 10))
print(manager.calculate(.multiply, 2, 3, 4))
print(manager.calculate(.divide, 100, 5))


print("---------")
manager.showHistory()


let date = Date()
print(date)
manager.showHistory()


print("----------")
print("Expression Evaluation")

let expressionString = "5*4.5-3"

let expression = NSExpression(format: expressionString)

if let result = expression.expressionValue(with: nil, context: nil) as? Double{
    print("Result: \(result)")
} else {
    print("Error")
}
