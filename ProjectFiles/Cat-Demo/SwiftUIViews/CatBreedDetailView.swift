//
//  CatBreedDetailView.swift
//  Cat-Demo
//
//  Created by Prasad Kukkala on 4/30/26.
//

import SwiftUI

struct CatBreedDetailView: View {
    @State var breed: CatBreed
    @StateObject private var imageLoader = ImageLoader()
    
    var body: some View {
        VStack {
            HStack {
                if let image = imageLoader.image {
                    Image(uiImage: image)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(maxWidth: .infinity)
                        .frame(height: 300)
                        .clipped()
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
        }
        
        ScrollView {
            VStack(alignment: .leading) {
                Text(breed.name)
                    .font(.largeTitle.bold())

                Text(breed.description)
                    .font(.body)
                    .foregroundStyle(.secondary)
            }

            Group {
                DetailRow(title: "Temperament", value: breed.temperament)
                DetailRow(title: "Life Span", value: "\(breed.lifeSpan) years")

                if let affectionLevel = breed.affectionLevel {
                    DetailRow(title: "Affection Level", value: "\(affectionLevel)/5")
                }

                if let energyLevel = breed.energyLevel {
                    DetailRow(title: "Energy Level", value: "\(energyLevel)/5")
                }

                if let intelligence = breed.intelligence {
                    DetailRow(title: "Intelligence", value: "\(intelligence)/5")
                }

                if let childFriendly = breed.childFriendly {
                    DetailRow(title: "Child Friendly", value: "\(childFriendly)/5")
                }

                if let dogFriendly = breed.dogFriendly {
                    DetailRow(title: "Dog Friendly", value: "\(dogFriendly)/5")
                }
            }

            if let wikipediaURL = URL(string: breed.wikipediaURLString) {
                Link("Read more on Wikipedia", destination: wikipediaURL)
                    .font(.headline)
            }
        }
        .padding([.leading, .bottom, .trailing], 10)
        .onAppear {
            imageLoader.loadImage(breedId: breed.id)
        }
    }
}

private struct DetailRow: View {
    let title: String
    let value: String

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
                .textCase(.uppercase)

            Text(value)
                .font(.body)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.secondary.opacity(0.08))
        )
    }
}
