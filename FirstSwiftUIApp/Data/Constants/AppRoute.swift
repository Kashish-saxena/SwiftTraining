//
//  AppRoute.swift
//  FirstSwiftUIApp
//
//  Created by Kashish Saxena on 07/05/26.
//

//Needed to add hashable for navigation
enum AppRoutes: Hashable {
    case listView
    case detail(ListData)
}
