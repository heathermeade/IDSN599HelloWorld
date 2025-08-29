//
//  ContentView.swift
//  Hello World
//
//  Created by Heather Meade on 8/28/25.
//

import SwiftUI

struct ContentView: View {
    @State private var goToNextPage = false
    @State private var hueOffset: Double = 0.0
    var body: some View {
        NavigationStack {
            NavigationLink(destination: HomePage()){
                ZStack{
                    LinearGradient(gradient: Gradient(colors: [.blue.opacity(0.4), .purple.opacity(0.4), .red.opacity(0.4)]),
                                   startPoint: .topLeading,
                                   endPoint: .bottomTrailing)
                    .hueRotation(Angle(degrees: hueOffset))
                    .ignoresSafeArea()
                    .onAppear {
                        withAnimation(.linear(duration: 10).repeatForever(autoreverses: false)) {
                            hueOffset = 360
                        }
                    }
                    VStack{
                        Text("Hello, world!")
                            .font(.largeTitle)
                            .fontWeight(.semibold)
                            .foregroundColor(Color.white)
                        Button(action: {
                            print("Tapped!")
                            goToNextPage = true
                        }) {
                            Text("Tap Screen To Continue")
                                .fontWeight(.regular)
                                .font(.headline)
                                .foregroundColor(.white)
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
