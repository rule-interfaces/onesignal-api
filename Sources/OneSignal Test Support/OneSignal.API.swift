public import OneSignal

extension OneSignal.API {
    public static func served(_ api: OneSignal.API) -> @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response {
        { request in await HTTP.answer(request, with: api) }
    }
}
