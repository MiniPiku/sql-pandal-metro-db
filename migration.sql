ALTER TABLE pandals ADD COLUMN metro_id NUMERIC(10);

UPDATE pandals
SET metro_id = metro_station.metro_id
FROM metro_station
WHERE pandals.metro_name = metro_station.metro_name;

ALTER TABLE pandals DROP COLUMN metro_name;

ALTER TABLE pandals
ADD CONSTRAINT fk_pandals_metro
FOREIGN KEY (metro_id)
REFERENCES metro_station(metro_id);