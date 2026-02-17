-- =============== DROP ===============
DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS tickets;
DROP TABLE IF EXISTS sessions;
DROP TABLE IF EXISTS halls;
DROP TABLE IF EXISTS movies;
DROP TABLE IF EXISTS viewers;

-- =============== TABLES ===============
CREATE TABLE viewers (
  id           INT PRIMARY KEY,
  full_name    TEXT NOT NULL,
  birth_year   INT NOT NULL,
  city         TEXT NOT NULL
);

CREATE TABLE movies (
  id            INT PRIMARY KEY,
  title         TEXT NOT NULL,
  genre         TEXT NOT NULL,
  duration_min  INT NOT NULL,
  age_rating    INT NOT NULL   -- 0, 6, 12, 16, 18
);

CREATE TABLE halls (
  id        INT PRIMARY KEY,
  name      TEXT NOT NULL,
  capacity  INT NOT NULL
);

CREATE TABLE sessions (
  id          INT PRIMARY KEY,
  movie_id    INT NOT NULL REFERENCES movies(id),
  hall_id     INT NOT NULL REFERENCES halls(id),
  start_ts    TIMESTAMP NOT NULL,
  base_price  INT NOT NULL
);

-- status: paid / reserved / refunded
CREATE TABLE tickets (
  id            INT PRIMARY KEY,
  session_id    INT NOT NULL REFERENCES sessions(id),
  viewer_id     INT NOT NULL REFERENCES viewers(id),
  seat_row      INT NOT NULL,
  seat_no       INT NOT NULL,
  price_paid    INT NOT NULL,
  purchased_at  TIMESTAMP NOT NULL,
  status        TEXT NOT NULL CHECK (status IN ('paid','reserved','refunded'))
);

CREATE TABLE reviews (
  id          INT PRIMARY KEY,
  viewer_id   INT NOT NULL REFERENCES viewers(id),
  movie_id    INT NOT NULL REFERENCES movies(id),
  rating      INT NOT NULL CHECK (rating BETWEEN 1 AND 10),
  review_date DATE NOT NULL
);

-- =============== DATA ===============
INSERT INTO viewers (id, full_name, birth_year, city) VALUES
(1,'Aruzhan K.',2006,'Almaty'),
(2,'Dana S.',2004,'Almaty'),
(3,'Mansur T.',2003,'Astana'),
(4,'Ali N.',2005,'Shymkent'),
(5,'Saniya R.',2007,'Almaty'),
(6,'Valeriy P.',2002,'Karaganda'),
(7,'Diana M.',2006,'Astana'),
(8,'Ratmir A.',2004,'Almaty'),
(9,'Amir Z.',2008,'Shymkent'),
(10,'Beibit O.',2001,'Almaty');

INSERT INTO movies (id, title, genre, duration_min, age_rating) VALUES
(1,'Neon Steppe','Sci-Fi',128,16),
(2,'Coffee in Rain','Drama',102,12),
(3,'Laughing Code','Comedy',95,6),
(4,'Silent Glacier','Thriller',110,16),
(5,'Kids of Tomorrow','Animation',88,0),
(6,'Red Line','Action',123,18),
(7,'Old City Tales','Drama',140,12);

INSERT INTO halls (id, name, capacity) VALUES
(1,'Hall A',80),
(2,'Hall B',60),
(3,'VIP',30);

-- Sessions (February 2026)
INSERT INTO sessions (id, movie_id, hall_id, start_ts, base_price) VALUES
(1, 1, 1, '2026-02-17 18:00', 2500),
(2, 2, 2, '2026-02-17 19:30', 2000),
(3, 3, 1, '2026-02-18 16:00', 1800),
(4, 4, 2, '2026-02-18 21:00', 2300),
(5, 5, 1, '2026-02-19 12:00', 1500),
(6, 6, 3, '2026-02-19 20:00', 3500),
(7, 7, 2, '2026-02-20 18:30', 2100),
(8, 1, 3, '2026-02-20 22:00', 3200);

