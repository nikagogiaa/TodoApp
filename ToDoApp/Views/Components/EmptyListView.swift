//
//  EmptyListView.swift
//  ToDoApp
//
//  Created by m1 pro on 05.12.25.
//

import SwiftUI

struct EmptyListView: View {
    @State var animate: Bool = false
    var body: some View {
        
        ZStack {
            Rectangle()
                .fill(
                    LinearGradient(colors: [.background,.backgroundColor1], startPoint: .topLeading, endPoint: .bottomTrailing)
                ).ignoresSafeArea(.all)
            VStack {
                Text("There are no items!")
                    .font(.system(.title, weight: .bold))
                Spacer()
                    .frame(height: 10)
                Text("თუ ხარ პროდუქტიული ადამიანი,დააჭირე ღილაკს და დაამატე Todo Item რომ გაიმარტივო საქმე!")
                    .font(.system(.headline))
                    .padding(.horizontal,20)
                    .multilineTextAlignment(.center)
                NavigationLink(destination: AddView(), label: {
                    Text("Add Something 🚀")
                        .foregroundStyle(.white)
                        .font(.system(.title2,weight: .semibold))
                        .background(
                            Rectangle()
                                .fill(animate ? Color.purple : Color.blue)
                                .frame(width: animate ? 230 : 250,height: animate ? 50 : 60)
                                .cornerRadius(10)
                        )
                        .shadow(color: animate ? .purple : .blue, radius: animate ? 10 : 15)
                })
                .padding(.top, 25)
                .offset(y: animate ? -7 : 0)
                
            }
            .onAppear(perform:  makeAnimation)
        }
        
    }
    func makeAnimation() {
        guard !animate else { return }
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5, execute: {
            withAnimation(
                .easeInOut(duration: 2.0)
                .repeatForever(),
                {
                animate.toggle()
                
            })
        })
    }
}

#Preview {
    NavigationView {
        EmptyListView()
    }
}
