//
//  ChatHelpers.swift
//  ChatApp
//
//  Created by Ricky Vishwas on 11/05/26.
//

import UIKit
import Foundation

func base64ToUIImage(
    _ base64: String
) -> UIImage? {

    var clean = base64

    clean = clean.replacingOccurrences(
        of: "data:image/jpeg;base64,",
        with: ""
    )

    clean = clean.replacingOccurrences(
        of: "data:image/png;base64,",
        with: ""
    )

    guard let data = Data(
        base64Encoded: clean
    ) else {
        return nil
    }

    return UIImage(data: data)
}

func formatTime(
    _ time: String
) -> String {

    let parser = ISO8601DateFormatter()

    if let date = parser.date(from: time) {

        let formatter = DateFormatter()

        formatter.dateFormat = "hh:mm a"

        return formatter.string(from: date)
    }

    return ""
}
