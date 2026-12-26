public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OneSignalContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Players: Players.Interface, Sendable {
        public protocol Interface {
            var csvExport: OneSignalContracts.API.Players.CsvExport { get }
        }
    }
}

extension OneSignalContracts.API.Players: HTTP.Interface {}
