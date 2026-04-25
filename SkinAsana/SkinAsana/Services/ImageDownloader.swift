//
//  ImageLoaderManager.swift
//  SkinAsana
//

//
import Foundation

actor ImageDownloader {
    static let shared = ImageDownloader()
    private let networkClient: NetworkClient
    let cache = NSCache<NSString, NSString>()
    
    init(networkClient: NetworkClient = NetworkClient()) {
        self.networkClient = networkClient
    }
    
    nonisolated
    func getImage(gid: String) -> URL? {
        if let imageURLString = cache.object(forKey: gid as NSString) as? String,
           let imageURL = URL(string: imageURLString) {
            return imageURL
        }
        return nil
    }
    
    func setImage(gid: String) async {
        if let _ = cache.object(forKey: gid as NSString) {
            return
        }
        
        var urlComponents = URLComponents()
        urlComponents.scheme = "https"
        urlComponents.host = "app.asana.com"
        urlComponents.path = "/api/1.0/tasks/\(gid)/attachments"
        if let url = urlComponents.url {
            do {
                let data = try await networkClient.makeHTTPRequest(url: url)
                guard let json = try JSONSerialization.jsonObject(with: data, options: []) as? [String: Any?],
                let data = json["data"] as? [[String: Any?]],
                      let attachmentID = data.first?["gid"] as? String else {
                    print("Invalid jsonFormat")
                    return
                }
                urlComponents.path = "/api/1.0/attachments/\(attachmentID)"
                if let attachmentsUrl = urlComponents.url {
                        let data = try await networkClient.makeHTTPRequest(url: attachmentsUrl)
                        guard let json = try JSONSerialization.jsonObject(with: data, options: []) as? [String: Any?],
                              let data = json["data"] as? [String: Any?],
                                let imageURLString = data["view_url"] as? String
                        else {
                            return
                        }
                       
                    cache.setObject(imageURLString as NSString, forKey: gid as NSString)
                        return
                }
            } catch {
                
            }
        }
    }
}
