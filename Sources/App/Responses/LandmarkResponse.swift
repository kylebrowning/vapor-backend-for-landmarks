import Vapor

struct LandmarkResponse: Content {
    var id: UUID?
    var name: String
    var location: String
    var description: String
    var imageName: String
    var isFeatured: Bool
    var category: String

    init(from model: LandmarkModel) {
        self.id = model.id
        self.name = model.name
        self.location = model.location
        self.description = model.description
        self.imageName = model.imageName
        self.isFeatured = model.isFeatured
        self.category = model.category.rawValue
    }
}
