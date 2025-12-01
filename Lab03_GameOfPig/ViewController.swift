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
    @IBOutlet var yarr: UIView!
    @IBOutlet weak var rollbutton: UIButton!
    @IBOutlet weak var actionbutton: UIButton!
    @IBOutlet weak var holdbutton: UIButton!
    @IBOutlet weak var player1number: UILabel!
    @IBOutlet weak var player2progress: UIProgressView!
    @IBOutlet weak var player1progress: UIProgressView!
    @IBOutlet weak var player2number: UILabel!
    
    @IBAction func actionbutton(_ sender: Any) {
        player2progress.progress = 0
        player1progress.progress = 0
        rollbutton.isEnabled = true
        actionbutton.isEnabled = false
        actionbutton.setTitle("Tap To Continue", for: .normal)
        gamestatelabel.text = "Game Started! Player 1's turn. Tap Roll to begin"
        gamestate.start()
    }
    
    @IBAction func roll(_ sender: Any) {
        gamestate.playTurn()
        gamestatelabel.text = "Turn Total: \(String(gamestate.roll!))"
        holdbutton.isEnabled = true
        updateUI()
    }
    
    @IBAction func hold(_ sender: Any) {
        let points = gamestate.holdTurn()
        gamestatelabel.text = "\(points) scored, it's now player \(gamestate.currentPlayer)'s turn"
        
        updateUI()
        
    }
    
    
    
    @objc func updateUI() {
        player1number.text = "\(gamestate.player1score)"
       
        player2number.text = "\(gamestate.player2score)"
        
        player2progress.setProgress(Float(gamestate.player2score) / 100, animated: true)
        
        player1progress.setProgress(Float(gamestate.player1score) / 100, animated: true)
    }
}

