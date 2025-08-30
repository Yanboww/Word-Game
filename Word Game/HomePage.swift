//
//  HomePage.swift
//  Word Game
//
//  Created by Yanbo Wang on 8/30/25.
//

import SwiftUI

struct HomePage: View {
    @Binding var stage: Int
    var body: some View {
        GeometryReader { geometry in
            ZStack{
                Color.green.edgesIgnoringSafeArea(.all)
                VStack{
                    Text("WORDS.")
                        .font(.system(size: 80, weight: .bold))
                        .foregroundStyle(.white)
                        .offset(y:geometry.size.height * 0.05)
                    Image(systemName: "pencil")
                        .foregroundStyle(.white)
                        .font(.system(size: 50))
                        .offset(y:geometry.size.height * 0.1)
                    VStack {
                        Button{
                            stage = 1
                        } label: {
                            ZStack{
                                RoundedRectangle(cornerRadius: 5)
                                    .stroke(Color.white, lineWidth: 10)
                                    .fill(Color.white)
                                    .frame(width: geometry.size.width*0.8,height: 50)
                                Text("PLAY")
                                    .foregroundStyle(.green)
                                    .font(.system(size: 40, weight: .bold))
                            }
                        }
                        Button{
                            stage = 2
                        } label: {
                            ZStack{
                                RoundedRectangle(cornerRadius: 5)
                                    .stroke(Color.white, lineWidth: 10)
                                    .fill(Color.white)
                                    .frame(width: geometry.size.width*0.8,height: 50)
                                Text("ABOUT")
                                    .foregroundStyle(.green)
                                    .font(.system(size: 40, weight: .bold))
                            }
                        }

                    }
                    .offset(y:geometry.size.height*0.2)
                                
                }
                
            }
        }
    }
}

#Preview {
    struct Preview: View {
        @State var val = 0
        var body: some  View {
            HomePage(stage: $val)
        }
    }
    return Preview()

}
