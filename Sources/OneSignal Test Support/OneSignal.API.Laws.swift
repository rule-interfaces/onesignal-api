public import OneSignal

extension OneSignal.API {
    @frozen
    public enum Laws {}
}

extension OneSignal.API.Laws {
    public static func reads(_ call: OneSignal.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: OneSignal.API.router)
    }

    public static func answers(_ message: OneSignal.API.Notifications.Request.Create, as implementation: OneSignal.API) async -> Bool {
        let client = OneSignal.API(sending: OneSignal.API.served(implementation))
        return await refusal(of: message, by: implementation) == refusal(of: message, by: client)
    }

    private static func refusal(of message: OneSignal.API.Notifications.Request.Create, by api: OneSignal.API) async -> OneSignal.Failure? {
        do throws(OneSignal.Failure) {
            _ = try await api.notifications.create(message)
            return nil
        } catch {
            return error
        }
    }
}
