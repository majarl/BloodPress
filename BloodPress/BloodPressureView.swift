import Foundation
import SwiftUI

struct BloodPressureView: View {
    
    let systolic: Int
    let diastolic: Int
    let pulse: Int
    let when: Date
    let note: String
    
    init(mp: MPoint) {
        self.systolic = mp.systolic
        self.diastolic = mp.diastolic
        self.pulse = mp.pulse
        self.when = mp.date
        self.note = mp.note
    }
    
    let dFormat = Date.FormatStyle()
        .weekday()
        .day()
        .month()
        .year()
        .hour()
        .minute()
        .second()
    
    var body: some View {
        VStack(alignment: .leading) {
            Text(self.when, format: dFormat)
                .font(.system(size: 14))
                .foregroundStyle(.gray)
                .padding(1)
            HStack {
                Image(systemName: "arrow.up.heart")
                    .symbolRenderingMode(.hierarchical)
                    .foregroundStyle(.red, .black)
                Text("\(self.systolic)")
                Image(systemName: "arrow.down.heart")
                    .symbolRenderingMode(.hierarchical)
                    .foregroundStyle(.red, .black)
                Text("\(self.diastolic)")
                Image(systemName: "heart.gauge.open")
                    .symbolRenderingMode(.hierarchical)
                Text(pulse, format: .number)
            }
        }
    }
}

#Preview {
    BloodPressureView(mp: MPoint(systolic: 123,
                                 diastolic: 87,
                                 pulse: 58,
                                 date: Date(),
                                 note: ""))
}
