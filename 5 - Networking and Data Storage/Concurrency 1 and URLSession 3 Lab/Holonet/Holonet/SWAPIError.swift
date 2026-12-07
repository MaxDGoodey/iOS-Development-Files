//
//  SWAPIError.swift
//  Holonet
//
//  Created by Max Goodey on 12/6/26.
//

import SwiftUI

enum SWAPIError: Error, LocalizedError {
    case badURL
    case badStatusCode(Int)
    
    var errorDescription: String? {
        switch self {
        case .badURL:
            "That address is not a valid URL."
        case .badStatusCode(let code):
            "The server returned error \(code)"
        }
    }
}
