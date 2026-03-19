//
//  VPNConnectionState.swift
//  SportData-VPN-Test-Task
//
//  Created by Pe Tia on 18.03.26.
//

import Foundation

enum VPNConnectionState: Equatable {
    case disconnected
    case connecting
    case connected

    var displayName: String {
        switch self {
        case .disconnected:
            return "Disconnected"
        case .connecting:
            return "Connecting"
        case .connected:
            return "Connected"
        }
    }
}
