//
//  ContentView.swift
//  ToDoApp
//
//  Created by m1 pro on 04.12.25.
//

import SwiftUI

struct ListView: View {
    @EnvironmentObject var listViewModel: ListViewModel
    var body: some View {
        NavigationView {
            ZStack {
                if listViewModel.list.isEmpty {
                    EmptyListView()
                } else {
                    List(content: {
                        ForEach(listViewModel.list,content: { item in
                            RowView(item: item)
                                .onTapGesture {
                                    withAnimation(.spring) {
                                        listViewModel.updateItem(item: item)
                                    }
                                }
                            
                        })
                        .onMove(perform: { newOffset,toOffset in
                            listViewModel.moveItem(from: newOffset, to: toOffset)
                        })
                        .onDelete(perform: { indexSet in
                            listViewModel.removeItem(indexSet: indexSet)
                        })
                    })
                    .scrollContentBackground(.hidden)
                    .background(LinearGradient(colors: [.background,.backgroundColor1], startPoint: .topLeading, endPoint: .bottomTrailing))
                }
            }
           .navigationTitle("Todo List 📝")
                .navigationBarItems(leading: EditButton())
                .navigationBarItems(trailing: NavigationLink("Add", destination: { AddView()}))
        }
    }
}

#Preview {
    ListView()
        .environmentObject(ListViewModel())
}
