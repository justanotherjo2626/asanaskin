//
//  ListsViewModel.swift
//  SkinAsana
//

//
import Foundation

@MainActor
class ListingsViewModel: ObservableObject {
    @Published var isLoading = false
    @Published var listings: [TaskModel] = []
    
    private let apiService: ListingsAPIService
    let imageLoader: ImageDownloader
    
    init(apiService: ListingsAPIService = .init(), imageLoader: ImageDownloader = .shared) {
        self.apiService = apiService
        self.imageLoader = imageLoader
    }

    func fetchListings() async {
        guard !isLoading else { return }
        isLoading = true
        
        do {
            let updatedListings = await apiService.fetchListings()
            if self.listings.isEmpty {
                self.listings = updatedListings
            } else {
                self.listings.append(contentsOf: updatedListings)
            }
            for listing in updatedListings {
                await imageLoader.setImage(gid: listing.gid)
            }
        }
        isLoading = false
    }
    
    private enum URLError: Error {
        case invalidURLFormat
    }
}
