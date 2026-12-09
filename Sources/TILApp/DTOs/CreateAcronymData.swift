import Vapor

/// Request body for creating or updating an acronym.
struct CreateAcronymData: Content {
    let short: String
    let long: String
    let userID: UUID
}
