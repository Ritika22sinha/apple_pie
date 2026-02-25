//
//  ViewController.swift
//  apple_pie
//
//  Created by apple on 10/09/25.
//

import UIKit

var listOfWords: [String] = ["NAME", "PLACE", "ANIMAL", "THING", "FOOD", "LEAF"]

let incorrectMovesAllowed = 7

class ViewController: UIViewController {
    var currentGame: Game!
    
    var totalWins = 0 {
        didSet {
            newRound()
        }
    }
    var totalLosses = 0 {
        didSet {
            newRound()
        }
    }
    
    @IBOutlet weak var treeImageView: UIImageView!
    
    
    @IBOutlet weak var correctEordLabel: UILabel!
    
    
    @IBOutlet weak var scoreLabel: UILabel!
    
    
    
    @IBOutlet var letterButtons: [UIButton]!
        
        override func viewDidLoad() {
            super.viewDidLoad()
            newRound()
        }
        
        func newRound() {
            if !listOfWords.isEmpty {
                let newWord = listOfWords.removeFirst()
                currentGame = Game(word: newWord,
                                   incorrectMovesRemaining: incorrectMovesAllowed,
                                   guessedLetters: [])
                enableLetterButtons(true)
                updateUI()
            } else {
                enableLetterButtons(false)
            }
        }
        
        func enableLetterButtons(_ enable: Bool) {
            for button in letterButtons {
                button.isEnabled = enable
            }
        }
        
        func updateUI() {
            guard let game = currentGame else { return }
            
            var letters = [String]()
            for letter in game.formattedWord {
                letters.append(String(letter))
            }
            
            let wordWithSpacing = letters.joined(separator: " ")
            correctEordLabel.text = wordWithSpacing
            scoreLabel.text = "Wins: \(totalWins)  Losses: \(totalLosses)"
            treeImageView.image = UIImage(named: "Tree \(game.incorrectMovesRemaining)")
        }
    
    @IBAction func letterButtonPressed(_ sender: UIButton) {
        sender.isEnabled = false
                let letterString = sender.configuration!.title!   // button text
                let letter = Character(letterString.lowercased()) // always lowercase
                currentGame.playerGuessed(letter: letter)
                updateGameState()
            }
            
            func updateGameState() {
                if currentGame.incorrectMovesRemaining == 0 {
                    totalLosses += 1
                } else if !currentGame.formattedWord.contains("_") {
                    totalWins += 1
                } else {
                    updateUI()
                }
            }
        }
