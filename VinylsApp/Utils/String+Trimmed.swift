//
//  String+Trimmed.swift
//  VinylsApp
//
//  Created by Chabane on 03/08/2025.
//

import Foundation

extension String {
    func trimmed() -> String {
        trimmingCharacters(in: .whitespacesAndNewlines)
    }
}
