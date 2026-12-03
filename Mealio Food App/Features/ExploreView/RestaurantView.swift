//
//  RestaurantView.swift
//  Mealio Food App
//
//  Created by Toluwalase on 03/12/2026.
//

import SwiftUI

struct Restaurants: Identifiable{
    let id = UUID()
    let name: String
    let imageName: String
    
}

let restaurant = [
    Restaurants(name: "Mr Bolat Pizza", imageName: "mr-bolats-logo",),
    Restaurants(name: "Mamy's Dishes", imageName: "mamys-dishes-logo", ),
    Restaurants(name: "Coco Cuisine", imageName: "coco-cuisine-logo",),
    Restaurants(name: "Abacha Cuisine", imageName: "abacha-cuisine-logo",),
    Restaurants(name: "Esther's Kitchen", imageName: "esters-kitchen-logo",)
]

struct RestaurantView: View {
    @State private var selectedCategory = "For You"
    var body: some View {
        VStack{
            ScrollView(.horizontal, showsIndicators: false){
                HStack(spacing: 23){
                    SelectedDropDown(selectedCategory: "For You")
                    SelectedDropDown(selectedCategory: "All Location")
                    SelectedDropDown(selectedCategory: "All Dishes")
                    SelectedDropDown(selectedCategory: "All Ratings")
                }
            }
            .padding(.bottom, 30)
            
            ScrollView(showsIndicators: false) {
                LazyVStack(spacing: 24) {
                    ForEach(restaurant) { product in
                        RestaurantCard(items: product)
                    }
                }
            }
        }
    }
}

struct RestaurantDropDown: View {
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

struct RestaurantCard: View {
    var items: Restaurants
    var body: some View {
        HStack(spacing: 12){
//            image
            Image(items.imageName)
                .resizable()
                .frame(width: 166, height: 129)
                .scaledToFit()
            
            HStack{
                VStack(alignment: .leading){
                    VStack(alignment: .leading){
                        HStack(spacing: 4){
                            AppText(title: items.name,fontSize: 18, custom: "Roboto-SemiBold")
                            Image("ic_round-verified")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 18, height: 18)
                        }
                        HStack(spacing: 6){
                            Image("famicons_location-outline")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 14, height: 14)
                            
                            AppText(title: "Ikeja, Lagos; 2km away", fontSize: 11, textColor: .grey, custom: "Roboto-Regular")
                        }
                        
                        HStack{
                            Image("Star")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 12, height: 12)
                            AppText(title: "5.0", fontSize: 10, textColor: .grey, custom: "Roboto-Regular")
                        }
                    }
                    .padding(.bottom, 25)
                    
                    HStack(spacing: 8){
                        Button {
                            // Add cart action here
                        } label: {
                            AppText(title:"Order Now",fontSize: 12, textColor: .white, custom: "Roboto-Bold")
                                .frame(width: 105, height: 35)
                                .background(Color("primary"))
                                .clipShape(Capsule())
                        }
                        
                        
                        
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
}

#Preview {
    RestaurantView()
}
