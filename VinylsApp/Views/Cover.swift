//
//  Cover.swift
//  VinylsApp
//
//  Created by Chabane on 28/07/2025.
//

import SwiftUI
import UIKit

struct Cover: View {
    let data: Data?

    var body: some View {
        Group {
            if let data, let image = UIImage(data: data) {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
            } else {
                ZStack {
                    Rectangle().fill(Color.gray.opacity(0.15))
                    Image(systemName: "opticaldisc")
                        .font(.largeTitle)
                        .foregroundStyle(.secondary)
                }
            }
        }
        .background(.thinMaterial)
        .clipped()
    }
}

#Preview {
    Cover(data: nil)
        .frame(width: 120, height: 120)
        .previewLayout(.sizeThatFits)
        .padding()
}
