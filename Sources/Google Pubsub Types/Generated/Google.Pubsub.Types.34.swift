import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Compression: Hashable, Sendable, JSON.Coded {
        @Named("compressionAlgorithm")
        public var compressionAlgorithm: Google.Pubsub.Compression.CompressionAlgorithm?
        @Named("compressionMode")
        public var compressionMode: Google.Pubsub.Compression.CompressionMode?

        public init(compressionAlgorithm: Google.Pubsub.Compression.CompressionAlgorithm? = nil, compressionMode: Google.Pubsub.Compression.CompressionMode? = nil) {
            self.compressionAlgorithm = compressionAlgorithm
            self.compressionMode = compressionMode
        }
    }
}

extension Google.Pubsub.Compression.CompressionAlgorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMPRESSION_ALGORITHM_UNSPECIFIED": .compressionAlgorithmUnspecified
            case "ZLIB": .zlib
            case "ZSTD": .zstd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .compressionAlgorithmUnspecified: "COMPRESSION_ALGORITHM_UNSPECIFIED"
        case .zlib: "ZLIB"
        case .zstd: "ZSTD"
        case .other(let value): value
        }
    }
}

extension Google.Pubsub.Compression.CompressionMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMPRESSION_MODE_UNSPECIFIED": .compressionModeUnspecified
            case "COMPRESS": .compress
            case "DECOMPRESS": .decompress
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .compressionModeUnspecified: "COMPRESSION_MODE_UNSPECIFIED"
        case .compress: "COMPRESS"
        case .decompress: "DECOMPRESS"
        case .other(let value): value
        }
    }
}

extension Google.Pubsub.Compression {
    public enum CompressionAlgorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case compressionAlgorithmUnspecified
        case zlib
        case zstd
        case other(String)
    }
}

extension Google.Pubsub.Compression {
    public enum CompressionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case compressionModeUnspecified
        case compress
        case decompress
        case other(String)
    }
}
