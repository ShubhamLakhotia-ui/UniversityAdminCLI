//
//  Console.swift
//  UniversityAdminCLI
//
//  Created by Shubham Lakhotia on 2/6/26.
//

import Foundation

enum Console {
    
    static func printHeader(_ title: String) {
        print(title)
    }
    
    static func prompt(_ message: String) -> String {
        while true{
            print(message, terminator: ": ")
            if let line = readLine() {
                let value = line.trimmed
                if !value.isEmpty {
                    return value
                }
            }
            print("Input can not be empty. Please try again")
        }
    }
    
    static func promptInt(_ message: String,validRange: ClosedRange<Int>?=nil)->Int{
        while true{
            let input = prompt(message)
            if let number = Int(input){
                if let range=validRange,!range.contains(number){
                    print("Number should be in range \(range). Please try again")
                    continue
                }
                return number
            }
            
            print("Invalid number. Please try again")
        }
    }
    
    static func pause() {
            print("Press ENTER to continue...")
            _ = readLine()
        }
    }
    



