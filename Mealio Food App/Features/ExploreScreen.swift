//
//  ExploreScreen.swift
//  Mealio Food App
//
//  Created by Toluwalase on 24/11/2026.
//

import SwiftUI

struct ExploreScreen: View {
    var body: some View {
        VStack{
            HStack{
                AppText(title: "Explore", fontSize: 20, textColor: .black, custom: "Roboto-Bold")
                
                Spacer()
                
                HStack(spacing: 29){
                    Image(systemName: "magnifyingglass")
                        .resizable()
                        .scaledToFit()
                        .padding()
                        .frame(width: 48, height: 48)
                        .overlay(
                            Circle()
                                .fill(Color("grey")).opacity(0.1)
                        )
                    
                    Image(systemName: "heart")
                        .resizable()
                        .scaledToFit()
                        .padding()
                        .frame(width: 48, height: 48)
                        .overlay(
                            Circle()
                                .fill(Color("grey")).opacity(0.1)
                        )
                }
            }
        }
    }
}

#Preview {
    ExploreScreen()
}
