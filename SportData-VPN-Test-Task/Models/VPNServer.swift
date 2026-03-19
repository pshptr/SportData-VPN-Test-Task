//
//  VPNServer.swift
//  SportData-VPN-Test-Task
//
//  Created by Pe Tia on 18.03.26.
//

import Foundation

struct VPNServer: Identifiable, Hashable {
    let id: String
    let countryName: String
    let countryCode: String

    init(countryName: String, countryCode: String) {
        self.countryName = countryName
        self.countryCode = countryCode
        self.id = countryCode.lowercased()
    }

    static let defaultServers: [VPNServer] = [
        VPNServer(countryName: "Germany", countryCode: "DE"),
        VPNServer(countryName: "USA", countryCode: "US"),
        VPNServer(countryName: "Japan", countryCode: "JP"),
        VPNServer(countryName: "Netherlands", countryCode: "NL"),
    ]
}
