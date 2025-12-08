//
//  RowView.swift
//  ToDoApp
//
//  Created by m1 pro on 04.12.25.
//

import SwiftUI

struct RowView: View {
    let item: ListModel
   
    var body: some View {
        HStack {
            Image(systemName: item.isComplited ? "checkmark.circle" : "circle")
                .foregroundStyle(item.isComplited ? .green : .red)
            Text("\(item.title)")
        }
    }
}


