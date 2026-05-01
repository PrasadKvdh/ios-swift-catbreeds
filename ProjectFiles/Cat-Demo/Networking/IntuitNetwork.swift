// Copyright © 2021 Intuit, Inc. All rights reserved.
import Foundation
import UIKit

/// Network interface
class Network {
    
    /// Errors from network responses
    ///
    /// - badUrl: URL could not be created
    /// - responseError: The request was unsuccessful due to an error
    /// - responseNoData: The request returned no usable data
    enum NetworkError: Error, LocalizedError {
        case badUrl
        case invalidRequest
        case invalidResponse
        case responseError(Int)
        case ImageDataError
        case responseNoData
        case decodeError
        
        var errorDescription: String? {
            switch self {
            case .badUrl:
                return "Bad Url"
            case .invalidRequest:
                return "Invalid Request"
            case .invalidResponse:
                return "Invalid Response"
            case .responseNoData:
                return "Empty Response"
            case .responseError(let code):
                return "Response Error with code: \(code)"
            case .ImageDataError:
                return "Image Data Error"
            case .decodeError:
                return "Decode error"
            }
        }
    }
    
    /// FetchCatBreeds - retrieve a list of cat breeds from The Cat API
    ///
    /// - Parameter completion: Closure that returns CatBreed on success, an Error on failure
    class func fetchCatBreeds(completion: @escaping (Swift.Result<[CatBreed], Error>) -> Void) {
        
        /// Create the URL for the request
        guard let url = URL(string: "https://api.thecatapi.com/v1/breeds?limit=10&page=0") else {
            return completion(Result.failure(NetworkError.badUrl))
        }
        
        /// Start a data task for the URL
        URLSession.shared.dataTask(with: url) { (data, response, error) in
            /// Check against errors
            guard error == nil,
                  let urlResponse = response as? HTTPURLResponse else {
                return completion(Result.failure(NetworkError.invalidResponse))
            }
            
            guard (200...299).contains(urlResponse.statusCode) else {
                return completion(Result.failure(NetworkError.responseError(urlResponse.statusCode)))
            }
            
            /// Check for non-nil response data
            guard let data = data else {
                return completion(Result.failure(NetworkError.responseNoData))
            }
            
            do {
                let breeds: [CatBreed]
                
                /// Decode the JSON response into a CatBreed object array
                breeds = try JSONDecoder().decode([CatBreed].self, from: data)
                
                /// Return the data
                completion(.success(breeds))

            } catch {
                /// Unable to decode the response
                print("Error occured: \(error.localizedDescription)")
                return completion(Result.failure(NetworkError.decodeError))
            }
        }.resume()
    }
    
    /// Fetch a cat image
    /// - Parameters:
    ///   - breedId: The breed ID (retrieved from the `fetchCatBreeds` call
    ///   - completion: Returns a UIImage or Error
    class func fetchCatImage(breedId: String, completion: @escaping (Swift.Result<UIImage, Error>) -> Void) {

        guard let url = URL(string: "https://api.thecatapi.com/v1/images/search?breed_ids=\(breedId)&include_breeds=true") else {
            return completion(Result.failure(NetworkError.badUrl))
        }
        
        URLSession.shared.dataTask(with: url) { (data, _, error) in
            guard error == nil else {
                return completion(Result.failure(NetworkError.invalidResponse))
            }
            
            guard let data = data else {
                return completion(Result.failure(NetworkError.responseNoData))
            }
            
            do {
                let catDetails: [CatDetails]
                
                catDetails = try JSONDecoder().decode([CatDetails].self, from: data)
                
                guard let catDetailImageUrl = catDetails.first?.url else {
                    return completion(Result.failure(NetworkError.responseNoData))
                }
                
                guard let catImageUrl = URL(string: catDetailImageUrl) else {
                    return completion(Result.failure(NetworkError.badUrl))
                }
                
                let imageData = try Data(contentsOf: catImageUrl)
                
                guard let image = UIImage(data: imageData) else {
                    return completion(Result.failure(NetworkError.ImageDataError))
                }
                
                completion(.success(image))

            } catch {
                return completion(Result.failure(NetworkError.decodeError))
            }

        }.resume()
    }
}
