//
//  SampleData.swift
//  VinylsApp
//
//  Created by Chabane on 28/07/2025.
//

import UIKit

struct SampleData {
    static let vinyls: [Vinyl] = [
        Vinyl(artist: "Marvin Gaye", project: "What's Going On", year: 1971, genre: .soul, cover: UIImage(named: "marvin_gaye")?.jpegData(compressionQuality: 0.9)),
        Vinyl(artist: "Aretha Franklin", project: "Lady Soul", year: 1968, genre: .soul, cover: UIImage(named: "aretha_franklin")?.jpegData(compressionQuality: 0.9)),
        Vinyl(artist: "Stevie Wonder", project: "Songs in the Key of Life", year: 1976, genre: .soul, cover: UIImage(named: "stevie_wonder")?.jpegData(compressionQuality: 0.9)),
        Vinyl(artist: "Erykah Badu", project: "Baduizm", year: 1997, genre: .neoSoul, cover: UIImage(named: "erykah_badu")?.jpegData(compressionQuality: 0.9)),
        Vinyl(artist: "D'Angelo", project: "Voodoo", year: 2000, genre: .neoSoul, cover: UIImage(named: "dangelo")?.jpegData(compressionQuality: 0.9)),
        Vinyl(artist: "Sade", project: "Love Deluxe", year: 1992, genre: .neoSoul, cover: UIImage(named: "sade")?.jpegData(compressionQuality: 0.9)),
        Vinyl(artist: "Solange", project: "A Seat at the Table", year: 2016, genre: .neoSoul, cover: UIImage(named: "solange")?.jpegData(compressionQuality: 0.9)),
        Vinyl(artist: "Frank Ocean", project: "Blonde", year: 2017, genre: .rnb, cover: UIImage(named: "frank_ocean")?.jpegData(compressionQuality: 0.9)),
        Vinyl(artist: "John Legend", project: "Get Lifted", year: 2004, genre: .neoSoul, cover: UIImage(named: "john_legend")?.jpegData(compressionQuality: 0.9)),
    ]
}
