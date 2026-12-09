//
//  Models+Testable.swift
//  TILApp
//
//  Created by Tim Mitra on 2026-12-09.
//


@testable import TILApp
import Fluent

extension User {
  static func create(
    name: String = "Luke",
    username: String = "lukes",
    on database: Database
  ) throws -> User {
    let user = User(name: name, username: username)
    try user.save(on: database).wait()
    return user
  }
}
