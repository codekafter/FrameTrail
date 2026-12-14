CREATE TABLE IF NOT EXISTS watchlist (
    id SERIAL PRIMARY KEY,
    user_email VARCHAR(255) NOT NULL,
    movie_id INTEGER NOT NULL,
    movie_title VARCHAR(255) NOT NULL,
    city VARCHAR(120),
    status VARCHAR(30) NOT NULL DEFAULT 'to_watch' CHECK (status IN ('to_watch', 'watched')),
    added_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (user_email, movie_id)
);

CREATE TABLE IF NOT EXISTS saved_trails (
    id SERIAL PRIMARY KEY,
    user_email VARCHAR(255) NOT NULL,
    trail_name VARCHAR(255) NOT NULL,
    movie_id INTEGER NOT NULL,
    movie_title VARCHAR(255) NOT NULL,
    city VARCHAR(120) NOT NULL,
    stops_json JSONB NOT NULL,
    google_maps_url TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS reviews (
    id SERIAL PRIMARY KEY,
    user_email VARCHAR(255) NOT NULL,
    target_type VARCHAR(20) NOT NULL CHECK (target_type IN ('movie', 'trail')),
    target_id INTEGER NOT NULL,
    target_title VARCHAR(255) NOT NULL,
    rating SMALLINT NOT NULL CHECK (rating BETWEEN 1 AND 5),
    comment TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_watchlist_user ON watchlist(user_email);
CREATE INDEX IF NOT EXISTS idx_saved_trails_user ON saved_trails(user_email);
CREATE INDEX IF NOT EXISTS idx_reviews_target ON reviews(target_type, target_id);

-- Initial seed data (runs automatically on first container startup)
INSERT INTO watchlist (user_email, movie_id, movie_title, city, status)
VALUES
    ('demo@frametrail.app', 1, 'Before Sunrise', 'Vienna', 'to_watch'),
    ('demo@frametrail.app', 2, 'Amélie', 'Paris', 'watched')
ON CONFLICT (user_email, movie_id) DO NOTHING;

INSERT INTO saved_trails (user_email, trail_name, movie_id, movie_title, city, stops_json, google_maps_url)
VALUES (
    'demo@frametrail.app',
    'Vienna Evening Trail',
    1,
    'Before Sunrise',
    'Vienna',
    '[{"stopOrder":1,"placeName":"Zollamtssteg Bridge","lat":48.2096,"lng":16.3845},{"stopOrder":2,"placeName":"Wiener Riesenrad","lat":48.2166,"lng":16.3959}]'::jsonb,
    'https://www.google.com/maps/dir/?api=1&origin=48.2096%2C16.3845&destination=48.2166%2C16.3959&travelmode=walking'
);

INSERT INTO reviews (user_email, target_type, target_id, target_title, rating, comment)
VALUES
    ('demo@frametrail.app', 'movie', 1, 'Before Sunrise', 5, 'Iconic Vienna trail spots from start to finish.'),
    ('demo@frametrail.app', 'trail', 1, 'Vienna Evening Trail', 5, 'Super smooth route across the stops.');
