//
//  LossLessValue.swift
//  MyRestaurant
//
//  Created by RAM JI DUBEY on 02/08/25.
//

@propertyWrapper
struct LosslessValue<T: LosslessStringConvertible & Decodable>: Decodable {
    var wrappedValue: T?

    init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()

        // Try decoding directly as T
        if let value = try? container.decode(T.self) {
            self.wrappedValue = value
            return
        }

        // Try decoding as String and convert to T
        if let string = try? container.decode(String.self),
           let value = T(string) {
            self.wrappedValue = value
            return
        }

        // If T is String, try decoding Int/Double and converting to String
        if T.self == String.self {
            if let intValue = try? container.decode(Int.self) {
                self.wrappedValue = T(String(intValue))
                return
            }
            if let doubleValue = try? container.decode(Double.self) {
                self.wrappedValue = T(String(doubleValue))
                return
            }
        }

        // If nothing matches, set to nil
        self.wrappedValue = nil
    }
}
