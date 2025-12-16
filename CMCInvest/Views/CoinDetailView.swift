//
//  CoinDetailView.swift
//  CMCInvest
//
//  Created by Tejash Barbhaya on 15/12/25.
//

import SwiftUI

@MainActor
struct CoinDetailView: View {
    @StateObject private var viewModel = CoinDetailViewModel(service: NetworkService.shared)
    let coinID: String

    var body: some View {
        Group {
            if viewModel.isLoading {
                ProgressView("Loading…")
            } else if let detail = viewModel.detail {
                ScrollView {
                    VStack(alignment: .leading, spacing: 0) {
                        AsyncImage(url: URL(string: detail.image)) { phase in
                            switch phase {
                            case .empty:
                                ProgressView()
                            case .success(let img):
                                img.resizable()
                                   .scaledToFit()
                                   .frame(width: 120, height: 120)
                            case .failure:
                                Image(systemName: "photo")
                            @unknown default:
                                EmptyView()
                            }
                        }
                        .frame(maxWidth: .infinity)
                        
                        Text(detail.name)
                            .foregroundColor(Color("theamColor"))
                            .font(.largeTitle)
                            .bold()
                        
                        VStack(alignment: .leading, spacing: 8) {
                            InfoRow(title: "Symbol", value: detail.symbol.uppercased())
                            InfoRow(title: "Price", value: detail.current_price.map { String(format: "$%.2f", $0) } ?? "-")
                            InfoRow(title: "Market Cap", value: detail.market_cap.map { String(format: "$%.0f", $0) } ?? "-")
                            InfoRow(title: "Rank", value: detail.market_cap_rank.map { String($0) } ?? "-")
                            InfoRow(title: "24h High", value: detail.high_24h.map { String(format: "$%.2f", $0) } ?? "-")
                            InfoRow(title: "24h Low", value: detail.low_24h.map { String(format: "$%.2f", $0) } ?? "-")
                            InfoRow(title: "ATH", value: detail.ath.map { String(format: "$%.2f", $0) } ?? "-")
                            InfoRow(title: "ATH Change", value: detail.ath_date ?? "-")
                        }
                        .font(.subheadline)
                        .padding(.horizontal)
                    }
                    .padding()
                }
            } else if let error = viewModel.errorMessage {
                Text(error).foregroundColor(.red)
            }
        }
        //.navigationTitle("Coin Details")
        //.navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Coin Details")
                    .foregroundColor(Color("theamColor"))
                    .font(.headline)
            }
        }
        .task {
            await viewModel.fetchCoinDetails(id: coinID)
        }
    }
}

struct InfoRow: View {
    let title: String
    let value: String

    var body: some View {
        HStack {
            Text(title + ":").foregroundColor(Color("theamColor")).bold()
            Spacer()
            Text(value).foregroundColor(Color("theamColor"))
        }
        .padding(.vertical, 4)
    }
}
