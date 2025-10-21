import SwiftUI
import SwiftData

struct ContentView: View {
    @State private var isActive = false
    
    @Query private var mPoints: [MPoint]
    @Environment(\.modelContext) private var context
    
    @State private var systolic = ""
    @State private var diastolic = ""
    @State private var pulse = ""
    
    @State private var displayingSettings = false
            
    var body: some View {
        NavigationStack {
                        
            List {
                ForEach(mPoints, id: \.self) { mPoint in
                    NavigationLink {
                        InputBloodPressure(mPoint: mPoint)
                    } label: {
                        rowView(mPoint)
                    }
                }
            }
            .navigationTitle("Measurements")
            .navigationBarTitleDisplayMode(.inline)
            .navigationDestination(for: MPoint.self) { mp in
                BloodPressureView(mp: mp)
            }
            .toolbar {
                ToolbarItem(placement: .automatic) {
                    Button {
                        displayingSettings.toggle()
                    } label: {
                        Image(systemName: "gearshape")
                    }
                }
            }.sheet(isPresented: $displayingSettings) {
                SettingsView()
            }

            HStack {
                NavigationLink(destination: InputBloodPressure()) {
                    VStack {
                        Image(systemName: "heart.fill")
                            .foregroundStyle(.red)
                            .font(.system(size: 30))
                            .padding(5)
                        Text("Input blood pressure").fontWeight(.medium)
                    }
                    
                    // Delete all ...
                }
            }
            
        }
    }
    
    fileprivate func rowView(_ mPoint: MPoint) -> some View {
        return BloodPressureView(mp: mPoint)
            .swipeActions(edge: .trailing) {
                Button(role: .destructive) {
                    context.delete(mPoint)
                } label: {
                    Label("Delete", systemImage: "trash")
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
