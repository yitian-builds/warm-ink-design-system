// ============================================================================
// Warm Ink & Signal · SwiftUI 起始模板（iOS 17+ / macOS 14+）
// 配套文档：DESIGN_LANGUAGE.md
// 用法：直接拖入新项目的 DesignSystem/ 目录，按需修改 DSBrand 里的 Accent 与字体名
// ============================================================================

import SwiftUI
#if canImport(UIKit)
import UIKit
#endif

// MARK: - 1. 语义化色彩 Token

public enum DSBrand {
    /// 新项目只改这一组强调色和字体名
    public static let accentPrimary = Color(hex: 0xE8F034)
    public static let accentPressed = Color(hex: 0xD4DC1E)
    public static let accentOn      = Color(hex: 0x0E0E10)
    public static let accentWash    = Color.adaptive(light: 0xF5F7DB, dark: 0x292D12)
    public static let displayFontName = "Outfit-SemiBold" // 未引入字体时自动回退系统粗体

    // 中性底色
    public static let bgCanvas          = Color.adaptive(light: 0xFFFFFF, dark: 0x0B0B0C)
    public static let bgWarm            = Color.adaptive(light: 0xF4F3F0, dark: 0x1C1C1E)
    public static let bgSurface         = Color.adaptive(light: 0xF4F2ED, dark: 0x1C1C1E)
    public static let bgSurfaceElevated = Color.adaptive(light: 0xEDECE8, dark: 0x2C2C2E)

    // 文本与分割线
    public static let textPrimary   = Color.adaptive(light: 0x0E0E10, dark: 0xF5F5F7)
    public static let textSecondary = Color.adaptive(light: 0x5C5C63, dark: 0xB5B5BC)
    public static let textTertiary  = Color.adaptive(light: 0x8E8E95, dark: 0x9C9CA6)
    public static let borderSubtle  = Color.adaptive(light: 0x0E0E10, dark: 0xF5F5F7).opacity(0.08)

    // 墨色填充
    public static let inkFill        = Color.adaptive(light: 0x0E0E10, dark: 0x3A3A3C)
    public static let inkFillPressed = Color.adaptive(light: 0x5C5C63, dark: 0x48484A)

    // 状态色
    public static let statusSuccess    = Color.adaptive(light: 0x1FA64A, dark: 0x30D158)
    public static let statusWarning    = Color.adaptive(light: 0xD98200, dark: 0xFF9F0A)
    public static let statusDanger     = Color.adaptive(light: 0xC7362F, dark: 0xFF453A)
    public static let statusDangerWash = statusDanger.opacity(0.12)

    // 沉浸深色（始终深色）
    public static let surfaceNight         = Color(hex: 0x0B0B0C)
    public static let surfaceNightElevated = Color(hex: 0x18181A)
}

// MARK: - 2. 间距与圆角 Token

public enum DSSpace {
    public static let xs: CGFloat = 4
    public static let sm: CGFloat = 8
    public static let md: CGFloat = 12
    public static let lg: CGFloat = 16
    public static let page: CGFloat = 20
    public static let section: CGFloat = 24
    public static let xl: CGFloat = 32
}

public enum DSRadius {
    public static let media: CGFloat = 12
    public static let icon: CGFloat  = 16
    public static let card: CGFloat  = 20
    public static let stage: CGFloat = 24
    public static let sheet: CGFloat = 32
}

// MARK: - 3. 动效曲线（含 Reduce Motion 降级）

public enum DSMotion {
    public static let snappy  = Animation.spring(duration: 0.25, bounce: 0.10)
    public static let settle  = Animation.spring(duration: 0.35, bounce: 0.14)
    public static let drop    = Animation.spring(duration: 0.32, bounce: 0.18)
    public static let press   = Animation.easeOut(duration: 0.12)
    public static let reduced = Animation.easeInOut(duration: 0.20)

    public static func resolve(_ animation: Animation, reduceMotion: Bool) -> Animation {
        reduceMotion ? reduced : animation
    }
}

// MARK: - 4. 展示标题（唯一自定义字体）

public struct DSDisplayTitle: View {
    let text: String

    public init(_ text: String) {
        self.text = text
    }

    public var body: some View {
        Text(text)
            .font(.custom(DSBrand.displayFontName, size: 34, relativeTo: .largeTitle))
            .fontWeight(.semibold)
            .tracking(-0.68)
            .foregroundStyle(DSBrand.textPrimary)
    }
}

