//
//  CatBreedViewModel.swift
//  Cat-Demo
//
//  Created by Prasad Kukkala on 4/30/26.
//

import Foundation
import Combine

enum ListViewState {
    case idle
    case loading
    case loaded
    case error(String)
}

protocol CatBreedProtocol {
    func fetchCatBreeds()
}

class CatBreedViewModel: CatBreedProtocol, ObservableObject {
    @Published public private(set) var breeds: [CatBreed] = []
    @Published var uiState: ListViewState = .idle
    @Published var searchText = ""
    
    public var filteredBreeds: [CatBreed] {
        let trimmedQuery = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedQuery.isEmpty else { return breeds }

        return breeds.filter {
            $0.name.localizedCaseInsensitiveContains(trimmedQuery)
        }
    }
    
    func fetchCatBreeds() {
        uiState = .loading
        Network.fetchCatBreeds { [weak self] results in
            guard let self else {
                return
            }
            
            switch results {
            case .success(let catBreeds):
                DispatchQueue.main.async { [weak self] in
                    guard let self else { return }
                    breeds = catBreeds
                    self.uiState = .loaded
                }
            case .failure(let error):
                DispatchQueue.main.async { [weak self] in
                    guard let self else { return }
                    self.uiState = .error(error.localizedDescription)
                }
            }
        }
    }
}
