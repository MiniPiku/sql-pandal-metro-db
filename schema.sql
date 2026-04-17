CREATE TABLE metro_station (
    metro_id BIGSERIAL PRIMARY KEY,
    metro_lat DOUBLE PRECISION,
    metro_lon DOUBLE PRECISION,
    metro_name TEXT,
    metro_station_code VARCHAR(50),
    metro_line TEXT
);

CREATE TABLE pandals (
    pandal_id UUID PRIMARY KEY,
    latitude DOUBLE PRECISION,
    longitude DOUBLE PRECISION,
    zone VARCHAR(20),
    city VARCHAR(100),
    name TEXT,
    address TEXT,
    search_score DOUBLE PRECISION,
    metro_distance DOUBLE PRECISION,
    metro_distance_unit VARCHAR(20),
    metro_id BIGINT,
    CONSTRAINT fk_pandals_metro
    FOREIGN KEY (metro_id)
    REFERENCES metro_station(metro_id)
);