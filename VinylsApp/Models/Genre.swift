//
//  Genre.swift
//  VinylsApp
//
//  Created by Chabane on 28/07/2025.
//

import Foundation

enum Genre: String, CaseIterable, Codable, Identifiable {
    case soul = "Soul"
    case neoSoul = "Neo Soul"
    case rnb = "R&B"

    var id: String { rawValue }
    var displayName: String { rawValue }
}
