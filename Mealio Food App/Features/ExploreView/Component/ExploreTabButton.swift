//
//  ExploreTabButton.swift
//  Mealio Food App
//
//  Created by Toluwalase on 03/12/2026.
//

import SwiftUI

struct ExploreTabButton: View {
    let title: String
       let isSelected: Bool
       let action: () -> Void
    var body: some View {
        Button(action: action) {
                    VStack(spacing: 8) {
                        AppText(title:title, fontSize: 15, textColor: isSelected ? .black : .gray, custom: isSelected ? "Roboto-Medium" : "Roboto-Regular")
                           

                        Capsule()
                            .fill(isSelected ? Color.green : .clear)
                            .frame(width:50, height: 4)
                    }
                }
                .buttonStyle(.plain)
    }
}

#Preview {
    ExploreTabButton(title: "Meals", isSelected: true, action: {})
}
