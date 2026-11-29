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
                
            }
        }
    }
}

#Preview {
    ProductDetails()
}
