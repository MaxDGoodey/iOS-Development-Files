//
//  RequestLog.swift
//  Holonet
//
//  Created by Max Goodey on 12/7/26.
//

import SwiftUI

actor RequestLog {
    var requestCount = 0
    
    func recordRequest(to urlString: String) {
        requestCount += 1
        print("Request \(requestCount): \(urlString)")
    }
}
