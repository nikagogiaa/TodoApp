//
//  File.swift
//  ToDoApp
//
//  Created by m1 pro on 04.12.25.
//

import Foundation


struct ListModel: Identifiable {
    let id = UUID()
    var title: String
    var isComplited: Bool
}
