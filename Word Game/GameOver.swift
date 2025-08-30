//
//  GameOver.swift
//  Word Game
//
//  Created by Yanbo Wang on 8/30/25.
//

import SwiftUI

struct GameOver: View {
    let gameText:String
    @EnvironmentObject var model:WordGenerator
    var body: some View {
        GeometryReader {geometry in
            ZStack{
                RoundedRectangle(cornerRadius: 10)
                    .stroke(Color.white, lineWidth: 20)
                    .fill(.green)
                    .frame(width: geometry.size.width*0.8,height: geometry.size.height*0.3)
                VStack {
                    if(gameText.contains("WIN")){
                        Image(systemName: "crown.fill")
                            .foregroundStyle(.yellow)
                            .font(.system(size: 30))
                            .offset(y:geometry.size.height * -0.05)
                    }
                    else {
                        Image(systemName: "hand.thumbsdown.fill")
                            .foregroundStyle(.yellow)
                            .font(.system(size: 30))
                            .offset(y:geometry.size.height * -0.05)
                    }
                    Text(gameText)
                        .foregroundStyle(.white)
                        .font(.system(size: 30))
                        .fontWeight(.bold)
                        .offset(y:geometry.size.height * -0.025)
                    Button{
                        model.commitRetry()
                    }label: {
                        ZStack{
                            Image(systemName: "repeat.circle.fill")
                                .foregroundStyle(.white)
                                .font(.system(size: 50))
                        }
                    }
                }
            }
            .offset(x:geometry.size.width*0.1,y:geometry.size.height*0.3)
        }
    }
}

#Preview {
    var myEnvObject = WordGenerator()
    return GameOver(gameText: "You WIN!")
        .environmentObject(myEnvObject)
}
