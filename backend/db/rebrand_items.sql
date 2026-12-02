-- Burrow rebrand: load the bunny products into RDS. Run as the master user:
--   mysql -h <endpoint> -u admin -p < backend/db/rebrand_items.sql
-- Rows 0-4 are updated in place, rows 5-22 are added, and retired products (10, 12, 13, 17) are removed.
-- Existing orders are kept; their line items store the item name, so nothing points at a removed row.
-- Safe to run more than once.
USE clothingstore;

INSERT INTO ITEM (ITEM_NUMBER, NAME, DESCRIPTION, AVAILABLE_QUANTITY, UNIT_PRICE, IMAGE) VALUES
  (0, 'Personalized A-Frame Bunny Cottage', 'Two-level wooden A-frame with stairs, a balcony, and a name plaque made for your bunny.', 6, 345.00, '/images/aframe-cottage.jpg'),
  (1, 'Two-Story Bunny Loft', 'Pine house with a carpeted ramp, a rooftop deck, and soft pink pads on both floors.', 8, 285.00, '/images/two-story-loft.jpg'),
  (2, 'Bunny Lounge Couch', 'Solid pine sofa sized for bunnies, with a reversible rainbow cushion.', 10, 195.00, '/images/bunny-couch.jpg'),
  (3, 'Bunny Ears Snuggle Tunnel', 'Plush fleece tunnel bed with floppy ears and a pom-pom tail.', 20, 78.00, '/images/snuggle-tunnel.jpg'),
  (4, 'Hopping Bunnies Ceramic Bowl', 'Heavy, tip-proof ceramic bowl with hand-drawn rainbow bunnies.', 25, 58.00, '/images/bunny-bowl.jpg'),
  (5, 'Bubble Window Bunny Carrier', 'Pink backpack carrier with a clear bubble window so your bunny can see the world.', 10, 165.00, '/images/bubble-carrier.jpg'),
  (6, 'Teddy Bear Mini Backpack', 'Plush teddy backpack with a working zipper, sized for bunnies.', 30, 55.00, '/images/teddy-backpack.jpg'),
  (7, 'Bunny Ears Balaclava', 'Hand-knit balaclava with tall ear sleeves. For bunnies with big attitude.', 25, 45.00, '/images/bunny-balaclava.jpg'),
  (8, 'Chonk Check Bunny Scale', 'Flat digital scale for tracking your bunny’s weight. Honest results guaranteed.', 15, 85.00, '/images/pet-scale.jpg'),
  (9, 'Pom-Pom Play Tunnel', 'Plush pink tunnel with a dangling pom-pom toy. Part hideout, part playground.', 20, 72.00, '/images/bunny-tunnel-poster.jpg'),
  (11, 'Rose Garden Playpen Set', 'Cream playpen with rose garlands, a floral hideaway, a matching tunnel, and a lace-trimmed hay basket.', 4, 425.00, '/images/rose-playpen.jpg'),
  (14, 'Cloud Plush Travel Carrier', 'Soft white carrier with mesh windows, rolled pink blankets, and pom-pom charms.', 12, 175.00, '/images/cloud-carrier.jpg'),
  (15, 'Pink Bear Harness & Leash', 'Breathable mesh harness with a little bear face and a matching pink leash.', 25, 65.00, '/images/bear-harness.jpg'),
  (16, 'Bunny Burrito Blanket', 'Soft cotton swaddle blanket for the perfect bunny burrito.', 30, 48.00, '/images/burrito-blanket.jpg'),
  (18, 'Player Two Chew Controller', 'Applewood chew toy shaped like a game controller, for rabbits who insist on playing.', 20, 38.00, '/images/game-controller.jpg'),
  (19, 'Lumberjack Chew Saw', 'Untreated applewood chew toy in the shape of a chainsaw. Completely silent.', 20, 42.00, '/images/chew-saw.jpg'),
  (20, 'Armored Hideout Tank', 'Heavy-duty cardboard hideout with a lookout turret, printed with rabbit-safe inks.', 8, 128.00, '/images/bunny-tank.jpg'),
  (21, 'Red Roadster Lounger', 'Glossy convertible lounger with a low, padded seat. Engine not included.', 5, 145.00, '/images/red-roadster.jpg'),
  (22, 'Noir Rabbit Sunglasses', 'Oversized dark shades for the rabbit who would rather not be recognized.', 20, 65.00, '/images/bunny-shades.jpg')
ON DUPLICATE KEY UPDATE NAME = VALUES(NAME), DESCRIPTION = VALUES(DESCRIPTION),
  AVAILABLE_QUANTITY = VALUES(AVAILABLE_QUANTITY), UNIT_PRICE = VALUES(UNIT_PRICE), IMAGE = VALUES(IMAGE);

DELETE FROM ITEM WHERE ITEM_NUMBER IN (10, 12, 13, 17);

SELECT ITEM_NUMBER, NAME, AVAILABLE_QUANTITY, UNIT_PRICE, IMAGE FROM ITEM ORDER BY ITEM_NUMBER;
