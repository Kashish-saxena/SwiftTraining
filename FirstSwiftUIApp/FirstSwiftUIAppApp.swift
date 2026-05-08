//
//  FirstSwiftUIAppApp.swift
//  FirstSwiftUIApp
//
//  Created by Kashish Saxena on 06/05/26.
//

import SwiftUI

@main
struct FirstSwiftUIAppApp: App {
    @StateObject var navigationService = NavigationService()
    var body: some Scene {
        WindowGroup {
            ContentView().environmentObject(navigationService)
        }
    }
}
