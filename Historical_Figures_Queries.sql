SELECT * FROM Scientists WHERE country_of_birth = 'France';
SELECT s.name
FROM Scientists s
JOIN Scientist_Fields sf ON s.scientist_id = sf.scientist_id
JOIN Fields f ON sf.field_id = f.field_id
WHERE f.field_name LIKE '%Computing%';
SELECT s.name
FROM Scientists s
JOIN Scientist_Fields sf ON s.scientist_id = sf.scientist_id
GROUP BY s.name
HAVING COUNT(sf.field_id) > 1;
UPDATE Scientists
SET death_year = 2005
WHERE name = 'Mary Jackson';
SELECT name
FROM Scientists
WHERE death_year - birth_year < 40;
SELECT country_of_birth, COUNT(*) AS number_of_scientists
FROM Scientists
GROUP BY country_of_birth
ORDER BY number_of_scientists DESC;
SELECT name
FROM Scientists
WHERE death_year IS NULL;
SELECT s.name
FROM Scientists s
JOIN Scientist_Employers se ON s.scientist_id = se.scientist_id
JOIN Employers e ON se.employer_id = e.employer_id
WHERE e.employer_name = 'NASA';
SELECT * FROM Scientists WHERE name LIKE '%Einstein%';
SELECT country_of_birth, COUNT(DISTINCT f.field_id) AS number_of_fields
FROM Scientists s
JOIN Scientist_Fields sf ON s.scientist_id = sf.scientist_id
JOIN Fields f ON sf.field_id = f.field_id
GROUP BY country_of_birth
ORDER BY number_of_fields DESC;
INSERT INTO Events (event_name, event_date, speaker_id, room_type, ticket_required)
VALUES 
('Lecture on Ada Lovelace', '2023-06-15', 1, 'Lecture room', TRUE),
('Conference on Mathematics', '2023-07-01', 2, 'Event room', TRUE),
('Women in Science Talk', '2023-07-05', 4, 'Event room', TRUE);
UPDATE Events
SET event_date = '2023-08-01'
WHERE event_name = 'Lecture on Ada Lovelace';
INSERT INTO Scientists (scientist_id, name, birth_year, death_year, country_of_birth)
VALUES (27, ' Alice Ball', 1892, 1916, 'USA');
