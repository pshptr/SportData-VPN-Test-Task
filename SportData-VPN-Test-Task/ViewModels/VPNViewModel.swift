//
//  VPNViewModel.swift
//  SportData-VPN-Test-Task
//
//  Created by Pe Tia on 18.03.26.
//

import Foundation
import Combine

@MainActor
final class VPNViewModel: ObservableObject {
    @Published private(set) var connectionState: VPNConnectionState = .disconnected
    @Published var selectedServer: VPNServer

    let servers: [VPNServer]

    private var connectTask: Task<Void, Never>?

    convenience init() {
        self.init(servers: VPNServer.defaultServers)
    }

    init(servers: [VPNServer]) {
        self.servers = servers
        self.selectedServer = servers.first ?? VPNServer(countryName: "Germany", countryCode: "DE")
    }

    deinit {
        connectTask?.cancel()
    }

    var isBusy: Bool {
        connectionState == .connecting
    }

    func connect() {
        guard connectionState == .disconnected else { return }
        connectTask?.cancel()
        connectionState = .connecting

        connectTask = Task { [weak self] in
            try? await Task.sleep(nanoseconds: 2_000_000_000)
            guard let self, !Task.isCancelled else { return }
            self.connectionState = .connected
        }
    }

    func disconnect() {
        connectTask?.cancel()
        connectTask = nil
        connectionState = .disconnected
    }

    func toggleConnection() {
        switch connectionState {
        case .disconnected:
            connect()
        case .connecting, .connected:
            disconnect()
        }
    }

    func switchServer(to server: VPNServer) {
        guard server != selectedServer else { return }
        selectedServer = server

        guard connectionState == .connected else { return }
        connectTask?.cancel()
        connectionState = .connecting

        connectTask = Task { [weak self] in
            try? await Task.sleep(nanoseconds: 2_000_000_000)
            guard let self, !Task.isCancelled else { return }
            self.connectionState = .connected
        }
    }
}
