//
//  String+WordCount.swift
//  GameScores
//
//  Created by Olesia Skydan on 04.12.2025.
//

import Foundation

extension String {
    var wordCount: Int {
        self
            .split(whereSeparator: { $0.isWhitespace })
            .count
    }
    
    var isTwoWords: Bool {
        wordCount == 2
    }
}
