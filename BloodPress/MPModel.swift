import Foundation
import SwiftData

@Model
final class MPoint {
    var systolic: Int
    var diastolic: Int
    var pulse: Int
    var date: Date
    var note: String
    
    init(systolic: Int, diastolic: Int, pulse: Int, date: Date, note: String) {
        self.systolic = systolic
        self.diastolic = diastolic
        self.pulse = pulse
        self.date = date
        self.note = note
    }
}


