//
//  File.swift
//  ToDoApp
//
//  Created by m1 pro on 04.12.25.
//

import Foundation


struct ListModel: Identifiable, Codable {
    let id: String
    var title: String
    var isComplited: Bool
    
    init(id: String = UUID().uuidString, title: String, isComplited: Bool) {
        self.title = title
        self.isComplited = isComplited
        self.id = id
    }
    
    func updateCompletion() -> ListModel {
        return ListModel(id: id, title: title, isComplited: !isComplited)
    }
}
