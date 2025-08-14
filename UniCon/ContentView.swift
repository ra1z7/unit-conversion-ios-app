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
    
    @State private var userInput = 0.0
    @State private var selectedInputUnit = ""
    @State private var selectedOutputUnit = ""
    var output: Double {
        switch selectedConversionType {
        case "Temperature":
            convertTemperature(userInput, from: selectedInputUnit, to: selectedOutputUnit)
        case "Length":
            convertLength(userInput, from: selectedInputUnit, to: selectedOutputUnit)
        case "Time":
            convertTime(userInput, from: selectedInputUnit, to: selectedOutputUnit)
        case "Volume":
            convertVolume(userInput, from: selectedInputUnit, to: selectedOutputUnit)
        default:
            0
        }
    }
    
    func convertLength(_ inputValue: Double, from inputUnit: String, to outputUnit: String) -> Double {
        var inputInMeter = 0.0
        
        switch inputUnit {
        case "m":
            inputInMeter = inputValue
        case "km":
            inputInMeter = inputValue * 1000
        case "feet":
            inputInMeter = inputValue / 3.281
        case "yards":
            inputInMeter = inputValue / 1.094
        case "miles":
            inputInMeter = inputValue * 1609
        default:
            inputInMeter = 0
        }
        
        switch outputUnit {
        case "m":
            return inputInMeter
        case "km":
            return inputInMeter / 1000
        case "feet":
            return inputInMeter * 3.281
        case "yards":
            return inputInMeter * 1.094
        case "miles":
            return inputInMeter / 1609
        default:
            return 0
        }
    }
    
    func convertTemperature(_ inputValue: Double, from inputUnit: String, to outputUnit: String) -> Double {
        0
    }
    
    func convertTime(_ inputValue: Double, from inputUnit: String, to outputUnit: String) -> Double {
        0
    }
    
    func convertVolume(_ inputValue: Double, from inputUnit: String, to outputUnit: String) -> Double {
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
            ["mg", "g", "kg", "lbs"]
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
