import SwiftUI
import SwiftData


struct SettingsView: View {
    
    @State private var showingShare = false
    @State private var sureToDelete = false
    
    let filename = "measurements.csv"
    @State private var toExport: [Any] = []
    
    @Environment(\.dismiss) private var dismiss
    
    @Environment(\.modelContext) private var context
    
    var body: some View {
        NavigationStack {
            Form { /* settings */
                formContent()
                exportDataContent()
            }
            .navigationTitle("Settings")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") { dismiss() }
                }
            }
        }.sheet(isPresented: $showingShare) {
            ShareView(items: toExport)
        }
    }
    
    private func formContent() -> some View {
        return VStack {
            Toggle("Sure to delete all measurements?", isOn: $sureToDelete)
                .padding()
            Button {
                print("Delete todo...")
                if sureToDelete {
                    deleteAll()
                }
            } label: {
                Text("Delete measurements")
            }
            .padding()
        }
    }
    
    private func exportDataContent() -> some View {
        return VStack {
            Button {
                let descriptor = FetchDescriptor<MPoint>()
                do {
                    let all = try context.fetch(descriptor)
                    let csv = ExportData.convertToCSV(mPoints: all)
                    print(csv)
                    
                    let tmpFile = FileManager.default.temporaryDirectory
                    let fileUrl = tmpFile.appendingPathComponent(filename)
                    try csv.write(to: fileUrl, atomically: true, encoding: .utf8)
                    
                    showingShare = true
                    toExport.append(csv)
                } catch {
                    print("Error exporting: \(error)")
                }
            } label: {
                Label("Export", systemImage: "square.and.arrow.up")
            }
        }
    }
    
    private func deleteAll() {
        let descriptor = FetchDescriptor<MPoint>()
        do {
            let all = try context.fetch(descriptor)
            all.forEach { mp in
                context.delete(mp)
            }
            try context.save()
        } catch {
            print("Could not fetch!")
        }
    }
}


#Preview {
    SettingsView()
}

