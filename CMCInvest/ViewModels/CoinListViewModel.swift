//
//  CoinListViewModel.swift
//  CMCInvest
//
//  Created by Tejash Barbhaya on 15/12/25.
//

import Foundation
import Combine

@MainActor
class CoinListViewModel: ObservableObject {
    @Published var coins: [Coin] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let service: NetworkServiceProtocol

    init(service: NetworkServiceProtocol) {
        self.service = service
    }
    
    func fetchCoins() async {
        isLoading = true
        errorMessage = nil
        
        do {
            coins = try await self.service.fetchCoins()
        } catch {
            errorMessage = error.localizedDescription
        }
        
        isLoading = false
    }
}
