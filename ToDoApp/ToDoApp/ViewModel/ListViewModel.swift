//
//  Untitled.swift
//  ToDoApp
//
//  Created by m1 pro on 04.12.25.
//

import Foundation
import SwiftUI
import Combine

class ListViewModel: ObservableObject {
    @Published var list: [ListModel] = [] {
        didSet {
            saveData()
        }
    }
    let itemsKey: String = "items_key"
    
    init() {
        getData()
    }
    
    func getData() {

        guard let data = UserDefaults.standard.data(forKey: itemsKey),
              let savedItems = try? JSONDecoder().decode([ListModel].self, from: data) else { return }
        self.list = savedItems
    }
    func removeItem(indexSet: IndexSet) {
        list.remove(atOffsets: indexSet)
    }
    func moveItem(from: IndexSet, to: Int) {
        list.move(fromOffsets: from, toOffset: to)
    }
    
    func newTodoItem(title: String) {
       
            let newTodo = ListModel(title: title, isComplited: false)
            list.append(newTodo)
    }
    
    func updateItem(item: ListModel) {
        if let index = list.firstIndex(where: { $0.id == item.id }) {
            list[index] = ListModel(title: item.title, isComplited: !item.isComplited)
        }
    }
    func saveData() {
        if let data = try? JSONEncoder().encode(list) {
            UserDefaults.standard.set(data, forKey: itemsKey)
        }
    }
}
