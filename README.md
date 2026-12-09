# TILApp

💧 A "Today I Learned" REST API built with [Vapor](https://vapor.codes) and Fluent. It stores acronyms and the users who created them.

## Requirements

- Swift 6.3 toolchain (see `Package.swift`)
- macOS 13 or later
- Xcode, if you want to run from the IDE

## Getting Started

Build, run and test with the Swift Package Manager from the root of the project:

```bash
swift build
swift run
swift test
```

The server listens on `http://localhost:8080`.

### Running from Xcode

TILApp is a Swift package, so there is no `.xcodeproj`. Xcode builds a `TILApp` scheme from `Package.swift`.

Set the scheme's working directory to the project folder:

1. Product → Scheme → Edit Scheme… → Run → Options
2. Tick **Use custom working directory**
3. Choose the root of this project

Without this, Xcode runs the server from its DerivedData build folder and `db.sqlite` is created there instead of in the project.

The scheme lives in `.swiftpm/`, which is git-ignored. You need to repeat this step on a fresh clone, and if Xcode ever regenerates the scheme.

## Database

The app currently uses **SQLite**. `configure.swift` opens `db.sqlite` in the working directory, and `autoMigrate()` creates the tables on launch.

- Fluent records which migrations have run. Editing a migration that has already run does **not** change an existing table. During development, stop the app and delete `db.sqlite` to rebuild from the current migrations. This deletes all data.
- `db.sqlite` is git-ignored.

`FluentPostgresDriver` is a dependency and `docker-compose.yml` defines a Postgres service, but the app does not use Postgres yet.

## API

All request and response bodies are JSON. Send `Content-Type: application/json`.

### Users

| Method | Path | Description |
|--------|------|-------------|
| POST | `/api/users` | Create a user |
| GET | `/api/users` | List all users |
| GET | `/api/users/:userID` | Get one user |

Create body:

```json
{
    "name": "Tim",
    "username": "timmitra"
}
```

### Acronyms

| Method | Path | Description |
|--------|------|-------------|
| POST | `/api/acronyms` | Create an acronym |
| GET | `/api/acronyms/:acronymID` | Get one acronym |
| PUT | `/api/acronyms/:acronymID` | Update an acronym |
| DELETE | `/api/acronyms/:acronymID` | Delete an acronym (204 No Content) |
| GET | `/api/acronyms/search?term=OMG` | Find acronyms whose short or long form equals the term |
| GET | `/api/acronyms/first` | Get the first acronym |
| GET | `/api/acronyms/sorted` | List acronyms sorted by short form |

Create body. `userID` must be the id of an existing user:

```json
{
    "short": "IKR",
    "long": "I know right",
    "userID": "555F78AE-45BC-4629-B109-2E311B390DFE"
}
```

Update needs a full body (`short`, `long` and `userID`). Only `short` and `long` are changed.

## Project layout

| Folder | Contents |
|--------|----------|
| `Sources/TILApp/Models` | Fluent models (`Acronym`, `User`) |
| `Sources/TILApp/Migrations` | Table creation migrations |
| `Sources/TILApp/Controllers` | Route collections |
| `Sources/TILApp/configure.swift` | Database, migrations and app setup |
| `Sources/TILApp/routes.swift` | Registers the controllers |
| `Tests/TILAppTests` | Tests (Swift Testing, `VaporTesting`) |

## Docker

The `Dockerfile` and `docker-compose.yml` are the stock Vapor template. On this machine Docker runs through Colima, so run `colima start` before any `docker` command.

To start a standalone Postgres container:

```bash
docker run --name postgres -e POSTGRES_DB=vapor_database \
  -e POSTGRES_USER=vapor_username \
  -e POSTGRES_PASSWORD=vapor_password \
  -p 5432:5432 -d postgres
```

This container has no volume, so removing it deletes its data.

## See more

- [Vapor Website](https://vapor.codes)
- [Vapor Documentation](https://docs.vapor.codes)
- [Vapor GitHub](https://github.com/vapor)
- [Vapor Community maintained packages](https://github.com/vapor-community)
