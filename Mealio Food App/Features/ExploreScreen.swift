//
//  ExploreScreen.swift
//  Mealio Food App
//
//  Created by Toluwalase on 24/11/2026.
//

import SwiftUI

struct Product: Identifiable{
    let id = UUID()
      let name: String
      let imageName: String
      let price: String
}

let products = [
    Product(
        name: "Fish and Chips",
        imageName: "fish-chips",
        price: "$100.00",
    ),
    Product(
        name: "Grilled Fish and potatoes",
        imageName: "grilled_fish",
        price: "$450.00",
    ),
    Product(
        name: "Fish and Plantain",
        imageName: "fish_plantain",
        price: "$250.00",
    ),
    Product(
        name: "Fish and Chips",
        imageName: "fish-chips",
        price: "$100.00",
    ),
    Product(
        name: "Fish and Chips",
        imageName: "fish-chips",
        price: "$100.00",
    ),
    Product(
        name: "Fish and Plantain",
        imageName: "fish_plantain",
        price: "$250.00",
    ),
    Product(
        name: "Fish and Chips",
        imageName: "fish-chips",
        price: "$100.00",
    ),
]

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
            
            ScrollView(.horizontal, showsIndicators: false){
                HStack(spacing: 23){
                    SelectedDropDown(selectedCategory: "For You")
                    SelectedDropDown(selectedCategory: "All cuisine")
                    SelectedDropDown(selectedCategory: "All Prices")
                    SelectedDropDown(selectedCategory: "All Ratings")
                }
            }
            .padding(.bottom, 30)
            
            
            ScrollView(showsIndicators: false) {
                LazyVStack(spacing: 24) {
                    ForEach(products) { product in
                        ExploreProdCard(product: product)
                    }
                }
            }
        }
        .padding(.horizontal, 20)
    }
}

struct SelectedDropDown: View {
    let selectedCategory: String
    var body: some View {
        Menu{
            Button("For You"){
                selectedCategory
            }
        }label: {
            HStack(spacing: 12) {
                AppText(title:selectedCategory, fontSize: 12, textColor: .black, custom: "Roboto-Bold" )
                    
                
                Image(systemName: "chevron.down")
                    .resizable()
                    .scaledToFit()
                    .foregroundStyle(.black)
                    .frame(width: 14, height: 14)
                    
            }
            .padding(.horizontal, 16)
            .frame(height: 48)
            .overlay(
                Capsule()
                    .stroke(Color.black, lineWidth: 1.5)
            )
        }
    }
}

struct ExploreProdCard: View {
    
    let product: Product
    var body: some View {
        HStack(alignment: .top, spacing: 14){
            Image(product.imageName)
                .resizable()
                .frame(width: 166, height: 129)
                .scaledToFit()
                
            
            VStack(alignment: .leading){
                
                HStack{
                    VStack(alignment: .leading, spacing: 10){
                        AppText(title: product.name, fontSize: 18, textColor: .black,
                                textAlignment: .leading, custom: "Roboto-Medium", )
                        .frame(maxWidth: .infinity, alignment: .leading)
                            
                        
                        HStack(spacing: 5){
                            //                            icon
                            Image("weui_time-outlined")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 16, height: 16)
                            
                            AppText(title: "20-30 mins", fontSize: 16, textColor: .grey, custom: "Roboto-Regular")
                        }
                        
                        AppText(title: product.price, fontSize: 15, textColor: .black, custom: "Roboto-Medium")
                    }
                    
                    Spacer()
                    
                    HStack{
                        Image("Star")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 12, height: 12)
                        AppText(title: "5.0", fontSize: 10, textColor: .grey, custom: "Roboto-Regular")
                    }
                }
                
                HStack{
                    Button {
                        // Add cart action here
                    } label: {
                        AppText(title:"Add to Cart",fontSize: 16, textColor: .white, custom: "Roboto-Bold")
                            .frame(width: 105, height: 35)
                            .background(Color("primary"))
                            .clipShape(Capsule())
                    }
                    
                    Spacer()
                    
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

//#Preview {
//    ExploreProdCard()
//}

#Preview {
    ExploreScreen()
}
