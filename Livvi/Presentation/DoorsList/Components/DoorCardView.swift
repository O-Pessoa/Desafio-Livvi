//
//  DoorCardView.swift
//  Livvi
//

import SwiftUI

struct DoorCardView: View {
    let door: Door

    var body: some View {
        HStack(spacing: 16) {
            Image("door")
                .resizable()
                .scaledToFit()
                .frame(width: 60, height: 60)
                .clipShape(RoundedRectangle(cornerRadius: 8))

            VStack(alignment: .leading, spacing: 4) {
                Text(door.name)
                    .font(.headline)
                    .bold()
                    .foregroundStyle(.textPrimary)
                    .lineLimit(1)

                Text(door.address)
                    .font(.subheadline)
                    .foregroundStyle(.textSecondary)
                    .lineLimit(2)
            }

            Spacer()

            HStack(spacing: 4) {
                Image(systemName: batteryIconName)
                    .foregroundStyle(batteryColor)

                Text("\(door.battery)%")
                    .font(.caption)
                    .foregroundStyle(.textSecondary)
            }
        }
        .padding()
        .background(Color.black.opacity(0.04))
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }

    private var batteryIconName: String {
        switch door.battery {
        case 75...100: return "battery.100"
        case 50..<75: return "battery.75"
        case 25..<50: return "battery.50"
        case 1..<25: return "battery.25"
        default: return "battery.0"
        }
    }

    private var batteryColor: Color {
        switch door.battery {
        case 50...100: return .success
        case 20..<50: return .warning
        default: return .error
        }
    }
}
