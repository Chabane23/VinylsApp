//
//  VinylListView.swift
//  VinylsApp
//
//  Created by Chabane on 28/07/2025
//

import SwiftUI

struct VinylListView: View {
    @EnvironmentObject private var vm: VinylsViewModel
    @State private var showingAdd = false

    var body: some View {
        VStack(spacing: 0) {
            // Recherche + Menu Genre
            HStack {
                // Recherche moderne
                TextField("Rechercher…", text: $vm.search)
                    .textFieldStyle(.roundedBorder)

                // Menu Genre
                Menu {
                    Button("Tous les genres", action: { vm.selectedGenre = nil })
                    Divider()
                    ForEach(Genre.allCases) { g in
                        Button(g.displayName) { vm.selectedGenre = g }
                    }
                } label: {
                    Label(vm.selectedGenre?.displayName ?? "Genre",
                          systemImage: "line.3.horizontal.decrease.circle")
                }
            }
            .padding(.horizontal)
            .padding(.top, 8)

            // Liste des vinyles
            List {
                if vm.filtered.isEmpty {
                    emptyState
                } else {
                    ForEach(vm.filtered) { vinyl in
                        NavigationLink(value: vinyl.id) {
                            VinylRow(vinyl: vinyl)
                        }
                    }
                    .onDelete(perform: vm.delete)
                }
            }
            .listStyle(.insetGrouped)
        }
        .navigationTitle("Mes vinyles")
        .navigationBarTitleDisplayMode(.large)
        .navigationDestination(for: UUID.self) { id in
            if let vinyl = vm.vinyls.first(where: { $0.id == id }) {
                VinylDetailView(vinyl: vinyl)
            }
        }
        .sheet(isPresented: $showingAdd) {
            AddVinylView(isPresented: $showingAdd)
                .presentationDetents([.medium, .large])
        }
        // Toolbar
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: { showingAdd = true }) {
                    Label("Ajouter", systemImage: "plus")
                }
            }
        }
    }

    private var emptyState: some View {
        VStack(spacing: 12) {
            Image(systemName: "opticaldisc")
                .font(.system(size: 48))
            Text("Aucun vinyle")
                .font(.headline)
            Text("Ajoutez votre premier vinyle avec le bouton ‘Ajouter’.")
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .center)
        .padding(.vertical, 40)
    }
}

#Preview {
    NavigationStack {
        VinylListView()
            .environmentObject(VinylsViewModel())
    }
}
