import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ColumnFamilyMapping: Hashable, Sendable, JSON.Coded {
        @Named("delimitedKey")
        public var delimitedKey: Google.Pubsub.DelimitedKey?
        @Named("rowKeySchema")
        public var rowKeySchema: JSON?

        public init(delimitedKey: Google.Pubsub.DelimitedKey? = nil, rowKeySchema: JSON? = nil) {
            self.delimitedKey = delimitedKey
            self.rowKeySchema = rowKeySchema
        }
    }
}
