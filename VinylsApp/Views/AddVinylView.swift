//
//  AddVinylView.swift
//  VinylsApp
//
//  Created by Chabane on 28/07/2025.
//

import SwiftUI

struct AddVinylView: View {
    @EnvironmentObject private var vm: VinylsViewModel
    @Binding var isPresented: Bool

    @State private var artist: String = ""
    @State private var project: String = ""
    @State private var year: String = ""
    @State private var genre: Genre = .soul
    @State private var cover: UIImage?

    @State private var showImagePicker = false

    var body: some View {
        NavigationStack {
            Form {
                Section("Infos") {
                    TextField("Artiste / Groupe", text: $artist)
                    TextField("Nom du projet", text: $project)
                    TextField("Année", text: $year)
                        .keyboardType(.numberPad)
                    Picker("Genre", selection: $genre) {
                        ForEach(Genre.allCases) { g in
                            Text(g.displayName).tag(g)
                        }
                    }
                }

                Section("Cover") {
                    if let cover {
                        Image(uiImage: cover)
                            .resizable()
                            .scaledToFit()
                            .frame(height: 150)
                            .cornerRadius(8)
                    } else {
                        Button("Choisir une image") {
                            showImagePicker = true
                        }
                    }
                }
            }
            .navigationTitle("Ajouter un vinyle")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Annuler") { isPresented = false }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Ajouter") {
                        guard let yearInt = Int(year) else { return }
                        let newVinyl = Vinyl(
                            artist: artist.trimmed(),
                            project: project.trimmed(),
                            year: yearInt,
                            genre: genre,
                            cover: cover?.jpegData(compressionQuality: 0.9)
                        )
                        vm.add(newVinyl)
                        isPresented = false
                    }
                    .disabled(artist.trimmed().isEmpty || project.trimmed().isEmpty || year.trimmed().isEmpty)
                }
            }
            .sheet(isPresented: $showImagePicker) {
                ImagePicker(image: $cover)
            }
        }
    }
}
