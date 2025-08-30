//
//  ContentView.swift
//  Word Game
//
//  Created by Yanbo Wang on 8/30/25.
//

import SwiftUI

struct ContentView: View {
    @State var stage = 0
    var body: some View {
        if stage == 0 {
            HomePage(stage:$stage)
        }
        else if stage == 1{
            WordGame(stage:$stage)
        }
        else if stage == 2{
            AboutPage(stage: $stage)
        }
    }
}

#Preview {
    ContentView()
}
