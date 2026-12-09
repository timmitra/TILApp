//
//  CreateUser.swift
//  TILApp
//
//  Created by Tim Mitra on 2026-12-09.
//


import Fluent

struct CreateUser: Migration {
    
    func prepare(on database: Database) -> EventLoopFuture<Void> {
        
        database.schema("users")
        
            .id()
            .field("name", .string, .required)
            .field("username", .string, .required)
        
            .create()
    }
    
    func revert(on database: Database) -> EventLoopFuture<Void> {
        database.schema("users").delete()
    }
}
