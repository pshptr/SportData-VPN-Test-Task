//
//  VPNView.swift
//  SportData-VPN-Test-Task
//
//  Created by Pe Tia on 18.03.26.
//

import SwiftUI

struct VPNView: View {
    @StateObject private var viewModel = VPNViewModel()
    @State private var isShowingHelp = false
    @State private var isShowingSettings = false

    var body: some View {
        NavigationSplitView {
            sidebar
        } detail: {
            detail
        }
        .frame(minWidth: 720, minHeight: 480)
        .toolbar {
            ToolbarItemGroup(placement: .primaryAction) {
                Button {
                    isShowingHelp = true
                } label: {
                    Label("Help", systemImage: "questionmark.circle")
                }

                Button {
                    isShowingSettings = true
                } label: {
                    Label("Settings", systemImage: "gearshape")
                }
            }
        }
        .sheet(isPresented: $isShowingHelp) {
            helpSheet
        }
        .sheet(isPresented: $isShowingSettings) {
            settingsSheet
        }
    }

    private var sidebar: some View {
        let selection = Binding<String?>(
            get: { viewModel.selectedServer.id },
            set: { newValue in
                guard
                    let newValue,
                    let server = viewModel.servers.first(where: { $0.id == newValue })
                else { return }
                viewModel.switchServer(to: server)
            }
        )

        return List(selection: selection) {
            Section("Servers") {
                ForEach(viewModel.servers) { server in
                    HStack(spacing: 10) {
                        Image(systemName: "flag.fill")
                            .foregroundStyle(.secondary)
                        Text(server.countryName)
                    }
                    .tag(Optional(server.id))
                }
            }
        }
        .navigationTitle("Sportdata VPN")
        .listStyle(.sidebar)
        .overlay(alignment: .bottomLeading) {
            if viewModel.isBusy {
                Text("Server selection is disabled while connecting.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 10)
            }
        }
        .disabled(viewModel.isBusy)
    }

    private var detail: some View {
        VStack(alignment: .leading, spacing: 16) {
            VStack(alignment: .leading, spacing: 6) {
                Text("Connection")
                    .font(.title2.weight(.semibold))
                Text("Status and controls for the selected server.")
                    .foregroundStyle(.secondary)
            }

            statusCard

            HStack(spacing: 12) {
                connectButton

                if viewModel.connectionState == .connecting {
                    ProgressView()
                        .controlSize(.small)
                }
            }

            HStack(spacing: 8) {
                Image(systemName: "globe.americas.fill")
                    .foregroundStyle(.secondary)
                Text("Selected: \(viewModel.selectedServer.countryName)")
                    .foregroundStyle(.secondary)
            }
            .font(.subheadline)

            Spacer(minLength: 0)
        }
        .padding(24)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    }

    private var connectButton: some View {
        Button {
            viewModel.toggleConnection()
        } label: {
            HStack(spacing: 10) {
                Image(systemName: connectButtonSymbolName)
                    .imageScale(.medium)
                Text(connectButtonTitle)
                    .font(.headline)
            }
            .padding(.horizontal, 18)
            .padding(.vertical, 10)
        }
        .buttonStyle(.borderedProminent)
        .controlSize(.large)
        .disabled(viewModel.isBusy)
    }

    private var statusCard: some View {
        HStack(spacing: 12) {
            Circle()
                .fill(statusColor)
                .frame(width: 10, height: 10)

            VStack(alignment: .leading, spacing: 2) {
                Text("Status")
                    .font(.caption)
                    .foregroundStyle(.secondary)

                Text(viewModel.connectionState.displayName)
                    .font(.headline)
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 2) {
                Text("Server")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Text(viewModel.selectedServer.countryName)
                    .font(.subheadline.weight(.medium))
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill(.quaternary)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .strokeBorder(.tertiary, lineWidth: 1)
        )
    }

    private var statusColor: Color {
        switch viewModel.connectionState {
        case .disconnected:
            return .red
        case .connecting:
            return .orange
        case .connected:
            return .green
        }
    }

    private var connectButtonTitle: String {
        switch viewModel.connectionState {
        case .disconnected:
            return "Connect"
        case .connecting:
            return "Connecting…"
        case .connected:
            return "Disconnect"
        }
    }

    private var connectButtonSymbolName: String {
        switch viewModel.connectionState {
        case .disconnected:
            return "power"
        case .connecting:
            return "clock.arrow.circlepath"
        case .connected:
            return "power.circle.fill"
        }
    }

    private var helpSheet: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Help")
                    .font(.title2.weight(.semibold))
                Spacer()
                Button("Close") { isShowingHelp = false }
                    .keyboardShortcut(.defaultAction)
            }
            Text("This is a stub VPN UI for the test task. Use Connect to simulate a connection and pick a server from the sidebar.")
                .foregroundStyle(.secondary)
            Spacer()
        }
        .padding(20)
        .frame(minWidth: 420, minHeight: 240)
    }

    private var settingsSheet: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Settings")
                    .font(.title2.weight(.semibold))
                Spacer()
                Button("Close") { isShowingSettings = false }
                    .keyboardShortcut(.defaultAction)
            }
            Text("Settings are intentionally minimal for this assignment.")
                .foregroundStyle(.secondary)
            Spacer()
        }
        .padding(20)
        .frame(minWidth: 420, minHeight: 240)
    }
}
