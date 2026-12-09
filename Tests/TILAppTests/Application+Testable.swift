//
//  Application+Testable.swift
//  TILApp
//
//  Created by Tim Mitra on 2026-12-09.
//


import XCTVapor
import TILApp

extension Application {
  static func testable() throws -> Application {
    let app = Application(.testing)
    try configure(app)
    
    try app.autoRevert().wait()
    try app.autoMigrate().wait()

    return app
  }
}
