import Fluent
import Vapor

func routes(_ app: Application) throws {
    app.get { req async throws in
        try await req.view.render("index", ["title": "Hello Vapor!"])
    }

    app.get("hello") { req async -> String in
        "Hello, world!"
    }
    
    // Post
    app.post("api", "acronyms") { req -> EventLoopFuture<Acronym> in
      let acronym = try req.content.decode(Acronym.self)
      return acronym.save(on: req.db).map {
        acronym
      }
    }
   
    // Get
    app.get("api", "acronyms") {
      req -> EventLoopFuture<[Acronym]> in
      // 2
      Acronym.query(on: req.db).all()
    }
    
    // Get by Id
    app.get("api", "acronyms", ":acronymID") {
      req -> EventLoopFuture<Acronym> in
      // 2
      Acronym.find(req.parameters.get("acronymID"), on: req.db)
        // 3
        .unwrap(or: Abort(.notFound))
    }
    
    // update by Id
    app.put("api", "acronyms", ":acronymID") {
      req -> EventLoopFuture<Acronym> in
      // 2
      let updatedAcronym = try req.content.decode(Acronym.self)
      return Acronym.find(
          req.parameters.get("acronymID"),
          on: req.db)
        .unwrap(or: Abort(.notFound)).flatMap { acronym in
          acronym.short = updatedAcronym.short
          acronym.long = updatedAcronym.long
          return acronym.save(on: req.db).map {
            acronym
          }
      }
    }
    
    // Delete
    app.delete("api", "acronyms", ":acronymID") {
      req -> EventLoopFuture<HTTPStatus> in
      Acronym.find(req.parameters.get("acronymID"), on: req.db)
        .unwrap(or: Abort(.notFound))
        .flatMap { acronym in
          acronym.delete(on: req.db)
            .transform(to: .noContent)
      }
    }
    
    // Search
    app.get("api", "acronyms", "search") {
      req -> EventLoopFuture<[Acronym]> in

      guard let searchTerm =
        req.query[String.self, at: "term"] else {
        throw Abort(.badRequest)
      }
        // single "short" term
//      return Acronym.query(on: req.db)
//        .filter(\.$short == searchTerm)
//        .all()
        
        // filter group
        return Acronym.query(on: req.db).group(.or) { or in
            or.filter(\.$short == searchTerm)
            or.filter(\.$long == searchTerm)
        }.all()
    }
    
    //First
    app.get("api", "acronyms", "first") {
      req -> EventLoopFuture<Acronym> in
      
      Acronym.query(on: req.db)
        .first()
        .unwrap(or: Abort(.notFound))
    }
    
    // Sorted
    // 1
    app.get("api", "acronyms", "sorted") {
      req -> EventLoopFuture<[Acronym]> in
      
      Acronym.query(on: req.db)
        .sort(\.$short, .ascending)
        .all()
    }

}
