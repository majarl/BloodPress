import Foundation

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
