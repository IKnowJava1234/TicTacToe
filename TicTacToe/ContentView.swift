//
//  ContentView.swift
//  TicTacToe
//
//  Created by Muhammad Irtaza Haider on 11/13/26.
//

import SwiftUI

struct ContentView: View {
    @State private var moves = Array(repeating: "", count: 9)
    @State private var xTurn = true
    @State private var gameOver = false
    @State private var winMessage = ""

    var body: some View {
        VStack {
            Text("Tic Tac Toe")
                .font(.title)
                .bold()
            LazyVGrid(columns: Array(repeating: GridItem(.fixed(120)), count: 3)) {
                ForEach(0..<9) { index in
                    
                }
            }
        }
        
    }
}

#Preview {
    ContentView()
}


