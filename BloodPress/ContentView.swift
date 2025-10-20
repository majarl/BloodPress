import SwiftUI
import SwiftData

struct ContentView: View {
    @StateObject private var store = gStore
    @State private var isActive = false
        
    var body: some View {
        NavigationStack {
            Table(gStore.measurementPoints) {
                TableColumn("Measurement") { mp in
                    VStack(alignment: .leading) {
                        Text("\(mp.date, formatter: .none)")
                            .fontWeight(.thin)
                        Text("\(mp.systolic)/\(mp.diastolic) mmHg")
                            .fontWeight(.medium)
                    }
                }
            }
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
    
}


#Preview {
    ContentView()
}
