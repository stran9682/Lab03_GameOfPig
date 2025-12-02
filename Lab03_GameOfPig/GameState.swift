//
//  gamestate.swift
//  Lab03_GameOfPig
//
//  Created by Tran, Sebastian on 12/1/25.
//

import Foundation

class GameState {
    public var player1score: Int = 0
    public var player2score: Int = 0
    public var currentPlayer : Int = 0
    public var roll : Int? = nil
    
    public var winner : Int {
        if (player1score >= 100){
            return 1
        }
        else if (player2score >= 100){
            return 2
        }
        
        return 0
    }
    
    
    func start () {
        currentPlayer = 1
        player1score = 0
        player2score = 0
        roll = 0
    }
    
    func playTurn () -> Int {
        if (currentPlayer == 0){
            return 0
        }
        
        let dice = Int.random(in: 1...6)
        
        if dice != 1 {
            roll = roll! + dice
        }
        else {
            roll = 0
            
            if (currentPlayer == 1) {
                currentPlayer = 2
            }
            else {
                currentPlayer = 1
            }
        }
        
        return dice
    }
    
    func holdTurn () -> Int{
        
        if (currentPlayer == 0){
            return 0
        }
        
        else if (currentPlayer == 1) {
            player1score = player1score + roll!
            currentPlayer = 2
        }
        
        else if (currentPlayer == 2){
            player2score = player2score + roll!
            currentPlayer = 1
        }
        
        if (player1score >= 100 || player2score >= 100){
            currentPlayer = 0
        }
        
        let score = roll!
        roll = 0
        return score
    }
}