-- Tickets (mix of paid/reserved/refunded)
INSERT INTO tickets (id, session_id, viewer_id, seat_row, seat_no, price_paid, purchased_at, status) VALUES
(1, 1, 2, 3, 10, 2500, '2026-02-16 12:10', 'paid'),
(2, 1, 1, 3, 11, 2500, '2026-02-16 12:12', 'paid'),
(3, 1, 8, 4,  1, 2200, '2026-02-16 14:40', 'paid'),
(4, 1, 5, 4,  2, 2200, '2026-02-16 14:41', 'refunded'),

(5, 2, 3, 2,  5, 2000, '2026-02-17 10:01', 'paid'),
(6, 2, 7, 2,  6, 2000, '2026-02-17 10:02', 'paid'),
(7, 2, 6, 1,  1, 1800, '2026-02-17 11:15', 'reserved'),

(8, 3, 4, 5,  8, 1800, '2026-02-17 09:20', 'paid'),
(9, 3, 9, 5,  9, 1500, '2026-02-17 09:25', 'paid'),

(10, 4, 10, 6, 12, 2300, '2026-02-18 12:00', 'paid'),
(11, 4, 6,  6, 13, 2300, '2026-02-18 12:01', 'paid'),
(12, 4, 2,  6, 14, 2000, '2026-02-18 12:02', 'refunded'),

(13, 5, 1,  1,  2, 1500, '2026-02-18 17:00', 'paid'),
(14, 5, 5,  1,  3, 1500, '2026-02-18 17:01', 'paid'),
(15, 5, 9,  1,  4, 1500, '2026-02-18 17:02', 'reserved'),

(16, 6, 6,  2,  2, 3500, '2026-02-19 10:10', 'paid'),
(17, 6, 8,  2,  3, 3500, '2026-02-19 10:11', 'paid'),

(18, 7, 3,  3,  7, 2100, '2026-02-19 09:00', 'paid'),
(19, 7, 7,  3,  8, 2100, '2026-02-19 09:01', 'paid'),

(20, 8, 10, 1,  1, 3200, '2026-02-20 13:30', 'paid');

