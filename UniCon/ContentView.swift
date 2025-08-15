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
    @State private var selectedInputUnit = "mm"
    @State private var selectedOutputUnit = "mi"
    
    var output: Double {
        switch selectedConversionType {
        case "Temperature":
            return convertTemperature(userInput, from: selectedInputUnit, to: selectedOutputUnit)
        case "Length":
            return convertLength(userInput, from: selectedInputUnit, to: selectedOutputUnit)
        case "Time":
            return convertTime(userInput, from: selectedInputUnit, to: selectedOutputUnit)
        case "Volume":
            return convertVolume(userInput, from: selectedInputUnit, to: selectedOutputUnit)
        default:
            return 0
        }
    }
    
    func convertLength(_ inputValue: Double, from inputUnit: String, to outputUnit: String) -> Double {
        var inputInMeter = 0.0
        
        // Convert input to meters
        switch inputUnit {
        case "m":
            inputInMeter = inputValue
        case "km":
            inputInMeter = inputValue * 1000
        case "ft":
            inputInMeter = inputValue * 0.3048
        case "yd":
            inputInMeter = inputValue * 0.9144
        case "mi":
            inputInMeter = inputValue * 1609.344
        case "cm":
            inputInMeter = inputValue / 100
        case "mm":
            inputInMeter = inputValue / 1000
        case "in":
            inputInMeter = inputValue * 0.0254
        default:
            inputInMeter = 0
        }
        
        // Convert from meters to output unit
        switch outputUnit {
        case "m":
            return inputInMeter
        case "km":
            return inputInMeter / 1000
        case "ft":
            return inputInMeter / 0.3048
        case "yd":
            return inputInMeter / 0.9144
        case "mi":
            return inputInMeter / 1609.344
        case "cm":
            return inputInMeter * 100
        case "mm":
            return inputInMeter * 1000
        case "in":
            return inputInMeter / 0.0254
        default:
            return 0
        }
    }
    
    func convertTemperature(_ inputValue: Double, from inputUnit: String, to outputUnit: String) -> Double {
        var celsius = 0.0
        
        // Convert input to Celsius
        switch inputUnit {
        case "°C":
            celsius = inputValue
        case "°F":
            celsius = (inputValue - 32) * 5/9
        case "K":
            celsius = inputValue - 273.15
        default:
            celsius = 0
        }
        
        // Convert from Celsius to output unit
        switch outputUnit {
        case "°C":
            return celsius
        case "°F":
            return celsius * 9/5 + 32
        case "K":
            return celsius + 273.15
        default:
            return 0
        }
    }
    
    func convertTime(_ inputValue: Double, from inputUnit: String, to outputUnit: String) -> Double {
        var seconds = 0.0
        
        // Convert input to seconds
        switch inputUnit {
        case "sec":
            seconds = inputValue
        case "min":
            seconds = inputValue * 60
        case "hr":
            seconds = inputValue * 3600
        case "day":
            seconds = inputValue * 86400
        case "wk":
            seconds = inputValue * 604800
        case "mo":
            seconds = inputValue * 2629746 // Average month
        case "yr":
            seconds = inputValue * 31556952 // Average year
        default:
            seconds = 0
        }
        
        // Convert from seconds to output unit
        switch outputUnit {
        case "sec":
            return seconds
        case "min":
            return seconds / 60
        case "hr":
            return seconds / 3600
        case "day":
            return seconds / 86400
        case "wk":
            return seconds / 604800
        case "mo":
            return seconds / 2629746
        case "yr":
            return seconds / 31556952
        default:
            return 0
        }
    }
    
    func convertVolume(_ inputValue: Double, from inputUnit: String, to outputUnit: String) -> Double {
        var liters = 0.0
        
        // Convert input to liters
        switch inputUnit {
        case "L":
            liters = inputValue
        case "mL":
            liters = inputValue / 1000
        case "gal":
            liters = inputValue * 3.78541 // US gallon
        case "qt":
            liters = inputValue * 0.946353 // US quart
        case "pt":
            liters = inputValue * 0.473176 // US pint
        case "cup":
            liters = inputValue * 0.236588 // US cup
        case "fl oz":
            liters = inputValue * 0.0295735 // US fluid ounce
        case "tbsp":
            liters = inputValue * 0.0147868 // US tablespoon
        default:
            liters = 0
        }
        
        // Convert from liters to output unit
        switch outputUnit {
        case "L":
            return liters
        case "mL":
            return liters * 1000
        case "gal":
            return liters / 3.78541
        case "qt":
            return liters / 0.946353
        case "pt":
            return liters / 0.473176
        case "cup":
            return liters / 0.236588
        case "fl oz":
            return liters / 0.0295735
        case "tbsp":
            return liters / 0.0147868
        default:
            return 0
        }
    }
    
    @FocusState private var userInputIsFocused: Bool
    
    var selectedUnits: [String] {
        switch selectedConversionType {
        case "Temperature":
            return ["°C", "°F", "K"]
        case "Length":
            return ["mm", "cm", "m", "km", "in", "ft", "yd", "mi"]
        case "Time":
            return ["sec", "min", "hr", "day", "wk", "mo", "yr"]
        case "Volume":
            return ["mL", "L", "fl oz", "cup", "pt", "qt", "gal", "tbsp"]
        default:
            return [""]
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
                
                Section("Convert From") {
                    TextField("Input Value", value: $userInput, format: .number)
                        .keyboardType(.decimalPad)
                        .focused($userInputIsFocused)
                    
                    Picker("Choose Input Unit", selection: $selectedInputUnit) {
                        ForEach(selectedUnits, id: \.self) { unit in
                            Text(unit).tag(unit)
                        }
                    }
                    .pickerStyle(.segmented)
                }
                
                Section("Convert To") {
                    Picker("Choose Output Unit", selection: $selectedOutputUnit) {
                        ForEach(selectedUnits, id: \.self) { unit in
                            Text(unit).tag(unit)
                        }
                    }
                    .pickerStyle(.segmented)
                    
                    Text("\(output) \(selectedOutputUnit)")
                        .fontWeight(.semibold)
                        .foregroundColor(.blue)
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
            .onChange(of: selectedConversionType) {
                selectedInputUnit = selectedUnits.first ?? ""
                selectedOutputUnit = selectedUnits.last ?? ""
                userInput = 0.0
            }
        }
    }
}

#Preview {
    ContentView()
}
