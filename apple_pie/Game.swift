//
//  Game.swift
//  Apple Pie
//
//  Created by APPLE on 10/09/25.
//

import Foundation

struct Game {
    var word: String
    var incorrectMovesRemaining: Int
    var guessedLetters: [Character]

    
    var formattedWord: String {
        var guessedWord = ""
        for letter in word {
            if guessedLetters.contains(Character(letter.lowercased())) {
                guessedWord += String(letter)
            } else {
                guessedWord += "_"             
            }
        }
        return guessedWord
    }

    mutating func playerGuessed(letter: Character) {
        guessedLetters.append(letter)
        if !word.lowercased().contains(letter) {
            incorrectMovesRemaining -= 1
        }
    }
}
