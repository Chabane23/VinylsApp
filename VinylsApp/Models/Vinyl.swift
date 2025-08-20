//
//  Vinyl.swift
//  VinylsApp
//
//  Created by Chabane on 28/07/2025.
//

import Foundation

struct Vinyl: Identifiable, Codable {
    let id: UUID
    var artist: String
    var project: String
    var year: Int
    var genre: Genre
    var cover: Data?

    init(id: UUID = UUID(),
         artist: String,
         project: String,
         year: Int,
         genre: Genre,
         cover: Data? = nil) {
        self.id = id
        self.artist = artist
        self.project = project
        self.year = year
        self.genre = genre
        self.cover = cover
    }
}
