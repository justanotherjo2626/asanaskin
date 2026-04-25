//
//  SkinAsana
//  ListingsView.swift
//

//

import SwiftUI

struct ListingsView: View {
    @StateObject private var viewModel = ListingsViewModel()
    var body: some View {
        ScrollView {
            LazyVStack {
                ForEach(viewModel.listings) { listing in
                    CardView(listing: listing)
                        .task {
                            if let lastListing = viewModel.listings.last, listing == lastListing {
                                await viewModel.fetchListings()
                            }
                        }
                }
            }
        }
        .task {
            await viewModel.fetchListings()
        }
    }
    
    private func CardView(listing: TaskModel) -> some View {
        HStack {
            AsyncImage(url: viewModel.imageLoader.getImage(gid: listing.gid), content: { image in
                image
                    .resizable()
                    .frame(width: 100, height: 100)
            }, placeholder: {
                ProgressView()
            })
            Text("This is listing view \(listing.name)")
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
