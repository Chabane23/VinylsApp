//
//  VinylRow.swift
//  VinylsApp
//
//  Created by Chabane on 28/07/2025.
//

import SwiftUI

struct VinylRow: View {
    let vinyl: Vinyl

    var body: some View {
        HStack {
            if let coverData = vinyl.cover, let uiImage = UIImage(data: coverData) {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 50, height: 50)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            } else {
                Image(systemName: "opticaldisc")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 50, height: 50)
            }

            VStack(alignment: .leading) {
                Text(vinyl.artist)
                    .font(.headline)
                Text(vinyl.project)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Text("\(vinyl.year)")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }
}
