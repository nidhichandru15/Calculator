//
//  Calculator.swift
//  Calculator
//
//  Created by Zopping on 13/02/26.
//

class Calculator {

    func add(_ numbers: [Int]) -> Int {
        var result: Int = 0
        for number in numbers {
            result = result + number
        }
        return result
    }

    func subtract(_ numbers: [Int]) -> Int {
        if numbers.isEmpty {
            return 0
        }

        var result = numbers[0]
        for i in 1..<numbers.count {
            result = result - numbers[i]
        }
        return result
    }

    func multiply(_ numbers: [Int]) -> Int {
        var result: Int = 1
        for number in numbers {
            result = result*number
        }
        return result
    }

    func divide(_ numbers: [Int]) -> Int {
        if numbers.isEmpty { return 0 }

        var result = numbers[0]
        for i in 1..<numbers.count {
            if numbers[i] == 0 {
                print("Cannot divide by zero")
                return 0
            }
            result = result/numbers[i]
        }
        return result
    }
}
