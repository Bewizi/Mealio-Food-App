//
//  EmptyOrdersView.swift
//  Mealio Food App
//
//  Created by Toluwalase on 03/12/2026.
//

import SwiftUI

struct EmptyOrdersView: View {
    var body: some View {
        VStack( spacing: -35){
            Image("emptyOrder")
                .resizable()
                .scaledToFit()
                .frame(width: 116, alignment: .center)
               
            VStack(spacing: 8){
                AppText(
                    title: "No Orders",
                    fontSize: 20,
                    textColor: .black,
                    custom: "Roboto-Bold")
                
                AppText(
                    title: "You haven’t placed any orders yet",
                    fontSize: 14,
                    textColor: .grey,
                    custom: "Roboto-Regular"
                )
            }
        }
    }
}

#Preview {
    EmptyOrdersView()
}
