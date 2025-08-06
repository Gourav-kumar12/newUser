import SwiftUI

struct UserDetailView: View {
    let user: Model

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("📞 Phone: \(user.phone)")
            Text("🏢 Company: \(user.company.name)")
            Text("🏠 Address: \(user.address.fullAddress)")
            Spacer()
        }
        .padding()
        .navigationTitle(user.name)
    }
}
