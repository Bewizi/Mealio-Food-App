//
//  ExploreScreen.swift
//  Mealio Food App
//
//  Created by Toluwalase on 24/11/2026.
//

import SwiftUI


struct ExploreScreen: View {
    @State private var selectedCategory = "For You"
    var body: some View {
        VStack(alignment: .leading){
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
            .padding(.bottom, 20)
            
            HStack(spacing: 21){
                AppText(title:"Meals", fontSize: 15, textColor: .black, custom: "Roboto-Medium" )
                AppText(title:"Restaurant", fontSize: 15, textColor: .grey, custom: "Roboto-Regular" )
            }
            .padding(.bottom, 17)
            
            
            
         MealsView()
        }
        .padding(.horizontal, 20)
    }
}




#Preview {
    ExploreScreen()
}
