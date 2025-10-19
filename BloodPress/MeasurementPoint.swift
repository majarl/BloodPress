import Foundation
internal import Combine

struct MeasurementPoint: Identifiable {
    var id: UUID = UUID()
    var systolic: Int
    var diastolic: Int
    var pulse: Int
    var date: Date
    var note: String
}


struct ResultOf<T> {
    let success: Bool
    let value: T?
    let msg: String
    let error: Error?
    
    static func success(
        _ value: T,
        msg: String = "Success",
        error: Error? = nil
    ) -> ResultOf<T> {
        .init(success: true, value: value, msg: msg, error: error)
    }
    
    static func failure(
        msg: String,
        error: Error? = nil
    ) -> ResultOf<T> {
        .init(success: false, value: nil, msg: msg, error: error)
    }
}


class AllMeasurementPointStore: ObservableObject {
    
    @Published var measurementPoints: [MeasurementPoint] = []
    
    func add(_ measurementPoint: MeasurementPoint) {
        measurementPoints.append(measurementPoint)
    }
    
    func addList(_ mpList: [MeasurementPoint]) {
        self.measurementPoints.append(contentsOf: mpList)
    }
}
