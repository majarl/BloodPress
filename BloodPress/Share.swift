import SwiftUI
import UIKit

struct ShareView: UIViewControllerRepresentable {
    
    let items: [Any]
    let excludedActivityTypes: [UIActivity.ActivityType]?
    
    init(items: [Any], excludedActivityTypes: [UIActivity.ActivityType]? = nil) {
        self.items = items
        self.excludedActivityTypes = excludedActivityTypes
    }
    
    func makeUIViewController(context: Context) -> UIActivityViewController {
        let viewCtrl = UIActivityViewController(activityItems: items, applicationActivities: nil)
        viewCtrl.excludedActivityTypes = excludedActivityTypes
        return viewCtrl
    }
    
    func updateUIViewController(_ uiViewController: UIViewControllerType, context: Context) { }

}
