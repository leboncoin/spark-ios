//
//  CaseIterable+NameExtension.swift
//  SparkDemo
//
//  Created by robin.lemaire on 15/01/2025.
//  Copyright © 2025 Leboncoin. All rights reserved.
//

import Foundation

extension CaseIterable {

    // MARK: - Properties

    /// The readable name of the case.
    /// The consecutive one letter words are grouped (*inputOTP* -> "Input OTP").
    var name: String {
        let words = "\(self)".addSpacesBeforeCapitalLetter.capitalized
            .split(separator: " ")

        var groupedWords = [String]()
        var previousWordIsOneLetter = false

        for word in words {
            let isOneLetter = word.count == 1
            if isOneLetter, previousWordIsOneLetter, let lastWord = groupedWords.popLast() {
                groupedWords.append(lastWord + word)
            } else {
                groupedWords.append(String(word))
            }
            previousWordIsOneLetter = isOneLetter
        }

        return groupedWords.joined(separator: " ")
    }
}
