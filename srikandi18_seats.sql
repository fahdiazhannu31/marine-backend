-- ============================================================
-- MARINA SRIKANDI 18 — Insert boat + seats
-- Layout:
--   LANTAI BAWAH:
--     Row  1-2  : FED | CBA  (3+3 = 6 seats)
--     Row  3-12 : JIHGF | EDCBA (5+5 = 10 seats)
--     Row 13    : DC | BA  (2+2 = 4 seats)
--   LANTAI ATAS:
--     Row 14-23 : HGFE | DCBA (4+4 = 8 seats)
--   TOTAL: 12 + 100 + 4 + 80 = 196 seats
-- ============================================================

-- ── 1. Insert boat ───────────────────────────────────────────
INSERT INTO boat (boat_name, capacity, photo1, photo2, photo3, photo4, photo5, ticket_color)
VALUES ('MARINA SRIKANDI 18', 196, '', '', '', '', '', '#e63946');

-- Get the new boat_id
SET @boat_id = LAST_INSERT_ID();
SELECT @boat_id AS new_boat_id;

-- ── 2. Insert seats ──────────────────────────────────────────

-- LANTAI BAWAH
-- Row 1-2: FED | CBA (6 seats each)
INSERT INTO seat (boat_id, seat_number, status) VALUES
  (@boat_id, '1F', 'available'), (@boat_id, '1E', 'available'), (@boat_id, '1D', 'available'),
  (@boat_id, '1C', 'available'), (@boat_id, '1B', 'available'), (@boat_id, '1A', 'available'),
  (@boat_id, '2F', 'available'), (@boat_id, '2E', 'available'), (@boat_id, '2D', 'available'),
  (@boat_id, '2C', 'available'), (@boat_id, '2B', 'available'), (@boat_id, '2A', 'available');

-- Row 3-12: JIHGF | EDCBA (10 seats each)
INSERT INTO seat (boat_id, seat_number, status) VALUES
  (@boat_id, '3J', 'available'),  (@boat_id, '3I', 'available'),  (@boat_id, '3H', 'available'),
  (@boat_id, '3G', 'available'),  (@boat_id, '3F', 'available'),
  (@boat_id, '3E', 'available'),  (@boat_id, '3D', 'available'),  (@boat_id, '3C', 'available'),
  (@boat_id, '3B', 'available'),  (@boat_id, '3A', 'available'),

  (@boat_id, '4J', 'available'),  (@boat_id, '4I', 'available'),  (@boat_id, '4H', 'available'),
  (@boat_id, '4G', 'available'),  (@boat_id, '4F', 'available'),
  (@boat_id, '4E', 'available'),  (@boat_id, '4D', 'available'),  (@boat_id, '4C', 'available'),
  (@boat_id, '4B', 'available'),  (@boat_id, '4A', 'available'),

  (@boat_id, '5J', 'available'),  (@boat_id, '5I', 'available'),  (@boat_id, '5H', 'available'),
  (@boat_id, '5G', 'available'),  (@boat_id, '5F', 'available'),
  (@boat_id, '5E', 'available'),  (@boat_id, '5D', 'available'),  (@boat_id, '5C', 'available'),
  (@boat_id, '5B', 'available'),  (@boat_id, '5A', 'available'),

  (@boat_id, '6J', 'available'),  (@boat_id, '6I', 'available'),  (@boat_id, '6H', 'available'),
  (@boat_id, '6G', 'available'),  (@boat_id, '6F', 'available'),
  (@boat_id, '6E', 'available'),  (@boat_id, '6D', 'available'),  (@boat_id, '6C', 'available'),
  (@boat_id, '6B', 'available'),  (@boat_id, '6A', 'available'),

  (@boat_id, '7J', 'available'),  (@boat_id, '7I', 'available'),  (@boat_id, '7H', 'available'),
  (@boat_id, '7G', 'available'),  (@boat_id, '7F', 'available'),
  (@boat_id, '7E', 'available'),  (@boat_id, '7D', 'available'),  (@boat_id, '7C', 'available'),
  (@boat_id, '7B', 'available'),  (@boat_id, '7A', 'available'),

  (@boat_id, '8J', 'available'),  (@boat_id, '8I', 'available'),  (@boat_id, '8H', 'available'),
  (@boat_id, '8G', 'available'),  (@boat_id, '8F', 'available'),
  (@boat_id, '8E', 'available'),  (@boat_id, '8D', 'available'),  (@boat_id, '8C', 'available'),
  (@boat_id, '8B', 'available'),  (@boat_id, '8A', 'available'),

  (@boat_id, '9J', 'available'),  (@boat_id, '9I', 'available'),  (@boat_id, '9H', 'available'),
  (@boat_id, '9G', 'available'),  (@boat_id, '9F', 'available'),
  (@boat_id, '9E', 'available'),  (@boat_id, '9D', 'available'),  (@boat_id, '9C', 'available'),
  (@boat_id, '9B', 'available'),  (@boat_id, '9A', 'available'),

  (@boat_id, '10J', 'available'), (@boat_id, '10I', 'available'), (@boat_id, '10H', 'available'),
  (@boat_id, '10G', 'available'), (@boat_id, '10F', 'available'),
  (@boat_id, '10E', 'available'), (@boat_id, '10D', 'available'), (@boat_id, '10C', 'available'),
  (@boat_id, '10B', 'available'), (@boat_id, '10A', 'available'),

  (@boat_id, '11J', 'available'), (@boat_id, '11I', 'available'), (@boat_id, '11H', 'available'),
  (@boat_id, '11G', 'available'), (@boat_id, '11F', 'available'),
  (@boat_id, '11E', 'available'), (@boat_id, '11D', 'available'), (@boat_id, '11C', 'available'),
  (@boat_id, '11B', 'available'), (@boat_id, '11A', 'available'),

  (@boat_id, '12J', 'available'), (@boat_id, '12I', 'available'), (@boat_id, '12H', 'available'),
  (@boat_id, '12G', 'available'), (@boat_id, '12F', 'available'),
  (@boat_id, '12E', 'available'), (@boat_id, '12D', 'available'), (@boat_id, '12C', 'available'),
  (@boat_id, '12B', 'available'), (@boat_id, '12A', 'available');

