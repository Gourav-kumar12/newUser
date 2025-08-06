//
//  Model.swift
//  User
//
//  Created by Gourav  on 06/08/25.
//

import Foundation

struct Model: Identifiable,Codable {
    let id : Int
    let name : String
    let email : String
    let address : Address
    let phone : String
    let company : Company
    
    struct Company: Codable {
        let name: String
    }

    struct Address: Codable {
        let street: String
        let suite: String
        let city: String
        let zipcode: String

        var fullAddress: String {
            "\(street), \(suite), \(city), \(zipcode)"
        }
    }
    
    //image url
    var imageURL : String?
}
