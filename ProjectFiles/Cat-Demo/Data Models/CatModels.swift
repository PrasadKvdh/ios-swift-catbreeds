// Copyright © 2021 Intuit, Inc. All rights reserved.
import Foundation

/// Data Model for network response
struct CatBreed: Decodable, Identifiable {
    /// internal ID
    let id: String
    
    /// Name of cat (e.g. "Somali")
    let name: String
    
    /// Description
    let description: String
    
    /// Simple phrase describing cat - ex. "Active, energetic, independent, intelligent, gentle"
    let temperament: String
    
    /// Range (e.g. 12-16)
    let lifeSpan: String
    
    /// Reference
    let wikipediaURLString: String
    
    /// Traits (0 or 1)
    let experimental: Int?
    let hairless: Int?
    let indoor: Int?
    let lap: Int?
    let hypoallergenic: Int?
    let rare: Int?
    let natural: Int?
    
    /// Characteristic rankings (0 to 5)
    let adaptability: Int?
    let affectionLevel: Int?
    let childFriendly: Int?
    let dogFriendly: Int?
    let energyLevel: Int?
    let grooming: Int?
    let healthIssues: Int?
    let intelligence: Int?
    let sheddingLevel: Int?
    let socialNeeds: Int?
    let strangerFriendly: Int?
    let vocalisation: Int?
    
    struct CatImage: Decodable {
        let id: String?             // "k71ULYfRr"
        let width: Int?             // 2048
        let height: Int?            // 1554
        let url: String?            // "https://cdn2.thecatapi.com/images/k71ULYfRr.jpg"
    }
    
    let referenceImageId: String? // "k71ULYfRr"
    let image: CatImage?
    
    enum CodingKeys: String, CodingKey {
        case id
        case name
        case description
        case temperament
        case lifeSpan = "life_span"
        case experimental
        case hairless
        case indoor
        case lap
        case hypoallergenic
        case rare
        case natural
        case affectionLevel = "affection_level"
        case childFriendly = "child_friendly"
        case dogFriendly = "dog_friendly"
        case energyLevel = "energy_level"
        case healthIssues = "health_issues"
        case sheddingLevel = "shedding_level"
        case socialNeeds = "social_needs"
        case strangerFriendly = "stranger_friendly"
        case grooming
        case intelligence
        case adaptability
        case wikipediaURLString = "wikipedia_url"
        case image
        case referenceImageId = "reference_image_id"
        case vocalisation
    }
}

struct CatDetails: Decodable {
    let breeds: [CatBreedDetails]?
    
    struct CatBreedDetails: Decodable {
        let id: String?
        let name: String?
        let temperament: String?
    }
    
    let url: String?    // image URL
}
