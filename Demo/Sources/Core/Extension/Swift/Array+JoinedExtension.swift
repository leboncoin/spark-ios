//
//  Array+JoinedExtension.swift
//  SparkDemo
//
//  Created by robin.lemaire on 07/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation

extension Array where Element == String {

    /// The elements joined with a comma, *nil* if the array is empty.
    func joinedOrNil() -> String? {
        self.isEmpty ? nil : self.joined(separator: ", ")
    }
}
