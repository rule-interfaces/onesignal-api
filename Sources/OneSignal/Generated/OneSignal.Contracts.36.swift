public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OneSignal.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Players: Players.Interface, Sendable {
        public protocol Interface {
            var csvExport: OneSignal.API.Players.CsvExport { get }
        }
    }
}

extension OneSignal.API.Players: HTTP.Interface {}
