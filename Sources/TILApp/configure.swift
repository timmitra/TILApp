import NIOSSL
import Fluent
import FluentPostgresDriver
import FluentSQLiteDriver
import Leaf
import Vapor

/// configures your application
// configures your application
public func configure(_ app: Application) throws {
    //app.databases.use(.sqlite(.memory), as: .sqlite)
    app.databases.use(.sqlite(.file("db.sqlite")), as: .sqlite)
    
    
    app.migrations.add(CreateUser())
    app.migrations.add(CreateAcronym())
    app.migrations.add(CreateCategory())
    app.migrations.add(CreateAcronymCategoryPivot())
    
    app.logger.logLevel = .debug
    
    try app.autoMigrate().wait()
    
    // register routes
    try routes(app)
}
