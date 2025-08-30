//
//  WordGame.swift
//  Word Game
//
//  Created by Yanbo Wang on 8/30/25.
//

import SwiftUI

struct WordGame: View {
    @ObservedObject var model: WordGenerator = WordGenerator()
    @State var input: String = ""
    @State var row: Int = 0
    @State var attempts:[String] = []
    @State var gameState: Bool = false
    @State var gametext: String = ""
    @Binding var stage: Int
    var body: some View {
       GeometryReader { geometry in
           let _  = print(model.wordArr)
           let _ = print(input)
           ZStack {
               Rectangle()
                   .frame(width: geometry.size.width,height: geometry.size.height)
                   .foregroundStyle(.black)
                   .ignoresSafeArea(.all)
            
               VStack{
                   Button{
                       stage = 0
                   }label:{
                       Image(systemName: "arrowshape.backward.fill")
                           .frame(width: 20, height: 20)
                           .foregroundStyle(.green)
                   }
                   .offset(x:geometry.size.width * -0.4)
                   Text("WORDS.")
                       .font(.system(size: 60))
                       .fontWeight(.black)
                       .padding(.bottom,100)
                       .foregroundStyle(.white)
                   ForEach(0..<5){ r in
                       HStack{
                           ForEach(0..<5){ c in
                               ZStack{
                                   Rectangle()
                                       .stroke(Color.white, lineWidth: 2)
                                       .fill(.white)
                                       .frame(width: 50,height: 50)
                                   if(r == row && input.count > c){
                                       Text(input.map{String($0)}[c])
                                           .padding(.bottom,10)
                                           .fontWeight(.bold)
                                           .font(.system(size: 30))
                                   }
                                   else if(r < row){
                                       if(attempts.count > r){
                                           let letter = attempts[r].map{String($0)}[c]
                                           if(model.wordArr[c] == letter){
                                               Rectangle()
                                                   .fill(.green)
                                                   .frame(width: 50,height: 50)
                                           }
                                           else if(model.wordArr.contains(letter)){
                                               Rectangle()
                                                   .fill(.yellow)
                                                   .frame(width: 50,height: 50)
                                           }
                                           else{
                                               Rectangle()
                                                   .fill(.gray)
                                                   .frame(width: 50,height: 50)
                                           }
                                           Text(letter)
                                               .padding(.bottom,10)
                                               .fontWeight(.bold)
                                               .font(.system(size: 30))
                                       }
                                   }
                               }
                           }
                       }
                   }
                   Spacer()
                   Button{
                       if(input.count >= 5){
                           if(input == model.word.uppercased()){
                               gametext = "You WIN!"
                               print("You Win!")
                               gameState = true
                               row = 6
                           }
                           else if(attempts.count == 4){
                               gametext = "You LOSE!"
                               print("You Lose!")
                               gameState = true
                               row = 6
                           }
                           attempts.append(input)
                           input = ""
                           row += 1
                       }
                   } label:{
                       ZStack{
                           RoundedRectangle(cornerRadius: 100)
                               .stroke(Color.black)
                               .fill(.green)
                               .frame(width: 100,height: 50)
                           Text("Submit")
                               .foregroundStyle(.white)
                               .font(.system(size: 20))
                               .fontWeight(.bold)
                       }
                   }
                   Spacer()
                   ZStack{
                       RoundedRectangle(cornerRadius: 5)
                           .stroke(Color.white,lineWidth: 10)
                           .fill(.green)
                           .ignoresSafeArea(.all)
                           .frame(width: geometry.size.width,height: geometry.size.height*0.05)
                       TextField("GUESS", text: $input)
                           .onChange(of: input){
                               if input.count > 5 {
                                   input = String(input.prefix(5))
                               }
                           }
                           .fontWeight(.bold)
                           .foregroundStyle(.white)
                           .offset(x:geometry.size.width*0.45)
                           .disabled(gameState)
                   }
                   
               }
               if(gameState){
                   GameOver(gameText: gametext)
                       .environmentObject(model)
               }
           }
        }
       .task{
           model.generateWord()
       }
       .onChange(of: model.retry) {
           model.generateWord()
           attempts = []
           row = 0
           gameState = false
       }
    }
}

#Preview {
    struct Preview: View {
        @State var val = 1
        var body: some  View {
            WordGame(stage: $val)
        }
    }
    return Preview()
}
