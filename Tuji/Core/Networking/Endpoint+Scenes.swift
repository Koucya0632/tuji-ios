// 場面 the server publishes (tuji-web app/api/scenes). The catalogue is the
// same for everyone; the one with drafts is only for the accounts the server
// lists, and only a Debug build asks for it.

import Foundation

extension Endpoint {
    var scenesDescriptor: EndpointDescriptor {
        switch self {
        case .scenes:
            return EndpointDescriptor(path: "/api/scenes", policy: .publicCached)
        #if DEBUG
        case .sceneDrafts:
            return EndpointDescriptor(path: "/api/scenes/draft", policy: .privateFresh)
        #endif
        default:
            preconditionFailure("\(self) is not a 場面 endpoint")
        }
    }
}
