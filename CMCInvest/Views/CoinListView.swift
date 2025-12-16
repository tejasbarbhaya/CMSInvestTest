//
//  CoinListView.swift
//  CMCInvest
//
//  Created by Tejash Barbhaya on 15/12/25.
//

import SwiftUI

struct CoinListView: View {
    @Environment(\.colorScheme) private var colorScheme
    @StateObject private var viewModel = CoinListViewModel(service: NetworkService.shared)
    @State private var selectedCoinID: String?

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading) {
                if viewModel.isLoading {
                    ProgressView("Loading…")
                } else if let error = viewModel.errorMessage {
                    VStack {
                        Text(error).foregroundColor(.red)
                        Button("Retry") {
                            Task { await viewModel.fetchCoins() }
                        }.foregroundColor(Color("theamColor"))
                    }
                } else {
                    List(viewModel.coins) { coin in
                        NavigationLink(value: coin.id) {
                            CoinRowView(coin: coin)
                        }
                    }
                    .padding(.top, -50)
                    .refreshable {
                        Task { await viewModel.fetchCoins() }
                    }
                    .listStyle(.plain)
                }
                Spacer()
            }
            .frame(maxHeight: .infinity, alignment: .top)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Crypto Coins")
                        .foregroundColor(Color("theamColor"))
                        .font(.headline)
                }
            }
            .navigationDestination(for: String.self) { coinID in
                CoinDetailView(coinID: coinID)
            }
        }
        
        .task { await viewModel.fetchCoins() }
    }
}

