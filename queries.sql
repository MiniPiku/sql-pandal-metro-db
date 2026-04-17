SELECT * FROM pandals WHERE metro_id = 1;

SELECT p.name, m.metro_name
FROM pandals p
JOIN metro_station m ON p.metro_id = m.metro_id;