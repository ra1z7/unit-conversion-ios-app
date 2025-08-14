//
//  ContentView.swift
//  UniCon
//
//  Created by Purnaman Rai (College) on 14/08/2025.
//

import SwiftUI

struct ContentView: View {
    @State private var selectedConversion = "Temperature"
    @State private var userInput = 0
    
    @FocusState private var userInputIsFocused: Bool
    
    let availableConversion = ["Temperature", "Length", "Time", "Volume"]
    var body: some View {
        NavigationStack {
            Form {
                Section("Choose Conversion Type") {
                    Picker("Unit Conversion", selection: $selectedConversion) {
                        ForEach(availableConversion, id: \.self) {
                            Text($0)
                        }
                    }
                    .pickerStyle(.wheel)
                }
                
                TextField("Input Value", value: $userInput, format: .number)
                    .keyboardType(.decimalPad)
                    .focused($userInputIsFocused)
            }
            .navigationTitle("UniCon")
            .toolbar {
                if userInputIsFocused {
                    Button("Done") {
                        userInputIsFocused = false
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
