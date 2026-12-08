# Celesta — Backend

Backend service for the Celesta event management platform.

## Technology Stack

- Java 21
- Spring Boot 4.1.2
- Gradle 9.9.1
- PostgreSQL 18
- Spring Data JPA
- Hibernate
- Spring Security
- Flyway
- Docker Compose

## Prerequisites

- JDK 21
- Docker Desktop or Docker Engine with Docker Compose
- Git

Gradle is provided through the Gradle Wrapper. A separate Gradle installation is not required.

## Getting Started

### 1. Clone the repository

```bash
git clone -b backend https://github.com/Lerchiks/celestadotcom.git
cd celestadotcom
```

### 2. Start PostgreSQL

Make sure Docker is running.

```bash
docker compose up -d
```

Check the container status:

```bash
docker compose ps
```

Wait until the database container becomes healthy.

### 3. Database Configuration

| Parameter | Value |
|---|---|
| Host | localhost |
| Port | 5433 |
| Database | celesta |
| Username | celesta |
| Password | celesta_dev_only |

These credentials are intended for local development only.

Each developer runs an independent PostgreSQL instance. Database data is persisted in the Docker volume `postgres_data`.

### 4. Start the Backend

Windows:

```powershell
.\gradlew.bat bootRun
```

Linux / macOS:

```bash
./gradlew bootRun
```

The backend starts on port 8080 by default.

If port 8080 is already in use, specify another port:

```powershell
.\gradlew.bat bootRun --args="--server.port=8081"
```

## Database Migrations

Flyway automatically applies database migrations when the Spring Boot application starts.

Migration files are located in:

```text
src/main/resources/db/migration/
```

The initial migration is:

```text
V1__initial_schema.sql
```

The database contains the following application tables:

- users
- events
- locations
- features
- event_features
- event_gallery_images
- event_participations

Flyway also maintains the `flyway_schema_history` table.

Do not modify migrations that have already been applied. Create a new versioned migration for subsequent database changes.

## Database Verification

List database tables:

```bash
docker compose exec db psql -U celesta -d celesta -P pager=off -c "\dt"
```

Check migration history:

```bash
docker compose exec db psql -U celesta -d celesta -c "SELECT version, description, success FROM flyway_schema_history;"
```

## Running Tests

Start PostgreSQL before running tests.

Windows:

```powershell
.\gradlew.bat test
```

Linux / macOS:

```bash
./gradlew test
```

## Environment Variables

The default database configuration can be overridden using:

- `DB_URL`
- `DB_USERNAME`
- `DB_PASSWORD`

## Stopping PostgreSQL

```bash
docker compose down
```

Database data is preserved.

## Resetting the Local Database

**Warning: the following command permanently deletes local database data.**

```bash
docker compose down -v
docker compose up -d
```

Restart the backend to recreate the database schema using Flyway.