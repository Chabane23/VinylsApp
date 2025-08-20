//
//  VinylsViewModel.swift
//  VinylsApp
//
//  Created by Chabane on 28/07/2025.
//

import SwiftUI

final class VinylsViewModel: ObservableObject {
    @Published var vinyls: [Vinyl] = []
    @Published var search: String = ""
    @Published var selectedGenre: Genre?

    private let repo: VinylRepository

    init(repo: VinylRepository = UserDefaultsVinylRepository()) {
        self.repo = repo
        self.vinyls = repo.load()

        if vinyls.isEmpty {
            vinyls = SampleData.vinyls
            save()
        }
    }

    var filtered: [Vinyl] {
        vinyls.filter { vinyl in
            (selectedGenre == nil || vinyl.genre == selectedGenre)
            && (search.isEmpty || vinyl.artist.localizedCaseInsensitiveContains(search) || vinyl.project.localizedCaseInsensitiveContains(search))
        }
    }

    func add(_ vinyl: Vinyl) {
        vinyls.append(vinyl)
        save()
    }

    func delete(at offsets: IndexSet) {
        vinyls.remove(atOffsets: offsets)
        save()
    }

    private func save() {
        repo.save(vinyls)
    }
}
