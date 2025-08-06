//
//  APIService.swift
//  User
//
//  Created by Gourav  on 06/08/25.
//
import Foundation

class APIService {
    static let shared = APIService()
    private let url = URL(string: "https://jsonplaceholder.typicode.com/users")!

    func fetchUsers() async throws -> [Model] {
        let (data, _) = try await URLSession.shared.data(from: url)
        return try JSONDecoder().decode([Model].self, from: data)
    }
}
