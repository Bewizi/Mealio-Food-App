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
    @State private var filterPill = "Date"
    @State private var selectedTab: ActivityTab = .all
    @State private var orders:[Order] = [
        Order(status: .delivered),
        Order(status: .shipped),
        Order(status: .failed),
        Order(status: .delivered),
        Order(status: .shipped),
        Order(status: .failed),
        Order(status: .delivered),
        Order(status: .shipped),
        Order(status: .failed),
    ]
    var body: some View {
        VStack{
            header
            
            tabSelector
                .padding(.bottom,15)
            
            ScrollView(.horizontal, showsIndicators: false){
                HStack(spacing: 23){
                    DropdownFilterPill(filterPill: "Date")
                    DropdownFilterPill(filterPill: "Status")
                }
            }
            .padding(.bottom, 30)
            
            if visibleOrders.isEmpty{
                EmptyOrdersView()
            }else{
                ScrollView{
                    LazyVStack(spacing: 16){
                        ForEach(visibleOrders.indices, id: \.self) { index in
                            OrderCard(order: visibleOrders[index])
                        }
                    }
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
    
    private var visibleOrders:[Order]{
        switch selectedTab {
        case .all:
            return orders
        case .ongoing:
            return orders.filter{$0.status.isOngoing}
        case .completed:
            return orders.filter{$0.status.isCompleted}
        }
    }
}

struct DropdownFilterPill: View {
    let filterPill: String
    var body: some View {
        Menu{
            Button("For You"){
                filterPill
            }
        }label: {
            HStack(spacing: 12) {
                AppText(title:filterPill, fontSize: 12, textColor: .black, custom: "Roboto-Bold" )
                
                
                Image(systemName: "chevron.down")
                    .resizable()
                    .scaledToFit()
                    .foregroundStyle(.black)
                    .frame(width: 14, height: 14)
                
            }
            .padding(.horizontal, 16)
            .frame(height: 38)
            .overlay(
                Capsule()
                    .stroke(Color.black, lineWidth: 1.5)
            )
        }
    }
}

#Preview {
    OrdersScreen()
}