// MARK: - 5. 主/次/危险胶囊按钮

public struct DSButton: View {
    public enum Kind { case primary, secondary, tertiary, destructive }

    let title: String
    let systemImage: String?
    let kind: Kind
    let action: () -> Void

    @Environment(\.isEnabled) private var isEnabled

    public init(
        _ title: String,
        systemImage: String? = nil,
        kind: Kind = .primary,
        action: @escaping () -> Void
    ) {
        self.title = title
        self.systemImage = systemImage
        self.kind = kind
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            HStack(spacing: DSSpace.sm) {
                if let systemImage {
                    Image(systemName: systemImage)
                        .font(.system(size: 18, weight: .semibold))
                }
                Text(title)
                    .font(.system(size: 17, weight: .semibold))
                    .lineLimit(1)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 52)
            .foregroundStyle(foregroundColor)
            .background(backgroundColor, in: Capsule())
            .opacity(isEnabled ? 1.0 : 0.4)
        }
        .buttonStyle(DSPressButtonStyle())
    }

    private var foregroundColor: Color {
        switch kind {
        case .primary:     return DSBrand.accentOn
        case .secondary:   return .white
        case .tertiary:    return DSBrand.textPrimary
        case .destructive: return DSBrand.statusDanger
        }
    }

    private var backgroundColor: Color {
        switch kind {
        case .primary:     return DSBrand.accentPrimary
        case .secondary:   return DSBrand.inkFill
        case .tertiary:    return .clear
        case .destructive: return DSBrand.statusDangerWash
        }
    }
}

private struct DSPressButtonStyle: ButtonStyle {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed && !reduceMotion ? 0.97 : 1.0)
            .opacity(configuration.isPressed ? 0.9 : 1.0)
            .animation(DSMotion.resolve(DSMotion.press, reduceMotion: reduceMotion), value: configuration.isPressed)
    }
}

// MARK: - 6. 标准选项行（圆角 20 + 内嵌图标圆角 16）

public struct DSChoiceRow: View {
    let icon: String
    let title: String
    let subtitle: String?
    let action: () -> Void

    public init(icon: String, title: String, subtitle: String? = nil, action: @escaping () -> Void) {
        self.icon = icon
        self.title = title
        self.subtitle = subtitle
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            HStack(spacing: DSSpace.md) {
                Image(systemName: icon)
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(DSBrand.textPrimary)
                    .frame(width: 44, height: 44)
                    .background(DSBrand.bgCanvas, in: RoundedRectangle(cornerRadius: DSRadius.icon, style: .continuous))

                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundStyle(DSBrand.textPrimary)
                    if let subtitle {
                        Text(subtitle)
                            .font(.system(size: 15))
                            .foregroundStyle(DSBrand.textSecondary)
                    }
                }
                Spacer(minLength: 8)
                Image(systemName: "chevron.right")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(DSBrand.textTertiary)
            }
            .padding(DSSpace.lg)
            .background(DSBrand.bgSurface, in: RoundedRectangle(cornerRadius: DSRadius.card, style: .continuous))
        }
        .buttonStyle(DSPressButtonStyle())
    }
}

// MARK: - 7. 响应式可读列宽修饰符

public extension View {
    func dsReadableColumn(maxWidth: CGFloat = 640) -> some View {
        self.frame(maxWidth: maxWidth)
            .frame(maxWidth: .infinity)
    }
}

// MARK: - Color 辅助

private extension Color {
    init(hex: UInt32) {
        let r = Double((hex >> 16) & 0xFF) / 255.0
        let g = Double((hex >> 8) & 0xFF) / 255.0
        let b = Double(hex & 0xFF) / 255.0
        self.init(red: r, green: g, blue: b)
    }

    static func adaptive(light: UInt32, dark: UInt32) -> Color {
        #if canImport(UIKit)
        return Color(UIColor { traits in
            let hex = traits.userInterfaceStyle == .dark ? dark : light
            return UIColor(
                red: CGFloat((hex >> 16) & 0xFF) / 255.0,
                green: CGFloat((hex >> 8) & 0xFF) / 255.0,
                blue: CGFloat(hex & 0xFF) / 255.0,
                alpha: 1.0
            )
        })
        #else
        return Color(hex: light)
        #endif
    }
}
