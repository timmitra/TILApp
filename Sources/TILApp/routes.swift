import Fluent
import Vapor

func routes(_ app: Application) throws {
    app.get { req async throws in
        try await req.view.render("index", ["title": "Hello Vapor!"])
    }

    app.get("hello") { req async -> String in
        "Hello, world!"
    }
    
    app.post("api", "acronyms") { req -> EventLoopFuture<Acronym> in
      let acronym = try req.content.decode(Acronym.self)
      return acronym.save(on: req.db).map {
        acronym
      }
    }
    
    app.get("api", "acronyms") {
      req -> EventLoopFuture<[Acronym]> in
      // 2
      Acronym.query(on: req.db).all()
    }
}
