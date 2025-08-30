//
//  WordGenerator.swift
//  Word Game
//
//  Created by Yanbo Wang on 8/30/25.
//

import Foundation
class WordGenerator: ObservableObject {
    @Published var word: String = ""
    @Published var wordArr:[String] = []
    @Published var retry: Bool = false
    
    func generateWord(){
        guard let fileURL = Bundle.main.url(forResource: "words", withExtension: "txt") else {
                print("File not found.")
                return
        }
        do {
            let dict = try String(contentsOf: fileURL)
            let words = dict.components(separatedBy: "\n")
            let temp = words.randomElement() ?? "Failed Failed Failed"
            word = temp.components(separatedBy: "    ").randomElement() ?? "FAILS"
            wordArr = word.map{String($0).uppercased()}
        } catch {
            print("Error reading data: \(error.localizedDescription)")
        }
    }
    
    func commitRetry(){
        retry = !retry
    }
}
