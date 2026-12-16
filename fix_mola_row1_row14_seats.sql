-- ============================================================
-- Fix Mola-Mola Row 1 & Row 14: rename left-side seats HGF → FED
-- boat_id = 14 (MOLA-MOLA / MARINA SRIKANDI)
--
-- Before: 1H, 1G, 1F  |  14H, 14G, 14F
-- After:  1F, 1E, 1D  |  14F, 14E, 14D
--
-- IMPORTANT: rename in 2 steps to avoid name collision
-- Step 1: rename to temp names first (avoid 1F conflict)
-- Step 2: rename temp → final names
-- ============================================================

SET @boat_id = 14;

-- ── Verify current state before changing ────────────────────
SELECT seat_number, status FROM seat
WHERE boat_id = @boat_id
  AND seat_number IN ('1H','1G','1F','14H','14G','14F')
ORDER BY seat_number;

-- ── STEP 1: Rename to temp names ────────────────────────────
-- Row 1
UPDATE seat SET seat_number = '1_TEMP_H' WHERE boat_id = @boat_id AND seat_number = '1H';
UPDATE seat SET seat_number = '1_TEMP_G' WHERE boat_id = @boat_id AND seat_number = '1G';
UPDATE seat SET seat_number = '1_TEMP_F' WHERE boat_id = @boat_id AND seat_number = '1F';

-- Row 14
UPDATE seat SET seat_number = '14_TEMP_H' WHERE boat_id = @boat_id AND seat_number = '14H';
UPDATE seat SET seat_number = '14_TEMP_G' WHERE boat_id = @boat_id AND seat_number = '14G';
UPDATE seat SET seat_number = '14_TEMP_F' WHERE boat_id = @boat_id AND seat_number = '14F';

-- ── STEP 2: Rename temp → final names ───────────────────────
-- Row 1: H→F, G→E, F→D
UPDATE seat SET seat_number = '1F' WHERE boat_id = @boat_id AND seat_number = '1_TEMP_H';
UPDATE seat SET seat_number = '1E' WHERE boat_id = @boat_id AND seat_number = '1_TEMP_G';
UPDATE seat SET seat_number = '1D' WHERE boat_id = @boat_id AND seat_number = '1_TEMP_F';

-- Row 14: H→F, G→E, F→D
UPDATE seat SET seat_number = '14F' WHERE boat_id = @boat_id AND seat_number = '14_TEMP_H';
UPDATE seat SET seat_number = '14E' WHERE boat_id = @boat_id AND seat_number = '14_TEMP_G';
UPDATE seat SET seat_number = '14D' WHERE boat_id = @boat_id AND seat_number = '14_TEMP_F';

-- ── Also update manifest_tickets that reference old seat names ──
-- Row 1
UPDATE manifest_tickets mt
JOIN manifest_uploads mu ON mu.id = mt.upload_id
SET mt.seat_number = '1F'
WHERE mu.boat_id = @boat_id AND mt.seat_number = '1H';

UPDATE manifest_tickets mt
JOIN manifest_uploads mu ON mu.id = mt.upload_id
SET mt.seat_number = '1E'
WHERE mu.boat_id = @boat_id AND mt.seat_number = '1G';

-- NOTE: 1F in tickets now needs to become 1D
-- But first we need to handle existing 1F tickets (they were 1F = old F, now 1F = old H)
-- Since we renamed seat table first, existing ticket seat_number='1F' still refers to old data
-- Safe to rename: old 1F tickets → 1D (because old 1F seat is now 1D)
UPDATE manifest_tickets mt
JOIN manifest_uploads mu ON mu.id = mt.upload_id
SET mt.seat_number = '1D'
WHERE mu.boat_id = @boat_id AND mt.seat_number = '1F'
  AND mt.seat_id IN (SELECT id FROM seat WHERE boat_id = @boat_id AND seat_number = '1D');

-- Row 14
UPDATE manifest_tickets mt
JOIN manifest_uploads mu ON mu.id = mt.upload_id
SET mt.seat_number = '14F'
WHERE mu.boat_id = @boat_id AND mt.seat_number = '14H';

UPDATE manifest_tickets mt
JOIN manifest_uploads mu ON mu.id = mt.upload_id
SET mt.seat_number = '14E'
WHERE mu.boat_id = @boat_id AND mt.seat_number = '14G';

UPDATE manifest_tickets mt
JOIN manifest_uploads mu ON mu.id = mt.upload_id
SET mt.seat_number = '14D'
WHERE mu.boat_id = @boat_id AND mt.seat_number = '14F'
  AND mt.seat_id IN (SELECT id FROM seat WHERE boat_id = @boat_id AND seat_number = '14D');

-- ── Verify final state ───────────────────────────────────────
SELECT seat_number, status FROM seat
WHERE boat_id = @boat_id
  AND seat_number IN ('1D','1E','1F','1G','1H','14D','14E','14F','14G','14H')
ORDER BY CAST(SUBSTRING(seat_number, 1, LENGTH(seat_number)-1) AS UNSIGNED), seat_number;

-- Expected:
-- 1D, 1E, 1F  (left side row 1, was: 1H, 1G, 1F)
-- 14D, 14E, 14F (left side row 14, was: 14H, 14G, 14F)
-- 1G, 1H, 14G, 14H should NOT appear anymore
