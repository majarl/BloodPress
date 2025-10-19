//
//  InputBloodPressure.swift
//  BloodPress
//
//  Created by Martin Agersted Jarl on 14/10/2025.
//

import SwiftUI

struct InputBloodPressure: View {
    @StateObject private var store = gStore
    
    @Environment(\.dismiss) private var dismiss
    
    @State private var systolic: String = ""
    @State private var diastolic: String = ""
    @State private var pulse: String = ""
    @State private var measurementTime: Date = Date()
    @State private var note: String = ""
    
    var body: some View {
        VStack {
            Form {
                Section(header: Text("Measurements")) {

                    HStack {
                        Text("Systolic")
                        Spacer()
                        TextField("mmHg", text: $systolic)
                            .keyboardType(.numberPad)
                            .multilineTextAlignment(.trailing)
                            .frame(width: 100)
                    }
                    
                    HStack {
                        Text("Diastolic")
                        Spacer()
                        TextField("mmHg", text: $diastolic)
                            .keyboardType(.numberPad)
                            .multilineTextAlignment(.trailing)
                            .frame(width: 100)
                    }

                    HStack {
                        Text("Pulse")
                        Spacer()
                        TextField("bpm", text: $pulse)
                            .keyboardType(.numberPad)
                            .multilineTextAlignment(.trailing)
                            .frame(width: 100)
                    }
                    
                }
                
                Section(header: Text("Time and note")) {
                    DatePicker("Time of measurement",
                               selection: $measurementTime,
                               displayedComponents: [.date, .hourAndMinute])
                    TextField("Note if any", text: $note)
                }
            }
        }
        .toolbar {
            toolbarItems()
        }
    }
    
    @ToolbarContentBuilder
    private func toolbarItems() -> some ToolbarContent {
        ToolbarItem(placement: .navigationBarTrailing) {
            Button("Save") {
                print("Will save...")
                let mp: ResultOf<MeasurementPoint> = createMeasurementPoint()
                if mp.success {
                    self.store.add(mp.value!)
                } else {
                    NSLog("Error init MeasurementPoint: %s", mp.msg)
                }
                
                dismiss()
            }
        }
        ToolbarItem(placement: .principal) {
            Text("Input blood pressure").font(.headline)
        }
    }
    
    private func createMeasurementPoint() -> ResultOf<MeasurementPoint> {
        guard let sys = Int(systolic),
              let dia = Int(diastolic),
              let pul = Int(pulse)
        else { return .failure(msg: "Could not parse some of the input.") }
        
        return .success(MeasurementPoint(
            systolic: sys,
            diastolic: dia,
            pulse: pul,
            date: self.measurementTime,
            note: self.note)
        )
    }
}

#Preview {
    NavigationStack {
        InputBloodPressure()
    }
}
