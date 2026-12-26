public import JSON
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlatformLogsSettings: Hashable, Sendable, JSON.Coded {
        public var severity: Google.Pubsub.PlatformLogsSettings.Severity?

        public init(severity: Google.Pubsub.PlatformLogsSettings.Severity? = nil) {
            self.severity = severity
        }
    }
}

extension Google.Pubsub.PlatformLogsSettings.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SEVERITY_UNSPECIFIED": .severityUnspecified
            case "DISABLED": .disabled
            case "DEBUG": .debug
            case "INFO": .info
            case "WARNING": .warning
            case "ERROR": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .severityUnspecified: "SEVERITY_UNSPECIFIED"
        case .disabled: "DISABLED"
        case .debug: "DEBUG"
        case .info: "INFO"
        case .warning: "WARNING"
        case .error: "ERROR"
        case .other(let value): value
        }
    }
}

extension Google.Pubsub.PlatformLogsSettings {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case severityUnspecified
        case disabled
        case debug
        case info
        case warning
        case error
        case other(String)
    }
}
