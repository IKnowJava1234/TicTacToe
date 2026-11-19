//
//  ContentView.swift
//  TicTacToe
//
//  Created by Muhammad Irtaza Haider on 11/13/26.
//

import SwiftUI

struct ContentView: View {
    @State private var move = Array(repeating: "", count: 9)
    @State private var xsTurn = true
    @State private var gameIsOver = false
    @State private var winMsg = ""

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


