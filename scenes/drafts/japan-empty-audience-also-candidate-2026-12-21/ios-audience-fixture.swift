import Foundation

nonisolated enum SceneAudience: String, Decodable, CaseIterable {
    case student
    case workingHoliday = "working-holiday"
    case travel
}

/// Each 場面 is made once for one 客群 and may be tagged as also useful to others.
nonisolated struct SceneAudiences: Hashable, Decodable {
    let primary: SceneAudience
    let also: [SceneAudience]

    private enum CodingKeys: String, CodingKey {
        case primary, also
    }

    init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.primary = try c.decode(SceneAudience.self, forKey: .primary)
        self.also = try c.decodeIfPresent([SceneAudience].self, forKey: .also) ?? []
    }
}

for raw in [
    "{\"primary\":\"student\",\"also\":null}",
    "{\"primary\":\"student\"}",
    "{\"primary\":\"student\",\"also\":[]}",
    "{\"primary\":\"working-holiday\",\"also\":[]}"
] {
    let value = try JSONDecoder().decode(SceneAudiences.self, from: Data(raw.utf8))
    guard value.also.isEmpty else { fatalError("not empty") }
    print("ok primary=\(value.primary.rawValue) also=empty")
}
