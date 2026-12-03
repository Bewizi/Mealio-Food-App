//
//  OrderCard.swift
//  Mealio Food App
//
//  Created by Toluwalase on 03/12/2026.
//

import SwiftUI

struct Order {
//    let id: String
//    let orderedDate: Date
//    let restaurantName: String
//    let restaurantLogo: String
//    let itemName: String
//    let itemImage: String
//    let deliveryDate: Date
    let status: OrderStatus
}

enum OrderStatus {
    case shipped
    case delivered
    case failed
}

extension OrderStatus{
    var isOngoing: Bool{
        self == .shipped
    }
    
    var isCompleted: Bool{
        self == .delivered || self == .failed
    }
}

extension OrderStatus {
    var title: String {
        switch self {
        case .shipped: return "Shipped"
        case .delivered: return "Delivered"
        case .failed: return "Failed"
        }
    }
    
    var textColor: Color{
        switch self{
        case .shipped: return Color("trueCobalt")
        case .delivered: return Color("primary")
        case .failed: return Color("error")
        }
    }
    
    var bgColor: Color{
        switch self{
        case .shipped: return Color("trueCobalt")
        case .delivered: return Color("primary")
        case .failed: return Color("error")
        }
    }
    
    var iconColor: Color{
        switch self{
        case .shipped: return Color("trueCobalt")
        case .delivered: return Color("primary")
        case .failed: return Color("error")
        }
    }
}

struct OrderCard: View {
    let order: Order
    var body: some View {
        VStack(alignment: .leading){
            HStack{
                VStack(alignment: .leading, spacing: 8){
                    AppText(title: "#123332133", fontSize: 16, textColor: .black, custom: "Roboto-SemiBold")
                    AppText(title: "Ordered on 26 november, 2025", fontSize: 12, textColor: .grey, custom: "Roboto-Regular")
                }
                
                Spacer()
                
     //            order status
                 HStack(spacing: 8){
                     Image(systemName: "checkmark.app.fill")
                         .resizable()
                         .scaledToFit()
                         .frame(width: 20, height: 20)
                         .foregroundStyle(order.status.iconColor)
                     
                     AppText(title: order.status.title, fontSize: 14, textColor: order.status.textColor, custom: "Roboto-Regular")
                 }
                 .padding(.horizontal, 12)
                 .padding(.vertical, 8)
                 .background(
                     RoundedRectangle(cornerRadius: 8)
                        .fill(order.status.bgColor.opacity(0.20))
                         .stroke(.grey, lineWidth: 1)
                 )
            }
            .padding(.bottom, 12)
            
            HStack(spacing: 12){
                Image("mamys-dishes-logo")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 76, height: 59)
                
                VStack(alignment: .leading, spacing: 6){
                    HStack(spacing: 4){
                        AppText(title: "Mamy’s Dishes", fontSize: 17, custom: "Roboto-Medium")
                        Image("ic_round-verified")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 16, height: 16)
                    }
                    HStack(spacing: 12){
                        Image("fish-chips")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 35, height: 26)
                            .clipShape(
                                RoundedRectangle(cornerRadius: 4)
                            )
                        
                        VStack(alignment: .leading, spacing: 8){
                            AppText(title: "Fish and Chips + 3Items", fontSize: 12, textColor: .black, custom: "Roboto-Medium")
                            HStack(spacing: 5){
                                //                            icon
                                Image("weui_time-outlined")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 12, height: 12)
                                
                                AppText(title: "31-Dec-2025, 02:00 PM", fontSize: 12, textColor: .grey, custom: "Roboto-Regular")
                            }
                        }
                    }
                }
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: 4)
                    .fill(.grey.opacity(0.1))
                
            )
            .padding(.bottom, 20)
            
            Button {
                // Add cart action here
            } label: {
                AppText(title:"Order Details",fontSize: 16, textColor: .white, custom: "Roboto-Bold")
                    .padding(.vertical, 20)
                    .frame(maxWidth: .infinity)
                    .background(Color("primary"))
                    .clipShape(Capsule())
            }
            
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: 8)
                .fill(.platinum)
                .stroke(.grey, lineWidth: 1)
        )
        
    }
}

#Preview {
    OrderCard(
        order: Order( status: .failed)
    )
}
