//
//  ViewModel.swift
//  User
//
//  Created by Gourav  on 06/08/25.
//

import Foundation

@MainActor
class UserViewModel: ObservableObject {
    
    @Published var users: [Model] = []
    @Published var isLoading : Bool = false
    @Published var errorMessage : String?
    
    func loadUsers() async {
        isLoading = true
        do{
            let data = try await APIService.shared.fetchUsers()
            self.users = data
            errorMessage = nil
        }catch{
            errorMessage =  "message loder issue "
        }
        isLoading = false
    }
    
}

