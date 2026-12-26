//
//  ContentView.swift
//  FinancePlanUA
//
//  Created by Vlady Todorchuk on 09.05.2025.
//

import LocalAuthentication
import SwiftData
import SwiftUI

struct ContentView: View {
    @AppStorage("isBiometricAuthentication") private var isBiometricAuthentication = false
    @State private var isUnlocked = false
    @State private var authFailed = false

    var body: some View {
        Group {
            if isUnlocked {
                TabView {
                    SalaryView()
                        .tabItem {
                            Label("Calculator", systemImage: "pencil.and.list.clipboard")
                        }
                    TransactionsView()
                        .tabItem {
                            Label("Transactions", systemImage: "arrow.left.arrow.right")
                        }
                    SettingsView()
                        .tabItem {
                            Label("Settings", systemImage: "gearshape.fill")
                        }
                }
            } else {
                lockScreen
            }
        }
        .task {
            if isBiometricAuthentication {
                await authenticate()
            } else {
                isUnlocked = true
            }
        }
    }

    private var lockScreen: some View {
        VStack(spacing: 16) {
            Image(systemName: "lock.shield")
                .font(.system(size: 48))
                .foregroundStyle(.secondary)

            Text("FinancePlanUA Locked")
                .font(.headline)

            if authFailed {
                Button("Unlock with Biometrics", systemImage: "faceid") {
                    Task {
                        await authenticate()
                    }
                }
                .buttonStyle(.borderedProminent)
            } else {
                ProgressView()
            }
        }
        .fontDesign(.monospaced)
        .padding()
    }

    @MainActor
    private func authenticate() async {
        authFailed = false
        let context = LAContext()
        var policyError: NSError?

        let policy: LAPolicy = context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &policyError)
            ? .deviceOwnerAuthenticationWithBiometrics
            : .deviceOwnerAuthentication

        guard context.canEvaluatePolicy(policy, error: &policyError) else {
            // If neither biometrics nor device passcode is configured (e.g. simulator), unlock gracefully.
            isUnlocked = true
            return
        }

        do {
            let success = try await context.evaluatePolicy(
                policy,
                localizedReason: "Unlock your financial plan and transactions"
            )
            isUnlocked = success
            authFailed = !success
        } catch {
            isUnlocked = false
            authFailed = true
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: [Allocation.self, Transaction.self], inMemory: true)
}
