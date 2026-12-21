import SwiftUI

@main
struct CalculatorApp: App {
    @StateObject private var store = VaultStore()
    @Environment(\.scenePhase) private var scenePhase
    @State private var unlocked = false

    var body: some Scene {
        WindowGroup {
            ZStack {
                if unlocked {
                    VaultView(onLock: lockNow)
                        .environmentObject(store)
                } else {
                    CalculatorView(onUnlock: { unlocked = true })
                        .environmentObject(store)
                }
                // 非活跃状态（切后台、任务切换器预览）盖住内容
                if scenePhase != .active {
                    Color.black.ignoresSafeArea()
                }
            }
            .onChange(of: scenePhase) { _, phase in
                if phase == .background {
                    lockNow()
                }
            }
        }
    }

    private func lockNow() {
        unlocked = false
        store.lock()
    }
}
