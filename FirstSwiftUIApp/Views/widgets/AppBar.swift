//
//  AppBar.swift
//  FirstSwiftUIApp
//
//  Created by Kashish Saxena on 07/05/26.
//
import SwiftUI

struct CustomAppBar: View {
    let title: String
    let backgroundColor: Color = .white
    
    var body: some View {
        HStack {
            Text(title).font(.headline).foregroundColor(.black)
            Spacer()
            // Add buttons or icons here
        }
        .padding()
        .frame(height: 60)
        .background(backgroundColor)
    }
}
