CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- Перечисления (ENUM)
CREATE TYPE user_role AS ENUM ('USER', 'MODERATOR');
CREATE TYPE user_status AS ENUM ('ACTIVE', 'DELETED');
CREATE TYPE event_status AS ENUM ('DRAFT', 'PUBLISHED');
CREATE TYPE participation_status AS ENUM ('REGISTERED', 'CANCELED');

-- Пользователи
CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    email VARCHAR(255) NOT NULL,
    password_hash TEXT NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    avatar_url TEXT,
    role user_role NOT NULL DEFAULT 'USER',
    status user_status NOT NULL DEFAULT 'ACTIVE',
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    deleted_at TIMESTAMPTZ
);

-- Уникальность email без учёта регистра
CREATE UNIQUE INDEX uq_users_email_lower ON users (LOWER(email));

-- Локации (отдельная таблица с полями для поиска и карты)
CREATE TABLE locations (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    title VARCHAR(255),
    city VARCHAR(120) NOT NULL,
    street VARCHAR(255),
    house_number VARCHAR(30)
);

-- Индекс для быстрого поиска мероприятий по городу 
CREATE INDEX idx_locations_city ON locations (LOWER(city));

-- Справочник фич (features)
CREATE TABLE features (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(100) NOT NULL UNIQUE,
    slug VARCHAR(100) NOT NULL UNIQUE
);

-- События
CREATE TABLE events (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    organizer_id UUID NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
    location_id UUID REFERENCES locations(id) ON DELETE SET NULL,
    title VARCHAR(255) NOT NULL,
    title_font VARCHAR(100),
    start_at TIMESTAMPTZ NOT NULL,
    end_at TIMESTAMPTZ NOT NULL,
    price DECIMAL(10, 2),
    description TEXT,
    capacity INTEGER,
    audio_url TEXT,
    topic VARCHAR(120),
    status event_status NOT NULL DEFAULT 'DRAFT',
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    deleted_at TIMESTAMPTZ,

    CONSTRAINT chk_events_dates CHECK (end_at > start_at),
    CONSTRAINT chk_events_capacity CHECK (capacity IS NULL OR capacity > 0),
    CONSTRAINT chk_events_price CHECK (price IS NULL OR price >= 0)
);

CREATE INDEX idx_events_organizer_id ON events (organizer_id);
CREATE INDEX idx_events_location_id ON events (location_id);
CREATE INDEX idx_events_start_at ON events (start_at);
CREATE INDEX idx_events_status ON events (status);

-- Связь событий и фич (многие-ко-многим)
CREATE TABLE event_features (
    event_id UUID NOT NULL REFERENCES events(id) ON DELETE CASCADE,
    feature_id UUID NOT NULL REFERENCES features(id) ON DELETE RESTRICT,
    PRIMARY KEY (event_id, feature_id)
);

CREATE INDEX idx_event_features_feature_id ON event_features (feature_id);

-- Галерея изображений события
CREATE TABLE event_gallery_images (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    event_id UUID NOT NULL REFERENCES events(id) ON DELETE CASCADE,
    image_url TEXT NOT NULL,
    position INTEGER NOT NULL DEFAULT 0,
    is_cover BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_event_gallery_images_event_id ON event_gallery_images (event_id);

-- Участие пользователей в событиях
CREATE TABLE event_participations (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    event_id UUID NOT NULL REFERENCES events(id) ON DELETE CASCADE,
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    status participation_status NOT NULL DEFAULT 'REGISTERED',
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT uq_event_participation_event_user UNIQUE (event_id, user_id)
);

CREATE INDEX idx_event_participations_user_id ON event_participations (user_id);