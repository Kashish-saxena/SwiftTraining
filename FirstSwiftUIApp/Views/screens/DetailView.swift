//
//  DetailView.swift
//  FirstSwiftUIApp
//
//  Created by Kashish Saxena on 07/05/26.
//
import SwiftUI

struct DetailView: View {
    let task: ListData
    var body: some View {
            VStack {
                Text(task.description)
        }
    }
}


#Preview {
    ListView()
}
