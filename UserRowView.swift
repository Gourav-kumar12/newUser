//
//  UserRowView.swift
//  User
//
//  Created by Gourav  on 06/08/25.
//

import SwiftUI

struct UserRowView: View {
    let user: Model

    var body: some View {
        HStack {
            AsyncImage(url: URL(string: "https://i.pravatar.cc/150?img=\(user.id)")) { image in
                image.resizable()
            } placeholder: {
                ProgressView()
            }
            .frame(width: 50, height: 50)
            .clipShape(Circle())

            VStack(alignment: .leading) {
                Text(user.name).font(.headline)
                Text(user.email).font(.subheadline).foregroundColor(.gray)
            }
        }
    }
}


   
