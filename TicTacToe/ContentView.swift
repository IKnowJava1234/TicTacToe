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
                        ZStack {
                            Color.red
                            Color.blue
                                .opacity(move[index] == "" ? 1 : 0)
                            Text(move[index])
                                .font(.system(size: 90))
                                .fontWeight(.heavy)
                        }
                        .frame(width: 120, height: 120, alignment: .center)
                        .cornerRadius(30)
                        .onTapGesture {
                            withAnimation {
                                if move[index] == "" {
                                    move[index] = xsTurn ? "X" : "O"
                                    xsTurn.toggle()
                                }
                            }
                        }
                        .rotation3DEffect(.degrees(move[index] == "" ? 180 : 0), axis: (0, 1, 0))
                    }
                }
            }
            .preferredColorScheme(.dark)
            .alert(isPresented: $gameIsOver) {
                Alert(title: Text(winMsg), dismissButton: .destructive(Text("Play again"), action: {
                    withAnimation {
                        move = Array(repeating: "", count: 9)
                        gameIsOver = false
                    }
                }))
            }
            .onChange(of: move) { oldValue, newValue in
                checkForWinner()
            }
        }

        private func checkForWinner() {
            checkLine(a: 0, b: 1, c: 2)
            checkLine(a: 3, b: 4, c: 5)
            checkLine(a: 6, b: 7, c: 8)
            checkLine(a: 0, b: 3, c: 6)
            checkLine(a: 1, b: 4, c: 7)
            checkLine(a: 2, b: 5, c: 8)
            checkLine(a: 0, b: 4, c: 8)
            checkLine(a: 2, b: 4, c: 6)
            if !(gameIsOver || move.contains("")) {
                winMsg = "Cat's Game"
                gameIsOver = true
            }
        }

        private func checkLine(a: Int, b: Int, c: Int) {
            if move[a] != "" && move[a] == move[b] && move[b] == move[c] {
                winMsg = "\(move[a]) is the winner!"
                gameIsOver = true
            }
        }
}

#Preview {
    ContentView()
}


