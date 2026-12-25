public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BasicNotificationAllOfAndroidBackgroundLayout: Hashable, Sendable, JSON.Coded {
        public var image: String?
        public var headingsColor: String?
        public var contentsColor: String?

        public init(image: String? = nil, headingsColor: String? = nil, contentsColor: String? = nil) {
            self.image = image
            self.headingsColor = headingsColor
            self.contentsColor = contentsColor
        }
    }
}
