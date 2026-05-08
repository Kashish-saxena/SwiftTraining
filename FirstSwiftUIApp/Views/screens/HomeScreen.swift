//
//  HomeScreen.swift
//  FirstSwiftUIApp
//
//  Created by Kashish Saxena on 07/05/26.
//
import SwiftUI
struct ContentView: View {
    @EnvironmentObject var nav: NavigationService

    var body: some View {
        
            NavigationStack(path: $nav.path) {
                VStack{
                    ListView()
                }.navigationDestination(for: AppRoutes.self) { route in
                        switch route {
                        case .detail(let task):
                            DetailView(task: task)
                        case .listView:
                            ListView()
                        }
                    }
        }
    }
}
