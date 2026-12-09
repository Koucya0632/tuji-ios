// 場面走一遍 endpoints (tuji-web app/api/scene-walk).
//
// Everything is the caller's own conversation, so nothing is cached. Starting a
// walk and every action write a turn with one model call, so they get the slow
// timeout; reading and listing do not.

import Foundation

extension Endpoint {
    var sceneWalkDescriptor: EndpointDescriptor {
        switch self {
        case let .sceneWalks(uiLanguage):
            EndpointDescriptor(
                path: "/api/scene-walk",
                queryItems: [URLQueryItem(name: "uiLanguage", value: uiLanguage)],
                policy: .privateFresh
            )
        case .sceneWalkStart:
            EndpointDescriptor(path: "/api/scene-walk", policy: .privateFreshSlow)
        case let .sceneWalk(id, uiLanguage):
            EndpointDescriptor(
                path: "/api/scene-walk/\(id)",
                queryItems: uiLanguage.map { [URLQueryItem(name: "uiLanguage", value: $0)] } ?? [],
                policy: .privateFresh
            )
        case let .sceneWalkAction(id, action):
            EndpointDescriptor(path: "/api/scene-walk/\(id)/\(action)", policy: .privateFreshSlow)
        default:
            preconditionFailure("\(self) is not a 走一遍 endpoint")
        }
    }
}
