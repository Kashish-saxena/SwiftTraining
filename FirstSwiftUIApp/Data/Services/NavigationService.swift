//
//  NavigationService.swift
//  FirstSwiftUIApp
//
//  Created by Kashish Saxena on 07/05/26.
//
import SwiftUI
import Combine

class NavigationService: ObservableObject{
    @Published var path = NavigationPath()
    
    func push(_ route: AppRoutes){
        path.append(route)
    }
    
    func pop() {
        return path.removeLast()
    }
}
