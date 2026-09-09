CREATE TABLE trips (
  id SERIAL PRIMARY KEY,
  city TEXT NOT NULL,
  minutes INT NOT NULL,
  fare NUMERIC(6,2) NOT NULL
);

INSERT INTO trips (city, minutes, fare) VALUES
('Chicago', 14, 15.75),
('Chicago', 23, 22.40),
('Seattle', 8, 9.60),
('Seattle', 30, 31.85),
('Austin', 13, 14.10),
('Austin', 25, 26.95);