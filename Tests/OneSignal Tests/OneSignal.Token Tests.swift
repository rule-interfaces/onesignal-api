import OneSignal
import Testing

@Suite struct `OneSignal.Token Tests` {}

extension `OneSignal.Token Tests` {
    @Test
    func `a token read from text is that text, and describes itself as it`() {
        let text: Swift.String = "secret"
        let token = OneSignal.Token(text)

        #expect(token == OneSignal.Token(rawValue: text))
        #expect(token.description == text)
    }
}
