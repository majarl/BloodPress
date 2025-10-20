import SwiftUI
import SwiftData

struct ContentView: View {
    @State private var isActive = false
    
    @Query private var mPoints: [MPoint]
    @Environment(\.modelContext) private var context
    
    @State private var systolic = ""
    @State private var diastolic = ""
    @State private var pulse = ""
    
        
    var body: some View {
        NavigationStack {
            
            List(mPoints) { mPoint in
                HStack {
                    Text(mPoint.systolic, format: .number)
                }
            }
            
//            VStack {
//                TextField("Systolic", text: $systolic)
//                    .textFieldStyle(.roundedBorder)
//                    .padding()
//                TextField("Diastolic", text: $diastolic)
//                    .textFieldStyle(.roundedBorder)
//                    .padding()
//                TextField("Pulse", text: $pulse)
//                    .textFieldStyle(.roundedBorder)
//                    .padding()
//
//                Button("New maesurement") {
//                    addNewMeasurement()
//                }
//                .padding()
//                .background(Color.blue)
//                .foregroundColor(.white)
//                .cornerRadius(10)
//            }
            
            NavigationLink(destination: InputBloodPressure()) {
                VStack {
                    Image(systemName: "heart.fill")
                        .foregroundStyle(.red)
                        .font(.system(size: 50))
                        .padding(5)
                    Text("Input blood pressure").fontWeight(.medium)
                }
            }
        }
    }
    
    private func addNewMeasurement() {
        guard let sys = Int(systolic),
              let dia = Int(diastolic),
              let pul = Int(pulse) else { return }
        let mp = MPoint(systolic: sys,
                        diastolic: dia,
                        pulse: pul,
                        date: Date(),
                        note: "")
        
        context.insert(mp)
        do {
            try context.save()
        } catch {
            print("Fialed to save")
        }
        
        systolic = ""
        diastolic = ""
        pulse = ""
    }
}




#Preview {
    ContentView()
}
