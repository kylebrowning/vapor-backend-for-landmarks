import Fluent
import Vapor

final class LandmarkModel: Model, @unchecked Sendable {
    static let schema = "landmarks"

    @ID(key: .id)
    var id: UUID?

    @Field(key: "name")
    var name: String

    @Field(key: "location")
    var location: String

    @Field(key: "description")
    var description: String

    @Field(key: "image_name")
    var imageName: String

    @Field(key: "is_featured")
    var isFeatured: Bool

    @Enum(key: "category")
    var category: LandmarkCategory

    init() { }

    init(
        id: UUID? = nil,
        name: String,
        location: String,
        description: String,
        imageName: String,
        isFeatured: Bool,
        category: LandmarkCategory
    ) {
        self.id = id
        self.name = name
        self.location = location
        self.description = description
        self.imageName = imageName
        self.isFeatured = isFeatured
        self.category = category
    }
}

extension LandmarkModel {
    func toResponse() -> LandmarkResponse {
        LandmarkResponse(from: self)
    }
}
