//
//  CoinDetailViewModel.swift
//  CMCInvest
//
//  Created by Tejash Barbhaya on 15/12/25.
//

import Foundation
import Combine

@MainActor
class CoinDetailViewModel: ObservableObject {
    @Published var detail: CoinDetail?
    @Published var isLoading = false
    @Published var errorMessage: String?
    private let service: NetworkServiceProtocol
    
    init(service: NetworkServiceProtocol) {
        self.service = service
    }
    
    func fetchCoinDetails(id: String) async {
        isLoading = true
        errorMessage = nil
        
        do {
            detail = try await self.service.fetchCoinDetail(id: id)
        } catch {
            errorMessage = error.localizedDescription
        }
        
        isLoading = false
    }
}

