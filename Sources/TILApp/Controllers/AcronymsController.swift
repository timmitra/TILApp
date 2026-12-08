//
//  AcronymsController.swift
//  TILApp
//
//  Created by Tim Mitra on 2026-12-08.
//


import Vapor
import Fluent

struct AcronymsController: RouteCollection {
    func boot(routes: RoutesBuilder) throws {
        // Register the route
        routes.get("api", "acronyms", use: getAllHandler)
    }
    
    // route
    func getAllHandler(_ req: Request)
        -> EventLoopFuture<[Acronym]> {
      Acronym.query(on: req.db).all()
    }
}
