import SwiftUI
import SwiftData

struct InputBloodPressure: View {
    @Environment(\.dismiss) private var dismiss
    
    @Environment(\.modelContext) private var context
    
    private let newMeasurement: Bool
    
    @State private var systolic: String = ""
    @State private var diastolic: String = ""
    @State private var pulse: String = ""
    @State private var measurementTime: Date = Date()
    @State private var note: String = ""
    
    init() {
        self.newMeasurement = true
    }
    
    init(mPoint: MPoint) {
        self.newMeasurement = false
        _systolic = State(initialValue: String(mPoint.systolic))
        _diastolic = State(initialValue: String(mPoint.diastolic))
        _pulse = State(initialValue: String(mPoint.pulse))
        _measurementTime = State(initialValue: mPoint.date)
        _note = State(initialValue: mPoint.note)
    }
    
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
            if newMeasurement {
                Button("Save") {
                    let mp = self.createMeasurementPoint()
                    if mp.success {
                        context.insert(mp.value!)
                        do {
                            try self.context.save()
                        } catch {
                            print("Failed to save")
                        }
                    } else {
                        NSLog("Error init MeasurementPoint: %s", mp.msg)
                    }
                    dismiss()
                }
            }
        }
        
        ToolbarItem(placement: .principal) {
            if newMeasurement {
                Text("Input blood pressure").font(.headline)
            } else {
                Text("Details").font(.headline)
            }
        }
    }
    
    private func fetchMPoints() {
        let req = FetchDescriptor<MPoint>()
        do {
            let result = try context.fetch(req)
            print("Fetched:", result)
        } catch {
            print("Could not fetch!")
        }
    }

    
    private func createMeasurementPoint() -> ResultOf<MPoint> {
        guard let sys = Int(systolic),
              let dia = Int(diastolic),
              let pul = Int(pulse)
        else { return .failure(msg: "Could not parse some of the input.") }
        
        return .success(MPoint(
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
