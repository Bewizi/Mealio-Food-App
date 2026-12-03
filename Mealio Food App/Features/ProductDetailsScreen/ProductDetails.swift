//
//  ProductDetails.swift
//  Mealio Food App
//
//  Created by Toluwalase on 26/11/2026.
//

import SwiftUI

struct ProductDetails: View {
    @State private var increase = 0
    @Environment(\.dismiss) var dismiss
    
    
    var body: some View {
        VStack(alignment: .leading){
            HStack{
                Image(systemName: "chevron.backward")
                    .resizable()
                    .scaledToFit()
                    .padding()
                    .frame(width: 48, height: 48)
                    .overlay(
                        Circle()
                            .fill(Color("grey")).opacity(0.1)
                    )
                    .onTapGesture {
                        dismiss()
                    }
                
                Spacer()
                
                AppText(title: "Details")
                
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
            .padding(.bottom, 26)
            
            ScrollView(.vertical, showsIndicators: false){
                Image("fish-chips")
                    .resizable()
                    .scaledToFit()
                    .padding(.bottom, 22)
                
                HStack(spacing: 10){
                    //                vendor logo
                    Image("mr-bolats-logo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 42, height: 60.96)
                        .clipShape(
                            Circle()
                        )
                    //                name and location
                    VStack(alignment: .leading){
                        HStack(spacing: 4){
                            AppText(title: "Mr Bolat Kitchen",fontSize: 16, custom: "Roboto-SemiBold")
                            Image("ic_round-verified")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 16, height: 16)
                        }
                        HStack(spacing: 6){
                            Image("famicons_location-outline")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 16, height: 16)
                            
                            AppText(title: "Ikeja, Lagos; 2km away", fontSize: 13, textColor: .grey, custom: "Roboto-Regular")
                        }
                    }
                }
                .padding(.bottom, 22)
                .frame(maxWidth: .infinity, alignment: .leading)
                
                HStack{
                    AppText(title: "Fish and Chips", fontSize: 26, custom: "Roboto-SemiBold")
                    
                    Spacer()
                    
                    HStack{
                        Image("Star")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 21, height: 21)
                        AppText(title: "5.0", fontSize: 16, textColor: .grey, custom: "Roboto-Regular")
                    }
                }
                
                HStack{
                    HStack(spacing: 5){
                        //                            icon
                        Image("weui_time-outlined")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 16, height: 16)
                        
                        AppText(title: "20-30 mins", fontSize: 16, textColor: .grey, custom: "Roboto-Regular")
                    }
                    Spacer()
                    
                    HStack(spacing: 16){
                        Image(systemName: "minus.square")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 24,height: 24)
                        AppText(title: "1", fontSize: 24, custom: "Roboto-SemiBold")
                        Image(systemName: "plus.app")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 24,height: 24)
                    }
                }
                .padding(.bottom, 16)
                
                //            description
                VStack(alignment: .leading, spacing: 10){
                    HStack(spacing: 7){
                        Image(systemName: "exclamationmark.circle")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 20,height: 20)
                        AppText(
                            title: "Description",
                            fontSize: 18,
                            textColor: .black,
                            textAlignment: .leading,
                            custom:"Roboto-SemiBold"
                        )
                    }
                    AppText(title: "Fresh white fish, hand-battered and fried till golden. Served with crunchy fries, tartar sauce, and a zesty lemon wedge. Perfect comfort food — made fresh, delivered hot.", fontSize: 15,textColor: .grey, textAlignment: .leading, custom:"Roboto-Regular")
                        .lineHeight(.leading(increase: 8))
                    
                }
                .padding(.bottom, 20)
                
                
                
                //            Add ons
                VStack(alignment: .leading, spacing: 10){
                    
                    AppText(
                        title: "Add ons",
                        fontSize: 18,
                        textColor: .black,
                        textAlignment: .leading,
                        custom:"Roboto-SemiBold"
                    )
                    
                    AddOns()
                    
                    
                }
            }
            .padding(.bottom, 40)
            
            HStack {
                VStack(alignment: .leading, spacing: 6) {
                    AppText(title:"Total", fontSize: 15, textColor: .grey, custom: "Roboto-Regular")

                    AppText(title:"$250",fontSize: 24, textColor: .black, custom: "Roboto-Medium")
                    
                }

                Spacer()

                Button {
                    // Add cart action here
                } label: {
                    AppText(title:"Add to Cart",fontSize: 16, textColor: .white, custom: "Roboto-Bold")
                        .frame(width: 220, height: 64)
                        .background(Color("primary"))
                        .clipShape(Capsule())
                }
            }
        }
        .padding(.horizontal, 20)
        .background(Color("white"))
    }
}

#Preview {
    ProductDetails()
}
