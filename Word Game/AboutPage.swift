//
//  AboutPage.swift
//  Word Game
//
//  Created by Yanbo Wang on 8/30/25.
//

import SwiftUI

struct AboutPage: View {
    @Binding var stage: Int
    var body: some View {
        ZStack{
            Color.green.edgesIgnoringSafeArea(.all)
            VStack {
                Button{
                    stage = 0
                }label:{
                    Image(systemName: "arrowshape.backward.fill")
                        .frame(width: 50, height: 50)
                        .foregroundStyle(.white)
                }
                .offset(x:-150,y:-300)
                Text("This is a Wordle knock-off")
                    .font(.title)
                    .foregroundColor(.white)
            }
        }
    }
}

#Preview {
    struct Preview: View {
        @State var val = 2
        var body: some  View {
            AboutPage(stage: $val)
        }
    }
    return Preview()
}
