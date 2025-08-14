//
//  ContentView.swift
//  UniCon
//
//  Created by Purnaman Rai (College) on 14/08/2025.
//

import SwiftUI

struct ContentView: View {
    @State private var selectedConversion = "Length"
    @State private var userInput = 0
    @State private var selectedInputUnit = "m"
    @FocusState private var userInputIsFocused: Bool
    
    let availableConversion = ["Temperature", "Length", "Time", "Volume"]
    let lengthUnits = ["m", "km", "feet", "yards", "miles"]
    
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
                
                Section("Input") {
                    TextField("Input Value", value: $userInput, format: .number)
                        .keyboardType(.decimalPad)
                        .focused($userInputIsFocused)
                    
                    Picker("Choose Input Conversion Unit", selection: $selectedInputUnit) {
                        ForEach(lengthUnits, id: \.self) {
                            Text($0)
                        }
                    }
                    .pickerStyle(.segmented)
                }
                
                Section("Output") {
                    Picker("Choose Output Conversion Unit", selection: $selectedInputUnit) {
                        ForEach(lengthUnits, id: \.self) {
                            Text($0)
                        }
                    }
                    .pickerStyle(.segmented)
                    
                    Text(userInput, format: .number)
                }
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
