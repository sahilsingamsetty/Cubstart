//
//  HW1Questions.swift
//  HW1Starter
//
//  Created by Justin Wong on 9/8/24.
//

import Foundation

class HW1Questions {
    
    // MARK: - Task 1A. File Names
    
    /// Get the file names of a certain given length, excluding the file type name.
    /// - Parameters:
    ///   - filenames: An array of file names
    ///   - count: Target length of file name (excluding the file type)
    /// - Returns: An array of file names whose excluded file type length matches `count`.
    func getFileNames(for filenames: [String], withCount count: Int) -> [String] {
        var arr = [String]()
        for file in filenames {
            let name = file.split(separator: ".")[0]
            if name.count == count {
                arr.append(file)
            }
        }
        return arr
    }
    
    
    
    // MARK: - Task 1B. Escape
    
    enum Direction {
        case left
        case right
        case up
        case down
    }
    
    /// Returns a boolean if we can escape given the following list of instructions and locations.
    /// - Parameters:
    ///   - directions: An array of instructions detailing how to escape
    ///   - startingIndex: The starting index
    ///   - escapeIndex: The ending index
    /// - Returns: A boolean. True if we can escape. False otherwise.
    func canEscape(withDirections directions: [[Direction]], startingIndex: Int, escapeIndex: Int) -> Bool {
        for instruction in directions {
            var position = startingIndex
            var isIgnored = true
            for direction in instruction {
                switch direction {
                case .left:
                    position -= 1
                case .right:
                    position += 1
                case .up:
                    isIgnored = false
                case .down:
                    isIgnored = false
                }
            }
            
            if position == escapeIndex && isIgnored {
                return true
            }
        }
        return false
    }
    
}
