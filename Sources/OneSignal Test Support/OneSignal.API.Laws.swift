import Interface_Test_Support
public import OneSignal

extension OneSignal.API {
    public enum Laws {}
}

extension OneSignal.API.Laws {
    public static func reads(_ call: OneSignal.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: OneSignal.API.router)
    }

    public static func answers(_ message: OneSignal.API.Notifications.Request.Create, as implementation: OneSignal.API) async -> Bool {
        let client = OneSignal.API(sending: OneSignal.API.served(implementation))
        return await Interface.Laws.alike(implementation, client) { (api: OneSignal.API) async throws(OneSignal.Failure) in
            _ = try await api.notifications.create(message)
        }
    }
}
