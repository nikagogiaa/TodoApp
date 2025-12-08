//
//  AddView.swift
//  ToDoApp
//
//  Created by m1 pro on 04.12.25.
//

import SwiftUI

struct AddView: View {
    @EnvironmentObject var listViewModel: ListViewModel
    @Environment(\.dismiss) var dismiss
    @State var newTodo: String = ""
    @State var showAlert: Bool = false
    var body: some View {
        
        NavigationView {
           ScrollView {
               VStack(spacing: 20) {
                    TextField("Typing something here...", text: $newTodo)
                        .padding(.all)
                        .frame(height: 50)
                        .background(Color.white)
                        .cornerRadius(10)
                        .padding(.horizontal)
                    Button(action: {
                        addnewItem()
                    }, label: {
                        Text("Save")
                            .foregroundStyle(Color.white)
                            .font(.system(size: 25,weight: .bold))
                            .background(
                                Rectangle()
                                    .fill(Color.blue)
                                    .frame(width: 360,height: 50)
                                    .cornerRadius(10)
                            ).disabled(true)
                    }).alert(isPresented: $showAlert, content: {
                        Alert(title: Text("შეცდომა"),message: Text("თქვენი შეყვანილი ტექსტი უნდა შეიცავდეს მინიმუმ  სამ სიმბოლოს,ახლიდან სცადეთ!✅"),dismissButton: .cancel(Text("OK")))
                    })
                        
                }
           }.background(LinearGradient(colors: [.background,.backgroundColor1], startPoint: .topLeading, endPoint: .bottomTrailing))
           .navigationTitle("Add an Item  🖊️")
        }
    }
    private func addnewItem() {
        if isValid() {
            listViewModel.newTodoItem(title: newTodo)
            dismiss.callAsFunction()
        }
    }
    private func isValid() -> Bool {
        guard newTodo.count < 3 else { return true }
            showAlert.toggle()
            return false
    }
    
}

#Preview {
    AddView().environmentObject(ListViewModel())
}
