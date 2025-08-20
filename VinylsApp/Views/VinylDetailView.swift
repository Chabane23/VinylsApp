//
//  VinylDetailView.swift
//  VinylsApp
//
//  Created by Chabane on 28/07/2025.
//

import SwiftUI

struct VinylDetailView: View {
    let vinyl: Vinyl

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                if let coverData = vinyl.cover, let uiImage = UIImage(data: coverData) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFit()
                        .cornerRadius(12)
                        .shadow(radius: 6)
                } else {
                    Image(systemName: "opticaldisc")
                        .font(.system(size: 100))
                        .padding()
                }

                VStack(alignment: .leading, spacing: 8) {
                    Text(vinyl.project)
                        .font(.largeTitle)
                        .fontWeight(.bold)

                    Text(vinyl.artist)
                        .font(.title2)

                    Text("\(vinyl.genre.displayName) • \(vinyl.year)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                Spacer()
            }
            .padding()
        }
        .navigationTitle(vinyl.project)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    VinylDetailView(vinyl: SampleData.vinyls.first!)
}
