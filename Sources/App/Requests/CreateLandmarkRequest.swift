import Vapor

struct CreateLandmarkRequest: Content, Validatable {
    var name: String
    var location: String
    var description: String
    var imageName: String
    var isFeatured: Bool
    var category: String

    static func validations(_ validations: inout Validations) {
        validations.add("name", as: String.self, is: !.empty)
        validations.add("location", as: String.self, is: !.empty)
        validations.add("category", as: String.self, is: .in("mountains", "lakes", "bridges"))
    }

    func toModel() -> LandmarkModel {
        LandmarkModel(
            name: name,
            location: location,
            description: description,
            imageName: imageName,
            isFeatured: isFeatured,
            category: LandmarkCategory(rawValue: category) ?? .mountains
        )
    }
}
