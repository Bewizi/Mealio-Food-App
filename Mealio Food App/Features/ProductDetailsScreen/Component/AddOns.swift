//
//  AddOns.swift
//  Mealio Food App
//
//  Created by Toluwalase on 30/11/2026.
//

import SwiftUI

struct Addon: Identifiable {
    let id = UUID()
    let image: String
    let name: String
    let price: String
}

struct AddOns: View {
    @State private var selectedAddons: Addon?
    
    let addons = [
        Addon(image: "fries", name: "Extra fries", price: "$20"),
        Addon(image: "smoothie", name: "Smoothie", price: "$28"),
        Addon(image: "soda", name: "Soda", price: "$19"),
        Addon(image: "coleslaw", name: "Coselaw", price: "$19"),
        Addon(image: "soda", name: "Soda", price: "$19"),
    ]
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 16) {
                ForEach(addons) { addon in
                    let isActive = selectedAddons?.id == addon.id
                    
                    Button{
                        selectedAddons = addon
                    }
                    
                    label:{
                        AddonCard(addon: addon, isActive: isActive)
                        
                    }
                    
                }
            }
        }
    }
}

struct AddonCard: View {
    let addon: Addon
    let isActive: Bool

    var body: some View {
        VStack {
            Image(addon.image)
                .resizable()
                .scaledToFit()
                .frame(width: 50, height: 50)

            //                    add ons name
            AppText(
                title: addon.name,
                fontSize: 12,
                textColor: .black,
                textAlignment: .leading,
                custom:"Roboto-Medium"
            )
            
            //                    add ons price
            AppText(
                title: addon.price,
                fontSize: 12,
                textColor: .grey,
                textAlignment: .leading,
                custom:"Roboto-Medium"
            )
        }
        .frame(width: 100, height: 100)
        .background(isActive ? Color("primary").opacity(0.1) : Color("alabasterGrey"))
        .overlay {
            RoundedRectangle(cornerRadius: 12)
                .stroke(
                    isActive ? Color("primary") : .clear,
                    lineWidth: 2
                )
        }
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}

#Preview {
    AddOns()
}
