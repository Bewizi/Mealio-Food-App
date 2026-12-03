//
//  OrdersScreen.swift
//  Mealio Food App
//
//  Created by Toluwalase on 24/11/2026.
//

import SwiftUI

enum ActivityTab{
    case all
    case ongoing
    case completed
}

struct OrdersScreen: View {
    @State private var selectedTab: ActivityTab = .all
    var body: some View {
        VStack{
            header
            
            tabSelector
            
            VStack( spacing: -35){
                Image("emptyOrder")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 116, alignment: .center)
                   
                VStack(spacing: 8){
                    AppText(title: "No Orders", fontSize: 20, textColor: .black, custom: "Roboto-Bold")
                    AppText(title: "You haven’t placed any orders yet", fontSize: 14, textColor: .grey, custom: "Roboto-Regular")
                }
            }
            
            Spacer()
            
        }
        .padding(.horizontal, 20)
        .background(Color("white"))
        .frame(maxHeight: .infinity, alignment: .center)
//        .safeAreaInset(edge: .bottom){}
        
        
    }
    
    private var header: some View{
        HStack{
            HStack{
                AppText(title: "Orders", fontSize: 20, textColor: .black, custom: "Roboto-Bold")
                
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
        }
    }
    
    private var tabSelector: some View{
        HStack(spacing: 18) {
            ExploreTabButton(
                title: "All",
                isSelected: selectedTab == .all
            ) {
                selectedTab = .all
            }
            
            ExploreTabButton(
                title: "Ongoing",
                isSelected: selectedTab == .ongoing
            ) {
                selectedTab = .ongoing
            }
            
            
            ExploreTabButton(
                title: "Completed",
                isSelected: selectedTab == .completed
            ) {
                selectedTab = .completed
            }
            
            Spacer()
        }
    }
}

#Preview {
    OrdersScreen()
}
