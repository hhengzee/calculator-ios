import SwiftUI

struct CalculatorView: View {
    @EnvironmentObject private var store: VaultStore
    var onUnlock: () -> Void

    @State private var display = "0"
    @State private var accumulator: Double?
    @State private var pendingOp: String?
    @State private var waitingForOperand = false
    @State private var rawEntry = ""
    @State private var lastOp: String?
    @State private var lastOperand: Double?

    @State private var pendingCandidate: String?
    @State private var pendingWork: DispatchWorkItem?

    private let spacing: CGFloat = 14

    var body: some View {
        GeometryReader { geo in
            let buttonSize = (geo.size.width - spacing * 5) / 4
            VStack(spacing: spacing) {
                Spacer()
                Text(display)
                    .font(.system(size: 84, weight: .light))
                    .foregroundStyle(.white)
                    .lineLimit(1)
                    .minimumScaleFactor(0.3)
                    .frame(maxWidth: .infinity, alignment: .trailing)
                    .padding(.horizontal, spacing)
                    .padding(.bottom, 8)

                row([
                    key("C", style: .function) { tapClear() },
                    key("+/-", style: .function) { tapNegate() },
                    key("%", style: .function) { tapPercent() },
                    key("÷", style: .op) { tapOperator("÷") },
                ], size: buttonSize)
                row([
                    key("7") { tapDigit("7") },
                    key("8") { tapDigit("8") },
                    key("9") { tapDigit("9") },
                    key("×", style: .op) { tapOperator("×") },
                ], size: buttonSize)
                row([
                    key("4") { tapDigit("4") },
                    key("5") { tapDigit("5") },
                    key("6") { tapDigit("6") },
                    key("−", style: .op) { tapOperator("−") },
                ], size: buttonSize)
                row([
                    key("1") { tapDigit("1") },
                    key("2") { tapDigit("2") },
                    key("3") { tapDigit("3") },
                    key("+", style: .op) { tapOperator("+") },
                ], size: buttonSize)
                HStack(spacing: spacing) {
                    Button { tapDigit("0") } label: {
                        Capsule()
                            .fill(Color(white: 0.2))
                            .frame(width: buttonSize * 2 + spacing, height: buttonSize)
                            .overlay(alignment: .leading) {
                                Text("0")
                                    .font(.system(size: 34))
                                    .foregroundStyle(.white)
                                    .padding(.leading, buttonSize * 0.38)
                            }
                    }
                    key(".") { tapDot() }
                        .frame(width: buttonSize, height: buttonSize)
                    key("=", style: .op) { tapEquals() }
                        .frame(width: buttonSize, height: buttonSize)
                }
                .frame(height: buttonSize)
            }
            .padding(.horizontal, spacing)
            .padding(.bottom, 24)
        }
        .background(Color.black.ignoresSafeArea())
    }

    private enum KeyStyle { case digit, function, op }

    private func row(_ keys: [AnyView], size: CGFloat) -> some View {
        HStack(spacing: spacing) {
            ForEach(Array(keys.enumerated()), id: \.offset) { _, view in
                view.frame(width: size, height: size)
            }
        }
    }

    private func key(_ label: String, style: KeyStyle = .digit,
                     action: @escaping () -> Void) -> AnyView {
        let background: Color
        let foreground: Color
        switch style {
        case .digit:
            background = Color(white: 0.2); foreground = .white
        case .function:
            background = Color(white: 0.65); foreground = .black
        case .op:
            background = .orange; foreground = .white
        }
        let isActiveOp = style == .op && pendingOp == label && waitingForOperand
        return AnyView(
            Button(action: action) {
                Text(label)
                    .font(.system(size: label.count > 1 ? 26 : 34))
                    .foregroundStyle(isActiveOp ? Color.orange : foreground)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(isActiveOp ? Color.white : background, in: Circle())
            }
        )
    }

    // MARK: - 输入

    private func tapDigit(_ digit: String) {
        cancelPending()
        if display == "错误" {
            clearAll()
        }
        if waitingForOperand {
            display = digit
            waitingForOperand = false
            rawEntry = digit
            if accumulator == nil { lastOp = nil; lastOperand = nil }
        } else if display == "0" {
            display = digit
            rawEntry += digit
        } else if display.count < 12 {
            display += digit
            rawEntry += digit
        }
        if rawEntry.count > 12 {
            rawEntry = String(rawEntry.suffix(12))
        }
    }

    private func tapDot() {
        cancelPending()
        rawEntry = ""
        if waitingForOperand {
            display = "0."
            waitingForOperand = false
        } else if !display.contains(".") {
            display += "."
        }
    }

    private func tapNegate() {
        cancelPending()
        rawEntry = ""
        guard let value = Double(display), value != 0 else { return }
        display = format(-value)
    }

    private func tapPercent() {
        cancelPending()
        rawEntry = ""
        guard let value = Double(display) else { return }
        if let acc = accumulator, let pending = pendingOp, pending == "+" || pending == "−" {
            display = format(acc * value / 100)
        } else {
            display = format(value / 100)
        }
    }

    private func tapOperator(_ op: String) {
        cancelPending()
        rawEntry = ""
        guard let value = Double(display) else { return }
        if let acc = accumulator, let pending = pendingOp, !waitingForOperand {
            let result = compute(acc, pending, value)
            accumulator = result
            display = format(result)
        } else {
            accumulator = value
        }
        pendingOp = op
        waitingForOperand = true
    }

    private func tapEquals() {
        if let candidate = pendingCandidate {
            pendingWork?.cancel()
            pendingWork = nil
            pendingCandidate = nil
            if store.unlock(password: candidate) {
                resetCalculator()
                onUnlock()
            }
            return
        }
        let candidate = rawEntry
        let isCandidate = accumulator == nil && pendingOp == nil
            && candidate.count >= 4
            && candidate.allSatisfy { $0.isNumber }
            && (!store.hasPassword || store.verify(candidate))
        if isCandidate {
            pendingCandidate = candidate
            let work = DispatchWorkItem { [self] in
                if pendingCandidate != nil {
                    pendingCandidate = nil
                    rawEntry = ""
                }
            }
            pendingWork = work
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.8, execute: work)
            return
        }
        cancelPending()
        rawEntry = ""
        guard let value = Double(display) else { return }
        if let acc = accumulator, let pending = pendingOp {
            let result = compute(acc, pending, value)
            display = format(result)
            lastOp = pending
            lastOperand = value
            accumulator = nil
            pendingOp = nil
            waitingForOperand = true
        } else if let op = lastOp, let operand = lastOperand {
            display = format(compute(value, op, operand))
            waitingForOperand = true
        }
    }

    private func compute(_ a: Double, _ op: String, _ b: Double) -> Double {
        switch op {
        case "+": return a + b
        case "−": return a - b
        case "×": return a * b
        case "÷": return b == 0 ? Double.nan : a / b
        default: return b
        }
    }

    private func format(_ value: Double) -> String {
        if value.isNaN || value.isInfinite { return "错误" }
        if value == value.rounded(), abs(value) < 1e15 {
            return String(Int64(value))
        }
        return String(format: "%.10g", value)
    }

    // MARK: - 清除

    private func tapClear() {
        cancelPending()
        clearAll()
    }

    private func cancelPending() {
        pendingWork?.cancel()
        pendingWork = nil
        pendingCandidate = nil
    }

    private func clearAll() {
        display = "0"
        accumulator = nil
        pendingOp = nil
        waitingForOperand = false
        rawEntry = ""
        lastOp = nil
        lastOperand = nil
    }

    private func resetCalculator() {
        cancelPending()
        clearAll()
    }
}
