-- Search for a word without case surprises
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.tickets (id TEXT PRIMARY KEY, body TEXT);

INSERT INTO unishop.tickets VALUES ('T1', 'Balcony left'), ('T2', 'balcony right'), ('T3', 'Stalls');

SELECT id, body
FROM unishop.tickets
WHERE body LIKE 'balcony%';

SELECT id, body
FROM unishop.tickets
WHERE body ILIKE 'balcony%'
ORDER BY id;
