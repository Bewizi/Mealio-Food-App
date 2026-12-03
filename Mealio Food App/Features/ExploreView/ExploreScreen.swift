//
//  ExploreScreen.swift
//  Mealio Food App
//
//  Created by Toluwalase on 24/11/2026.
//

import SwiftUI

enum ExploreTab{
    case meals
    case restaurant
}

struct ExploreScreen: View {
    @State private var selectedCategory = "For You"
    @State private var selectedTab: ExploreTab = .meals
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
            
            
            tabSelector
            
            Group {
                switch selectedTab {
                case .meals:
                    MealsView()
                    
                case .restaurant:
                    RestaurantView()
                }
            }
            .padding(.top, 28)
        }
        .padding(.horizontal, 20)
        .background(Color("white"))
    }
    
    
    private var tabSelector: some View{
        HStack(spacing: 18) {
            ExploreTabButton(
                title: "Meals",
                isSelected: selectedTab == .meals
            ) {
                selectedTab = .meals
            }
            
            ExploreTabButton(
                title: "Restaurant",
                isSelected: selectedTab == .restaurant
            ) {
                selectedTab = .restaurant
            }
            
            Spacer()
        }
    }
}




#Preview {
    ExploreScreen()
}
