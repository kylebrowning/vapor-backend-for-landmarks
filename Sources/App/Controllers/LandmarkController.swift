import Fluent
import Vapor

struct LandmarkController: RouteCollection {
    func boot(routes: RoutesBuilder) throws {
        let landmarks = routes.grouped("landmarks")

        landmarks.get(use: index)
        landmarks.get(":id", use: show)
        landmarks.post(use: create)
        landmarks.put(":id", use: update)
        landmarks.delete(":id", use: delete)

        landmarks.get("featured", use: featured)
        landmarks.get("category", ":category", use: byCategory)
    }

    @Sendable
    func index(req: Request) async throws -> [LandmarkResponse] {
        let landmarks = try await LandmarkModel.query(on: req.db).all()
        return landmarks.map { $0.toResponse() }
    }

    @Sendable
    func show(req: Request) async throws -> LandmarkResponse {
        guard let landmark = try await LandmarkModel.find(req.parameters.get("id"), on: req.db) else {
            throw Abort(.notFound, reason: "Landmark not found")
        }
        return landmark.toResponse()
    }

    @Sendable
    func create(req: Request) async throws -> LandmarkResponse {
        try CreateLandmarkRequest.validate(content: req)
        let input = try req.content.decode(CreateLandmarkRequest.self)
        let model = input.toModel()
        try await model.save(on: req.db)
        return model.toResponse()
    }

    @Sendable
    func update(req: Request) async throws -> LandmarkResponse {
        guard let landmark = try await LandmarkModel.find(req.parameters.get("id"), on: req.db) else {
            throw Abort(.notFound, reason: "Landmark not found")
        }

        let input = try req.content.decode(CreateLandmarkRequest.self)
        landmark.name = input.name
        landmark.location = input.location
        landmark.description = input.description
        landmark.imageName = input.imageName
        landmark.isFeatured = input.isFeatured
        landmark.category = LandmarkCategory(rawValue: input.category) ?? landmark.category

        try await landmark.save(on: req.db)
        return landmark.toResponse()
    }

    @Sendable
    func delete(req: Request) async throws -> HTTPStatus {
        guard let landmark = try await LandmarkModel.find(req.parameters.get("id"), on: req.db) else {
            throw Abort(.notFound, reason: "Landmark not found")
        }
        try await landmark.delete(on: req.db)
        return .noContent
    }

    @Sendable
    func featured(req: Request) async throws -> [LandmarkResponse] {
        let landmarks = try await LandmarkModel.query(on: req.db)
            .filter(\.$isFeatured == true)
            .all()
        return landmarks.map { $0.toResponse() }
    }

    @Sendable
    func byCategory(req: Request) async throws -> [LandmarkResponse] {
        guard let categoryString = req.parameters.get("category"),
              let category = LandmarkCategory(rawValue: categoryString) else {
            throw Abort(.badRequest, reason: "Invalid category")
        }

        let landmarks = try await LandmarkModel.query(on: req.db)
            .filter(\.$category == category)
            .all()
        return landmarks.map { $0.toResponse() }
    }
}