-- Row 13: DC | BA (4 seats)
INSERT INTO seat (boat_id, seat_number, status) VALUES
  (@boat_id, '13D', 'available'), (@boat_id, '13C', 'available'),
  (@boat_id, '13B', 'available'), (@boat_id, '13A', 'available');

-- LANTAI ATAS
-- Row 14-23: HGFE | DCBA (8 seats each)
INSERT INTO seat (boat_id, seat_number, status) VALUES
  (@boat_id, '14H', 'available'), (@boat_id, '14G', 'available'),
  (@boat_id, '14F', 'available'), (@boat_id, '14E', 'available'),
  (@boat_id, '14D', 'available'), (@boat_id, '14C', 'available'),
  (@boat_id, '14B', 'available'), (@boat_id, '14A', 'available'),

  (@boat_id, '15H', 'available'), (@boat_id, '15G', 'available'),
  (@boat_id, '15F', 'available'), (@boat_id, '15E', 'available'),
  (@boat_id, '15D', 'available'), (@boat_id, '15C', 'available'),
  (@boat_id, '15B', 'available'), (@boat_id, '15A', 'available'),

  (@boat_id, '16H', 'available'), (@boat_id, '16G', 'available'),
  (@boat_id, '16F', 'available'), (@boat_id, '16E', 'available'),
  (@boat_id, '16D', 'available'), (@boat_id, '16C', 'available'),
  (@boat_id, '16B', 'available'), (@boat_id, '16A', 'available'),

  (@boat_id, '17H', 'available'), (@boat_id, '17G', 'available'),
  (@boat_id, '17F', 'available'), (@boat_id, '17E', 'available'),
  (@boat_id, '17D', 'available'), (@boat_id, '17C', 'available'),
  (@boat_id, '17B', 'available'), (@boat_id, '17A', 'available'),

  (@boat_id, '18H', 'available'), (@boat_id, '18G', 'available'),
  (@boat_id, '18F', 'available'), (@boat_id, '18E', 'available'),
  (@boat_id, '18D', 'available'), (@boat_id, '18C', 'available'),
  (@boat_id, '18B', 'available'), (@boat_id, '18A', 'available'),

  (@boat_id, '19H', 'available'), (@boat_id, '19G', 'available'),
  (@boat_id, '19F', 'available'), (@boat_id, '19E', 'available'),
  (@boat_id, '19D', 'available'), (@boat_id, '19C', 'available'),
  (@boat_id, '19B', 'available'), (@boat_id, '19A', 'available'),

  (@boat_id, '20H', 'available'), (@boat_id, '20G', 'available'),
  (@boat_id, '20F', 'available'), (@boat_id, '20E', 'available'),
  (@boat_id, '20D', 'available'), (@boat_id, '20C', 'available'),
  (@boat_id, '20B', 'available'), (@boat_id, '20A', 'available'),

  (@boat_id, '21H', 'available'), (@boat_id, '21G', 'available'),
  (@boat_id, '21F', 'available'), (@boat_id, '21E', 'available'),
  (@boat_id, '21D', 'available'), (@boat_id, '21C', 'available'),
  (@boat_id, '21B', 'available'), (@boat_id, '21A', 'available'),

  (@boat_id, '22H', 'available'), (@boat_id, '22G', 'available'),
  (@boat_id, '22F', 'available'), (@boat_id, '22E', 'available'),
  (@boat_id, '22D', 'available'), (@boat_id, '22C', 'available'),
  (@boat_id, '22B', 'available'), (@boat_id, '22A', 'available'),

  (@boat_id, '23H', 'available'), (@boat_id, '23G', 'available'),
  (@boat_id, '23F', 'available'), (@boat_id, '23E', 'available'),
  (@boat_id, '23D', 'available'), (@boat_id, '23C', 'available'),
  (@boat_id, '23B', 'available'), (@boat_id, '23A', 'available');

-- ── 3. Verify ────────────────────────────────────────────────
SELECT COUNT(*) as total_seats FROM seat WHERE boat_id = @boat_id;
-- Expected: 196

SELECT
  CASE
    WHEN CAST(SUBSTRING(seat_number, 1, LENGTH(seat_number)-1) AS UNSIGNED) BETWEEN 1 AND 2  THEN 'Row 1-2 (FED|CBA)'
    WHEN CAST(SUBSTRING(seat_number, 1, LENGTH(seat_number)-1) AS UNSIGNED) BETWEEN 3 AND 12 THEN 'Row 3-12 (JIHGF|EDCBA)'
    WHEN CAST(SUBSTRING(seat_number, 1, LENGTH(seat_number)-1) AS UNSIGNED) = 13             THEN 'Row 13 (DC|BA)'
    WHEN CAST(SUBSTRING(seat_number, 1, LENGTH(seat_number)-1) AS UNSIGNED) BETWEEN 14 AND 23 THEN 'Row 14-23 ATAS (HGFE|DCBA)'
  END AS section,
  COUNT(*) as seats
FROM seat
WHERE boat_id = @boat_id
GROUP BY section
ORDER BY MIN(CAST(SUBSTRING(seat_number, 1, LENGTH(seat_number)-1) AS UNSIGNED));
