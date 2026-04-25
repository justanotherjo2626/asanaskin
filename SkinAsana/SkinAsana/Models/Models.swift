//
//  Models.swift
//  SkinAsana
//

//
import Foundation

struct TaskModel: Codable, Identifiable, Equatable {
    let id = UUID().uuidString
  let gid: String
  let name: String

  enum CodingKeys: String, CodingKey {
    case gid = "gid"
    case name = "name"
  }
}

struct NextPageModel: Codable {
  let uri: String
  let offset: String?
  let path: String?

  enum CodingKeys: String, CodingKey {
    case uri = "uri"
    case offset = "offset"
    case path = "path"
  }
}

struct ApiResponseModel: Codable {
  let data: [TaskModel]
  let nextPage: NextPageModel?

  enum CodingKeys: String, CodingKey {
    case data = "data"
    case nextPage = "next_page"
  }
}
