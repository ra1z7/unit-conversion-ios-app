//
//  ContentView.swift
//  UniCon
//
//  Created by Purnaman Rai (College) on 14/08/2025.
//

import SwiftUI

struct ContentView: View {
    let availableConversion = ["Temperature", "Length", "Time", "Volume"]
    @State private var selectedConversionType = "Length"
    
    @State private var userInput = 0
    @State private var selectedInputUnit = "m"
    @State private var selectedOutputUnit = "km"
    var output: Int {
        0
    }
    
    @FocusState private var userInputIsFocused: Bool
    
    var selectedUnits: [String] {
        switch selectedConversionType {
        case "Temperature":
            ["celsius", "fahrenheit", "kelvin"]
        case "Length":
            ["m", "km", "feet", "yards", "miles"]
        case "Time":
            ["second", "minute", "hour", "day"]
        case "Volume":
            ["mg", "g", "kg"]
        default:
            [""]
        }
    }
    
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Choose Conversion Type") {
                    Picker("Choose Conversion Type", selection: $selectedConversionType) {
                        ForEach(availableConversion, id: \.self) {
                            Text($0)
                        }
                    }
                    .pickerStyle(.wheel)
                }
                
                Section("Change From") {
                    TextField("Input Value", value: $userInput, format: .number)
                        .keyboardType(.decimalPad)
                        .focused($userInputIsFocused)
                    
                    Picker("Choose Input Conversion Unit", selection: $selectedInputUnit) {
                        ForEach(selectedUnits, id: \.self) {
                            Text($0)
                        }
                    }
                    .pickerStyle(.segmented)
                }
                
                Section("Change To") {
                    Picker("Choose Output Conversion Unit", selection: $selectedOutputUnit) {
                        ForEach(selectedUnits.reversed(), id: \.self) {
                            Text($0)
                        }
                    }
                    .pickerStyle(.segmented)
                    
                    Text(output, format: .number)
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