INSERT INTO reviews (id, viewer_id, movie_id, rating, review_date) VALUES
(1, 2, 1, 9, '2026-02-17'),
(2, 1, 1, 8, '2026-02-17'),
(3, 8, 1, 7, '2026-02-17'),
(4, 3, 2, 6, '2026-02-18'),
(5, 7, 2, 8, '2026-02-18'),
(6, 4, 3, 9, '2026-02-18'),
(7, 9, 3, 7, '2026-02-18'),
(8, 10,4, 8, '2026-02-19'),
(9, 6, 4, 9, '2026-02-19'),
(10,6, 6, 6, '2026-02-20');
--task1--
-- SELECT s.id AS session_id, s.start_ts, h.name AS hall_name, m.title, m.genre, s.base_price
-- FROM sessions s
-- JOIN halls h ON s.hall_id = h.id
-- JOIN movies m ON s.movie_id = m.id;
--task2-- 
-- SELECT m.id, m.title, COUNT(s.id) AS sessions_count
-- FROM movies m
-- LEFT JOIN sessions s ON m.id = s.movie_id
-- GROUP BY m.id, m.title;
--task3--
-- SELECT h.id, h.name, COUNT(s.id) AS sessions_count
-- FROM halls h
-- LEFT JOIN sessions s ON h.id = s.hall_id 
-- GROUP BY h.id, h.name;
--task4--
-- SELECT v.id, v.full_name, 
-- COUNT(CASE WHEN t.status = 'paid' THEN 1 END) AS paid_tickets_count
-- FROM viewers v
-- LEFT JOIN tickets t ON v.id = t.viewer_id
-- GROUP BY v.id, v.full_name;
--task5--
-- SELECT session_id,
-- COUNT(CASE WHEN status = 'paid' THEN 1 END) AS paid_count,
-- COUNT(CASE WHEN status = 'reserved' THEN 1 END) AS reserved_count,
-- COUNT(CASE WHEN status = 'refunded' THEN 1 END) AS refunded_count
-- FROM tickets 
-- GROUP BY session_id;
--task6--
-- SELECT s.id, s.start_ts, m.title
-- FROM sessions s 
-- JOIN movies m ON s.movie_id = m.id
-- LEFT JOIN tickets t ON s.id = t.session_id
-- GROUP BY s.id, s.start_ts, m.title 
-- HAVING COUNT(CASE WHEN t.status = 'paid' THEN 1 END) = 0;
--task7--
-- SELECT s.id, s.start_ts, SUM(t.price_paid) AS revenue
-- FROM sessions s 
-- JOIN tickets t ON s.id = t.session_id 
-- WHERE t.status = 'paid'
-- GROUP BY s.id, s.start_ts;
--task8--
-- SELECT 
-- CASE WHEN s.id IS NULL THEN 'ticket_without_session' ELSE 'session_without_tickets' END AS kind,
-- COALESCE(s.id, t.id) AS id,
-- COALESCE(m.title, t.status) AS info
-- FROM sessions s 
-- LEFT OUTER JOIN tickets t ON s.id = t.session_id
-- LEFT JOIN movies m ON s.movie_id = m.id
-- WHERE s.id IS NULL OR t.id IS NULL;
--task9--
-- SELECT m.id, m.title, AVG(r.rating) AS avg_rating
-- FROM movies m
-- LEFT JOIN reviews r ON m.id = r.movie_id
-- GROUP BY m.id, m.title;
--task10--
-- SELECT DISTINCT ON (v.id) 
-- v.id, v.full_name, t.purchased_at, t.session_id
-- FROM viewers v
-- JOIN tickets t ON v.id = t.viewer_id
-- WHERE v.city = 'Almaty' AND t.status = 'paid'
-- ORDER BY v.id, t.purchased_at DESC;
--task11--
-- SELECT m.title, SUM(t.price_paid) AS revenue 
-- FROM movies m 
-- JOIN sessions s ON m.id = s.movie_id 
-- JOIN tickets t ON s.id = t.session_id 
-- WHERE t.status = 'paid'
-- GROUP BY m.title 
-- ORDER BY revenue DESC LIMIT 3;
--task12--
-- SELECT m.title, COUNT(t.id) AS paid_count
-- FROM movies m
-- JOIN sessions s ON m.id = s.movie_id
-- JOIN tickets t ON s.id = t.session_id
-- WHERE t.status = 'paid'
-- GROUP BY m.title
-- ORDER BY paid_count DESC LIMIT 3;
--task13--
-- SELECT m.title, AVG(r.rating) AS avg_rating, COUNT(r.id) AS reviews_count
-- FROM movies m
-- JOIN reviews r ON m.id = r.movie_id
-- GROUP BY m.title
-- HAVING AVG(r.rating) >= 8 AND COUNT(r.id) >=2;
--task14--
-- SELECT h.name, COUNT(t.id) AS paid_count
-- FROM halls h
-- JOIN sessions s ON h.id = s.hall_id
-- JOIN tickets t ON s.id = t.session_id
-- WHERE t.status = 'paid'
-- GROUP BY h.name
-- HAVING COUNT(t.id) >= 4;
--task15--
-- SELECT v.city, COUNT(t.id) AS paid_tickets_count, SUM(t.price_paid) AS revenue
-- FROM viewers v
-- JOIN tickets t ON v.id = t.viewer_id
-- WHERE t.status = 'paid'
-- GROUP BY v.city;
--task16--
-- SELECT session_id, SUM(price_paid) AS revenue, 
-- (SELECT AVG(total) FROM (SELECT SUM(price_paid) AS total FROM tickets WHERE status = 'paid' GROUP BY session_id) AS sub) AS avg_revenue_all_sessions
-- FROM tickets
-- WHERE status = 'paid'
-- GROUP BY session_id
-- HAVING SUM(price_paid) > (SELECT AVG(total) FROM (SELECT SUM(price_paid) AS total FROM tickets WHERE status = 'paid' GROUP BY session_id) AS sub);
--task17--
-- SELECT genre, COUNT(id) AS movies_count, AVG(duration_min) AS avg_duration, MAX(age_rating) AS max_age_rating
-- FROM movies 
-- GROUP BY genre;
--task18--
-- SELECT title, duration_min, (SELECT AVG (duration_min)FROM movies) AS avg_duration_all
-- FROM movies
-- WHERE duration_min > (SELECT AVG(duration_min)FROM movies);
--task19--
