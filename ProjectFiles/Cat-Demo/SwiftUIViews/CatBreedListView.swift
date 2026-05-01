//
//  CatBreedListView.swift
//  Cat-Demo
//
//  Created by Prasad Kukkala on 4/30/26.
//

import SwiftUI

struct CatBreedListView: View {
    @StateObject private var viewModel: CatBreedViewModel
        
    init() {
        _viewModel = StateObject(wrappedValue: CatBreedViewModel())
    }
    
    var body: some View {
        showContent
            .searchable(text: $viewModel.searchText, prompt: "Filter by breed name")
            .onAppear {
                viewModel.fetchCatBreeds()
            }
    }
    
    @ViewBuilder
    var showContent: some View {
        switch viewModel.uiState {
        case .idle, .loading:
            ProgressView()
        case .loaded:
            setupBreedsList()
        case .error(let errorSring):
            if #available(iOS 17.0, *) {
                ContentUnavailableView(
                    "Unable to Load Breeds",
                    systemImage: "wifi.exclamationmark",
                    description: Text(errorSring)
                )
                .overlay(alignment: .bottom) {
                    Button("Try Again") {
                        Task {
                            viewModel.fetchCatBreeds()
                        }
                    }
                    .buttonStyle(.borderedProminent)
                    .padding(.bottom, 32)
                }
            } else {
                // Fallback on earlier versions
                Text(errorSring)
                    .font(.caption)
                    .foregroundStyle(.red)
            }
        }
    }
    
    @ViewBuilder
    func setupBreedsList() -> some View {
        NavigationStack {
            List(viewModel.filteredBreeds) { breed in
                NavigationLink {
                    CatBreedDetailView(breed: breed)
                } label: {
                    CatBreedRowView(breed: breed)
                }
            }
            .listStyle(.plain)
            .navigationTitle("Cat Breeds")
        }
    }
}
