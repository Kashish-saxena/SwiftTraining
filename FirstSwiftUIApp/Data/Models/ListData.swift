//
//  ListData.swift
//  FirstSwiftUIApp
//
//  Created by Kashish Saxena on 06/05/26.
//
// Here we are using Struct as we don not need to change anything in here.
import SwiftUI

struct ListData: Hashable {
    var title: String
    var description: String
    var isCompleted: Bool = false
}

let demoList: [ListData] = [
    ListData(title: "Learn Swift UI", description: "Learn Swift UI"),
    ListData(title: "Learn a AI tool", description: "Learn a AI tool"),
    ListData(title: "Resolve Bug #1", description: "Resolve Bug #1"),
    ListData(title: "Mark timesheet", description: "Mark timesheet")
]
// Use the Identifiable protolcol if you have some unique value in model to identify
//struct ListData: Identifiable {
//    let id = UUID()
//    var title: String
//    var description: String
//}
