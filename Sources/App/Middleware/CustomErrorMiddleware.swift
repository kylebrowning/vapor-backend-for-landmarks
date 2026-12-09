import Vapor

struct ErrorResponse: Content {
    let error: Bool
    let reason: String
    let code: UInt
}

struct CustomErrorMiddleware: AsyncMiddleware {
    func respond(to request: Request, chainingTo next: AsyncResponder) async throws -> Response {
        do {
            return try await next.respond(to: request)
        } catch let abort as any AbortError {
            let body = ErrorResponse(
                error: true,
                reason: abort.reason,
                code: abort.status.code
            )
            let response = Response(status: abort.status)
            try response.content.encode(body)
            return response
        } catch {
            let body = ErrorResponse(
                error: true,
                reason: "Internal server error",
                code: 500
            )
            let response = Response(status: .internalServerError)
            try response.content.encode(body)
            return response
        }
    }
}
