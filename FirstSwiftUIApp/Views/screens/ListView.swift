//
//  ListView.swift
//  FirstSwiftUIApp
//
//  Created by Kashish Saxena on 06/05/26.
//
import SwiftUI

struct ListView: View {
    @EnvironmentObject var nav: NavigationService
    // "StateObject" is need for UI update, if its not there then the data will be updated but won't reflect on UI
    @StateObject var viewModel = ListViewModel()
    @State var newTask: String = ""
    
    var body: some View {
    
        VStack() {
            CustomAppBar(title: StringConstant.myTask)
            
            VStack(){
                Text(StringConstant.description)
                // "$viewModel.list" → gives bindings to each item "$task.isCompleted" → now a Binding<Bool>
                // if we remove this "$" then task.isCompleted won't work because Toggle(isOn:) specifically expects a Binding<Bool>
                // "id: \.title" have to define tittle as a unique identity because in the model haven't defined a unique value so it will consider same values hence will give error.
                ForEach($viewModel.list, id: \.title){
                    $task in
                    
                    Button{
                        nav.push(.detail(task))
                    }label:{
                        HStack {
                            Toggle(isOn: $task.isCompleted) {
                                Text(task.title)
                            }
                        }
                    }
                    
                }
            Spacer()
                HStack{
                    TextField(StringConstant.addTask,text: $newTask)
                    
                    Button(StringConstant.add){
                        viewModel.addItem(newTask)
                    }
                }
            }.padding(20)
        }
    }
}


#Preview {
    ListView()
}
