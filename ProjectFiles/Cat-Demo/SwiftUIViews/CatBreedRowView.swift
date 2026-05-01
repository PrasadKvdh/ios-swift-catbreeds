//
//  CatBreedRowView.swift
//  Cat-Demo
//
//  Created by Prasad Kukkala on 4/30/26.
//

import SwiftUI

struct CatBreedRowView: View {
    @State var breed: CatBreed
    @StateObject private var imageLoader = ImageLoader()
    
    var body: some View {
        HStack(alignment: .top, spacing: 5) {
            HStack {
                if let image = imageLoader.image {
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFill()
                        .frame(maxWidth: 100, maxHeight: 100)
                        .clipped()
                        .padding()
                } else {
                    ZStack {
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color.secondary.opacity(0.12))
                        
                        Image(systemName: "cat.fill")
                            .font(.system(size: 44))
                            .foregroundStyle(.secondary)
                    }
                    .frame(width: 100, height: 100)
                }
            }
            
            VStack(alignment: .leading) {
                Text(breed.name)
                    .font(.title)
                Text(breed.description)
                    .font(.caption)
            }
            .padding(.leading, 10)
        }
        .onAppear {
            imageLoader.loadImage(breedId: breed.id)
        }
    }
}
