import SwiftUI
import ServiceManagement

enum Currency: String, CaseIterable {
    case usd = "USD"
    case cny = "CNY"
}

// International Orange
private let accentOrange = Color(red: 1.0, green: 0.31, blue: 0.0)

struct CalculatorView: View {
    @AppStorage("savedAmount") private var savedAmount: String = ""
    @AppStorage("savedCurrency") private var savedCurrency: String = "USD"
    @AppStorage("savedTokens") private var savedTokens: String = ""
    @AppStorage("hasSavedPlan") private var hasSavedPlan: Bool = false
    
    @State private var purchaseAmount: String = ""
    @State private var currency: Currency = .usd
    @State private var tokensReceived: String = ""
    @State private var tokensUsed: String = ""
    @State private var showSavedFeedback: Bool = false
    @State private var launchAtLogin: Bool = {
        if #available(macOS 13.0, *) {
            return (try? SMAppService.mainApp.status == .enabled) ?? false
        }
        return false
    }()
    
    private let exchangeRate: Double = 7.25
    
    private var results: CalculationResult? {
        guard let amount = Double(purchaseAmount), amount > 0,
              let received = Double(tokensReceived), received > 0,
              let used = Double(tokensUsed), used > 0 else {
            return nil
        }
        
        let amountInUSD = currency == .usd ? amount : amount / exchangeRate
        let amountInCNY = currency == .cny ? amount : amount * exchangeRate
        
        let costPerTokenUSD = amountInUSD / received
        let costPerTokenCNY = amountInCNY / received
        
        let taskCostUSD = costPerTokenUSD * used
        let taskCostCNY = costPerTokenCNY * used
        
        let usagePercent = used / received
        let remaining = received - used
        
        return CalculationResult(
            costPerTokenUSD: costPerTokenUSD,
            costPerTokenCNY: costPerTokenCNY,
            taskCostUSD: taskCostUSD,
            taskCostCNY: taskCostCNY,
            usagePercent: usagePercent,
            tokensRemaining: remaining
        )
    }
    
    var body: some View {
        VStack(spacing: 0) {
            headerSection
            
            Divider()
            
            VStack(spacing: 16) {
                inputSection
                planActions
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
            
            Divider()
            
            usageSection
                .padding(.horizontal, 20)
                .padding(.vertical, 14)
            
            Divider()
            
            outputSection
                .padding(.horizontal, 20)
                .padding(.vertical, 16)
            
            Divider()
            
            footerSection
        }
        .frame(width: 360)
        .onAppear { loadPlan() }
    }
    
    // MARK: - Header
    
    private var headerSection: some View {
        HStack(spacing: 10) {
            Image(systemName: "dollarsign.ring.dashed")
                .font(.system(size: 22, weight: .medium))
                .foregroundStyle(accentOrange)
            
            VStack(alignment: .leading, spacing: 1) {
                Text("Token Cost Calc")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(.primary)
                Text("1 USD = \(String(format: "%.2f", exchangeRate)) CNY")
                    .font(.system(size: 10))
                    .foregroundStyle(.tertiary)
            }
            
            Spacer()
            
            if hasSavedPlan {
                HStack(spacing: 4) {
                    Circle()
                        .fill(accentOrange)
                        .frame(width: 6, height: 6)
                    Text(NSLocalizedString("plan.saved", comment: ""))
                        .font(.system(size: 11))
                        .foregroundStyle(accentOrange)
                }
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 14)
    }
    
    // MARK: - Input Section
    
    private var inputSection: some View {
        VStack(spacing: 14) {
            // Purchase Amount
            HStack(spacing: 10) {
                Image(systemName: "creditcard.fill")
                    .font(.system(size: 13))
                    .foregroundStyle(accentOrange.opacity(0.8))
                    .frame(width: 20)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(NSLocalizedString("input.amount", comment: ""))
                        .font(.system(size: 11))
                        .foregroundStyle(.secondary)
                    
                    HStack(spacing: 8) {
                        styledTextField(
                            placeholder: NSLocalizedString("input.amount.placeholder", comment: ""),
                            text: $purchaseAmount,
                            fontSize: 13
                        )
                        
                        // Custom currency picker with orange accent
                        currencyPicker
                    }
                }
            }
            
            // Tokens Received
            HStack(spacing: 10) {
                Image(systemName: "cube.fill")
                    .font(.system(size: 13))
                    .foregroundStyle(accentOrange.opacity(0.8))
                    .frame(width: 20)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(NSLocalizedString("input.received", comment: ""))
                        .font(.system(size: 11))
                        .foregroundStyle(.secondary)
                    
                    styledTextField(
                        placeholder: NSLocalizedString("input.received.placeholder", comment: ""),
                        text: $tokensReceived,
                        fontSize: 13
                    )
                }
            }
        }
    }
    
    // MARK: - Custom Currency Picker
    
    private var currencyPicker: some View {
        HStack(spacing: 0) {
            ForEach(Currency.allCases, id: \.self) { c in
                Button(action: { currency = c }) {
                    Text(c.rawValue)
                        .font(.system(size: 11, weight: currency == c ? .semibold : .regular))
                        .foregroundStyle(currency == c ? .white : .secondary)
                        .frame(width: 46, height: 26)
                        .background(
                            RoundedRectangle(cornerRadius: 7)
                                .fill(currency == c ? accentOrange : Color.clear)
                        )
                }
                .buttonStyle(.plain)
            }
        }
        .padding(3)
        .background(
            RoundedRectangle(cornerRadius: 9)
                .fill(Color(.controlBackgroundColor))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 9)
                .stroke(Color(.separatorColor), lineWidth: 0.5)
        )
    }
    
    // MARK: - Plan Actions
    
    private var planActions: some View {
        HStack(spacing: 8) {
            Button(action: savePlan) {
                HStack(spacing: 4) {
                    Image(systemName: showSavedFeedback ? "checkmark.circle.fill" : "square.and.arrow.down")
                        .font(.system(size: 10))
                    Text(showSavedFeedback ? NSLocalizedString("plan.saved", comment: "") : NSLocalizedString("plan.save", comment: ""))
                        .font(.system(size: 11))
                }
                .foregroundStyle(accentOrange)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(
                    Capsule()
                        .fill(accentOrange.opacity(0.1))
                )
                .overlay(
                    Capsule()
                        .stroke(accentOrange.opacity(0.3), lineWidth: 0.5)
                )
            }
            .buttonStyle(.plain)
            .disabled(purchaseAmount.isEmpty || tokensReceived.isEmpty)
            .opacity((purchaseAmount.isEmpty || tokensReceived.isEmpty) ? 0.4 : 1.0)
            
            if hasSavedPlan {
                Button(action: clearPlan) {
                    HStack(spacing: 4) {
                        Image(systemName: "trash")
                            .font(.system(size: 10))
                        Text(NSLocalizedString("plan.clear", comment: ""))
                            .font(.system(size: 11))
                    }
                    .foregroundStyle(.secondary)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(
                        Capsule()
                            .fill(Color(.separatorColor).opacity(0.2))
                    )
                }
                .buttonStyle(.plain)
            }
            
            Spacer()
            
            Text(NSLocalizedString("plan.hint", comment: ""))
                .font(.system(size: 9))
                .foregroundStyle(.tertiary)
        }
    }
    
    // MARK: - Usage Section (larger input)
    
    private var usageSection: some View {
        HStack(spacing: 10) {
            Image(systemName: "flame.fill")
                .font(.system(size: 15))
                .foregroundStyle(accentOrange)
                .frame(width: 20)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(NSLocalizedString("input.used", comment: ""))
                    .font(.system(size: 11))
                    .foregroundStyle(.secondary)
                
                styledTextField(
                    placeholder: NSLocalizedString("input.used.placeholder", comment: ""),
                    text: $tokensUsed,
                    fontSize: 15
                )
            }
        }
    }
    
    // MARK: - Output Section
    
    private var outputSection: some View {
        Group {
            if let results = results {
                VStack(spacing: 14) {
                    // Task Cost Cards
                    HStack(spacing: 10) {
                        costCard(
                            symbol: "$",
                            value: results.taskCostUSD,
                            label: "USD"
                        )
                        
                        costCard(
                            symbol: "¥",
                            value: results.taskCostCNY,
                            label: "CNY"
                        )
                    }
                    
                    // Per-token cost row
                    HStack(spacing: 10) {
                        Image(systemName: "chart.bar.fill")
                            .font(.system(size: 12))
                            .foregroundStyle(accentOrange.opacity(0.7))
                            .frame(width: 20)
                        
                        VStack(alignment: .leading, spacing: 2) {
                            Text(NSLocalizedString("output.perToken", comment: ""))
                                .font(.system(size: 10))
                                .foregroundStyle(.secondary)
                            Text("$\(formatSmallNumber(results.costPerTokenUSD))  ·  ¥\(formatSmallNumber(results.costPerTokenCNY))")
                                .font(.system(size: 11, design: .monospaced))
                                .foregroundStyle(.primary)
                        }
                        
                        Spacer()
                    }
                    
                    // Usage Progress
                    VStack(spacing: 6) {
                        GeometryReader { geo in
                            ZStack(alignment: .leading) {
                                RoundedRectangle(cornerRadius: 4)
                                    .fill(accentOrange.opacity(0.12))
                                    .frame(height: 6)
                                
                                RoundedRectangle(cornerRadius: 4)
                                    .fill(accentOrange)
                                    .frame(width: geo.size.width * min(results.usagePercent, 1.0), height: 6)
                            }
                        }
                        .frame(height: 6)
                        
                        HStack {
                            Text(String(format: NSLocalizedString("output.used.percent", comment: ""), results.usagePercent * 100))
                                .font(.system(size: 10))
                                .foregroundStyle(.secondary)
                            Spacer()
                            Text(String(format: NSLocalizedString("output.remaining", comment: ""), formatTokenCount(results.tokensRemaining)))
                                .font(.system(size: 10))
                                .foregroundStyle(.secondary)
                        }
                    }
                }
            } else {
                VStack(spacing: 6) {
                    Image(systemName: "function")
                        .font(.system(size: 24))
                        .foregroundStyle(.quaternary)
                    Text(NSLocalizedString("output.empty", comment: ""))
                        .font(.system(size: 11))
                        .foregroundStyle(.tertiary)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 10)
            }
        }
    }
    
    // MARK: - Cost Card
    
    private func costCard(symbol: String, value: Double, label: String) -> some View {
        VStack(spacing: 4) {
            Text(formatCurrency(value, symbol: symbol))
                .font(.system(size: 20, weight: .bold, design: .rounded))
                .foregroundStyle(.primary)
            
            Text(label)
                .font(.system(size: 10, weight: .medium))
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 14)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(accentOrange.opacity(0.06))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(accentOrange.opacity(0.15), lineWidth: 0.5)
        )
    }
    
    // MARK: - Styled TextField
    
    private func styledTextField(placeholder: String, text: Binding<String>, fontSize: CGFloat) -> some View {
        ZStack(alignment: .leading) {
            if text.wrappedValue.isEmpty {
                Text(placeholder)
                    .font(.system(size: fontSize - 1))
                    .foregroundStyle(.tertiary)
                    .padding(.horizontal, 10)
            }
            TextField("", text: text)
                .textFieldStyle(.plain)
                .font(.system(size: fontSize, design: .monospaced))
                .padding(.horizontal, 10)
                .padding(.vertical, fontSize > 13 ? 9 : 7)
        }
        .background(
            RoundedRectangle(cornerRadius: 10)
                .fill(Color(.controlBackgroundColor))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color(.separatorColor), lineWidth: 0.5)
        )
    }
    
    // MARK: - Footer
    
    private var footerSection: some View {
        VStack(spacing: 8) {
            // Launch at login toggle
            HStack(spacing: 8) {
                Image(systemName: "power.circle.fill")
                    .font(.system(size: 11))
                    .foregroundStyle(accentOrange.opacity(0.7))
                
                Text(NSLocalizedString("settings.launchAtLogin", comment: ""))
                    .font(.system(size: 11))
                    .foregroundStyle(.secondary)
                
                Spacer()
                
                Toggle("", isOn: $launchAtLogin)
                    .onChange(of: launchAtLogin) { _, newValue in
                        toggleLaunchAtLogin(newValue)
                    }
                    .toggleStyle(.switch)
                    .tint(accentOrange)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 8)
            
            Divider()
            
            HStack {
                Button(action: { NSApplication.shared.terminate(nil) }) {
                    HStack(spacing: 4) {
                        Image(systemName: "xmark.circle")
                            .font(.system(size: 11))
                        Text(NSLocalizedString("action.quit", comment: ""))
                            .font(.system(size: 11))
                    }
                    .foregroundStyle(.secondary)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(
                        Capsule()
                            .fill(Color(.separatorColor).opacity(0.15))
                    )
                }
                .buttonStyle(.plain)
                
                Spacer()
                
                Button(action: { tokensUsed = "" }) {
                    HStack(spacing: 4) {
                        Image(systemName: "arrow.counterclockwise")
                            .font(.system(size: 11))
                        Text(NSLocalizedString("action.reset", comment: ""))
                            .font(.system(size: 11))
                    }
                    .foregroundStyle(accentOrange)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(
                        Capsule()
                            .fill(accentOrange.opacity(0.08))
                    )
                    .overlay(
                        Capsule()
                            .stroke(accentOrange.opacity(0.2), lineWidth: 0.5)
                    )
                }
                .buttonStyle(.plain)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 10)
        }
    }
    
    // MARK: - Launch at Login
    
    private func toggleLaunchAtLogin(_ enabled: Bool) {
        if #available(macOS 13.0, *) {
            do {
                if enabled {
                    try SMAppService.mainApp.register()
                } else {
                    try SMAppService.mainApp.unregister()
                }
            } catch {
                print("Failed to toggle launch at login: \(error)")
                launchAtLogin.toggle()
            }
        }
    }
    
    // MARK: - Helpers
    
    private func savePlan() {
        savedAmount = purchaseAmount
        savedCurrency = currency.rawValue
        savedTokens = tokensReceived
        hasSavedPlan = true
        showSavedFeedback = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            showSavedFeedback = false
        }
    }
    
    private func loadPlan() {
        guard hasSavedPlan else { return }
        purchaseAmount = savedAmount
        currency = Currency(rawValue: savedCurrency) ?? .usd
        tokensReceived = savedTokens
    }
    
    private func clearPlan() {
        savedAmount = ""
        savedCurrency = "USD"
        savedTokens = ""
        hasSavedPlan = false
        purchaseAmount = ""
        tokensReceived = ""
        currency = .usd
    }
    
    private func formatCurrency(_ value: Double, symbol: String) -> String {
        if value < 0.01 {
            return "\(symbol)\(String(format: "%.4f", value))"
        } else if value < 1 {
            return "\(symbol)\(String(format: "%.3f", value))"
        } else {
            return "\(symbol)\(String(format: "%.2f", value))"
        }
    }
    
    private func formatSmallNumber(_ value: Double) -> String {
        if value < 0.000001 {
            return String(format: "%.2e", value)
        } else if value < 0.001 {
            return String(format: "%.6f", value)
        } else {
            return String(format: "%.4f", value)
        }
    }
    
    private func formatTokenCount(_ value: Double) -> String {
        if value >= 1_000_000 {
            return String(format: "%.1fM", value / 1_000_000)
        } else if value >= 1_000 {
            return String(format: "%.1fK", value / 1_000)
        } else {
            return String(format: "%.0f", value)
        }
    }
}

struct CalculationResult {
    let costPerTokenUSD: Double
    let costPerTokenCNY: Double
    let taskCostUSD: Double
    let taskCostCNY: Double
    let usagePercent: Double
    let tokensRemaining: Double
}
