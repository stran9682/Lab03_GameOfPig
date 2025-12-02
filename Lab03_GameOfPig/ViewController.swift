//
//  ViewController.swift
//  Lab03_GameOfPig
//
//  Created by Tran, Sebastian on 12/1/25.
//

import UIKit

class ViewController: UIViewController {
    
    let gamestate = GameState()

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        player2progress.progress = 0
        player1progress.progress = 0
        rollbutton.isEnabled = false
        holdbutton.isEnabled = false
        
    }

    @IBOutlet weak var gamestatelabel: UILabel!
    @IBOutlet weak var rollbutton: UIButton!
    @IBOutlet weak var actionbutton: UIButton!
    @IBOutlet weak var holdbutton: UIButton!
    @IBOutlet weak var player1number: UILabel!
    @IBOutlet weak var player2progress: UIProgressView!
    @IBOutlet weak var player1progress: UIProgressView!
    @IBOutlet weak var player2number: UILabel!
    @IBOutlet weak var diceview: UIImageView!
    
    @IBAction func actionbutton(_ sender: Any) {
        if gamestate.currentPlayer == 0 {
            diceview.image = nil
            player2progress.progress = 0
            player1progress.progress = 0
            rollbutton.isEnabled = true
            actionbutton.isEnabled = false
            actionbutton.setTitle("Tap To Continue", for: .normal)
            gamestatelabel.text = "Game Started! Player 1's turn. Tap Roll to begin"
            gamestate.start()
        }
        else {
            rollbutton.isEnabled = true
            holdbutton.isEnabled = false
            actionbutton.isEnabled = false
        }
    }
    
    @IBAction func roll(_ sender: Any) {
        let dice = gamestate.playTurn()
        
        switch dice {
        case 1:
            diceview.image = UIImage(named: "dice-six-faces-one")
        case 2:
            diceview.image = UIImage(named: "dice-six-faces-two")
        case 3:
            diceview.image = UIImage(named: "dice-six-faces-three")
        case 4:
            diceview.image = UIImage(named: "dice-six-faces-four")
        case 5:
            diceview.image = UIImage(named: "dice-six-faces-five")
        case 6:
            diceview.image = UIImage(named: "dice-six-faces-six")
        default:
            diceview.image = nil
        }
        
        
        if (dice != 1) {
            gamestatelabel.text = "Turn Total: \(String(gamestate.roll!))"
            holdbutton.isEnabled = true
        }
        else {
            gamestatelabel.text = "Lose Turn, it's now player \(gamestate.currentPlayer)'s turn"
            handleNextRound()
        }
        
        
        updateUI()
    }
    
    @IBAction func hold(_ sender: Any) {
        let points = gamestate.holdTurn()
        gamestatelabel.text = "\(points) scored, it's now player \(gamestate.currentPlayer)'s turn"
        
        updateUI()
        
        if (gamestate.winner != 0){
            rollbutton.isEnabled = false
            holdbutton.isEnabled = false
            actionbutton.isEnabled = true
            actionbutton.setTitle("New Game", for: .normal)
            gamestatelabel.text = "Player \(gamestate.winner) wins!"
        }
        else {
            handleNextRound()
        }
    }
    
    
    
    @objc func updateUI() {
        player1number.text = "\(gamestate.player1score)"
       
        player2number.text = "\(gamestate.player2score)"
        
        player2progress.setProgress(Float(gamestate.player2score) / 100, animated: true)
        
        player1progress.setProgress(Float(gamestate.player1score) / 100, animated: true)
        
       
    }
    
    @objc func handleNextRound() {
        rollbutton.isEnabled = false
        holdbutton.isEnabled = false
        actionbutton.isEnabled = true
    }
}

