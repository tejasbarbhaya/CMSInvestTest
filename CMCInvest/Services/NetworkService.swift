//
//  NetworkService.swift
//  CMCInvest
//
//  Created by Tejash Barbhaya on 15/12/25.
//

import Foundation

enum NetworkError: Error, LocalizedError {
    case invalidURL
    case requestFailed(underlying: Error)
    case invalidResponse(statusCode: Int)
    case noData
    case decodingError(underlying: Error)

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL."
        case .requestFailed(let underlying):
            return "Network request failed: \(underlying.localizedDescription)"
        case .invalidResponse(let statusCode):
            return "Invalid server response: status \(statusCode)."
        case .noData:
            return "No data received from server."
        case .decodingError(let underlying):
            return "Decoding failed: \(underlying.localizedDescription)"
        }
    }
}


class NetworkService : NetworkServiceProtocol {
    static let shared = NetworkService()
    
    //MARK: Common Method
    func performRequest<T: Decodable>(
        urlString: String,
        responseType: T.Type,
        timeout: TimeInterval = 15
    ) async throws -> T {
        
        // Validate URL
        guard let url = URL(string: urlString) else {
            throw NetworkError.invalidURL
        }

        // Configure session with timeout
        let config = URLSessionConfiguration.default
        config.timeoutIntervalForRequest = timeout           // time to wait for response
        config.timeoutIntervalForResource = timeout * 2     // total time for resource
        let session = URLSession(configuration: config)
        
        // Create request
        var request = URLRequest(url: url)
        request.timeoutInterval = timeout

        do {
            let (data, response) = try await session.data(for: request)
            
            guard let httpResponse = response as? HTTPURLResponse else {
                throw NetworkError.invalidResponse(statusCode: -1)
            }
            guard (200...299).contains(httpResponse.statusCode) else {
                throw NetworkError.invalidResponse(statusCode: httpResponse.statusCode)
            }
            
            do {
                let decoded = try JSONDecoder().decode(T.self, from: data)
                return decoded
            } catch {
                throw NetworkError.decodingError(underlying: error)
            }
        } catch {
            throw NetworkError.requestFailed(underlying: error)
        }
    }

    //MARK: API Calls
    func fetchCoins() async throws -> [Coin] {
        return try await performRequest(
            urlString: API.coinListURL,
            responseType: [Coin].self
        )
    }

    func fetchCoinDetail(id: String) async throws -> CoinDetail? {
        
        let results: [CoinDetail] = try await performRequest(
            urlString: API.coinDetailURL(for: id),
            responseType: [CoinDetail].self
        )
        
        guard let first = results.first else {
            throw NetworkError.noData
        }
        return first
    }
}

//MARK: NetworkService Protocol
protocol NetworkServiceProtocol {
    func fetchCoins() async throws -> [Coin]
    func fetchCoinDetail(id: String) async throws -> CoinDetail?
}
