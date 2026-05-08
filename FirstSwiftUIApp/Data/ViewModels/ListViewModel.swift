//
//  ListViewModel.swift
//  FirstSwiftUIApp
//
//  Created by Kashish Saxena on 06/05/26.
//
import SwiftUI
import Combine

class ListViewModel: ObservableObject {
    @Published var list: [ListData] = demoList
    
    func addItem(_ item: String) {
        list.append(ListData(title: item, description: ""));
    }
    
    func markItem(task: ListData){
        if let index = list.firstIndex(where: { data in
            task.title == data.title
        }){
            list[index].isCompleted.toggle()
        }
    }
}
