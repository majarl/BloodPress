import SwiftUI
import SwiftData


struct SettingsView: View {
    
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack {
             Form { /* settings */ }
                 .navigationTitle("Settings")
                 .toolbar {
                     ToolbarItem(placement: .navigationBarTrailing) {
                         Button("Done") { dismiss() }
                     }
                 }
         }

    }
    

    
}


#Preview {
    SettingsView()
}
