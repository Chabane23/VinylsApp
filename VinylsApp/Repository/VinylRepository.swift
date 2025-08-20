//
//  VinylRepository.swift
//  VinylsApp
//
//  Created by Chabane on 28/07/2025.
//

import Foundation

protocol VinylRepository {
    func load() -> [Vinyl]
    func save(_ vinyls: [Vinyl])
}

// UserDefaults implementation
final class UserDefaultsVinylRepository: VinylRepository {
    private let key = "vinyls_key"

    func load() -> [Vinyl] {
        guard let data = UserDefaults.standard.data(forKey: key) else { return [] }
        return (try? JSONDecoder().decode([Vinyl].self, from: data)) ?? []
    }

    func save(_ vinyls: [Vinyl]) {
        if let data = try? JSONEncoder().encode(vinyls) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }
}

// In-memory for previews
final class InMemoryVinylRepository: VinylRepository {
    private var storage: [Vinyl]

    init(initial: [Vinyl] = []) {
        self.storage = initial
    }

    func load() -> [Vinyl] { storage }
    func save(_ vinyls: [Vinyl]) { storage = vinyls }
}
