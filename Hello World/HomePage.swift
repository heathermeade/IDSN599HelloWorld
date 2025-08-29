//
//  HomePage.swift
//  Hello World
//
//  Created by Heather Meade on 8/28/25.
//

import SwiftUI

struct HomePage: View {
    @State private var hueOffset: Double = 0.0
    @State private var nameText: String = ""
    @State private var sliderValue: Double = 50.0
    @State private var degree: String = ""
    @State private var selectedColor: Color = .blue
    @State private var showingSheet = false
    var body: some View {
        VStack{
            Text("Welcome!")
                .font(.largeTitle)
                .fontWeight(.semibold)
                .padding()
                .foregroundStyle(LinearGradient(gradient: Gradient(colors: [.red, .blue, .purple]),
                                                startPoint: .topLeading,
                                                endPoint: .bottomTrailing))
            Text("Please introduce yourself")
                .font(.headline)
                .fontWeight(.medium)
                .foregroundColor(.gray)
            TextField("Name", text: $nameText)
                .padding()
                .textFieldStyle(RoundedBorderTextFieldStyle())
            Text("Age: \(sliderValue, specifier: "%.0f")")
                .foregroundColor(.gray)
            Slider(value: $sliderValue, in:0...100, step:1.0)
                .padding()
            Menu("Degree"){
                Button("Integrated Design, Business and Technology"){ degree = "Integrated Design, Business and Technology" }
                Button("Business of Innovation"){ degree = "Business of Innovation" }
                Button("Arts, Technology, and the Business of Innovation"){ degree = "Arts, Technology, and the Business of Innovation" }
                Button("Professor"){ degree = "Professor"}
            }
            .padding()
            .foregroundColor(.white)
            .background(.blue)
            .cornerRadius(8)
            Text("\(degree)")

                .foregroundColor(.gray)
            HStack{
                Text("Favorite Color")
                    .padding()
                    .foregroundColor(.gray)
                ColorPicker("", selection: $selectedColor, supportsOpacity: true)
                    .foregroundColor(.gray)
            }
            .padding()
            Button("Submit"){
                showingSheet = true
            }
            .sheet(isPresented: $showingSheet) {
                SheetView(nameToDisplay: $nameText, ageToDisplay: $sliderValue, degreeToDisplay: $degree, colorToDisplay: $selectedColor)
            }
        }
        .padding(.horizontal, 30)
    }
    
}

struct SheetView: View {
    @State private var hueOffset: Double = 0.0
    @Binding var nameToDisplay: String
    @Binding var ageToDisplay: Double
    @Binding var degreeToDisplay: String
    @Binding var colorToDisplay: Color
    @Environment(\.dismiss) var dismiss
    var body: some View {
        ZStack {
            Color(colorToDisplay)
                .ignoresSafeArea()
            VStack {
                Text("\(nameToDisplay)")
                    .font(.largeTitle)
                    .fontWeight(.medium)
                    .foregroundStyle(.white)
                    .padding()
                Text("\(ageToDisplay, specifier: "%.0f") years old.")
                    .font(.headline)
                    .fontWeight(.medium)
                    .foregroundStyle(.white)
                    .padding()
                Text("\(degreeToDisplay)")
                    .font(.headline)
                    .fontWeight(.medium)
                    .foregroundStyle(.white)
                    .padding()
                Button("Dismiss") {
                    dismiss()
                }
                .foregroundStyle(.white)
                .padding()
            }
        }
    }
}

#Preview {
    HomePage()
}
