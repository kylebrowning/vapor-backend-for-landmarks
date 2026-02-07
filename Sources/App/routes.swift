import Fluent
import Vapor

func routes(_ app: Application) throws {
    app.get { req async in
        "Landmarks API is running."
    }

    try app.register(collection: LandmarkController())
}
