import JSON
import JSON_Macros

extension Google.Pubsub.Failure.Refusal {
    @Coded
    struct Content: JSON.Coded {
        var error: Google.Pubsub.Failure.Explanation
    }
}
