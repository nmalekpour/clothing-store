-- Lab 8 data tier (MySQL on AWS RDS).
-- ITEM.ITEM_NUMBER is the product id the API and the frontend cart use;
-- ITEM.ID is the database's own auto-increment key.

CREATE DATABASE IF NOT EXISTS clothingstore;
USE clothingstore;

DROP TABLE IF EXISTS CUSTOMER_ORDER_LINE_ITEM;
DROP TABLE IF EXISTS CUSTOMER_ORDER;
DROP TABLE IF EXISTS PAYMENT_INFO;
DROP TABLE IF EXISTS SHIPPING_INFO;
DROP TABLE IF EXISTS ITEM;

CREATE TABLE ITEM (
  ID int auto_increment primary key,
  ITEM_NUMBER int not null unique,
  NAME varchar(255),
  DESCRIPTION varchar(255),
  AVAILABLE_QUANTITY int,
  UNIT_PRICE double,
  IMAGE varchar(255)
);

CREATE TABLE PAYMENT_INFO (
  ID int auto_increment primary key,
  HOLDER_NAME varchar(255),
  CARD_NUM varchar(255),
  EXP_DATE varchar(255),
  CVV varchar(4)
);

CREATE TABLE SHIPPING_INFO (
  ID int auto_increment primary key,
  NAME varchar(255),
  ADDRESS1 varchar(255),
  ADDRESS2 varchar(255),
  CITY varchar(255),
  STATE varchar(255),
  COUNTRY varchar(255),
  POSTAL_CODE varchar(255),
  EMAIL varchar(255)
);

CREATE TABLE CUSTOMER_ORDER (
  ID int auto_increment primary key,
  CONFIRMATION_NUMBER varchar(32),
  CUSTOMER_NAME varchar(255),
  CUSTOMER_EMAIL varchar(255),
  SHIPPING_INFO_ID_FK int,
  PAYMENT_INFO_ID_FK int,
  TOTAL double,
  STATUS varchar(255) default 'New',
  FOREIGN KEY (SHIPPING_INFO_ID_FK) REFERENCES SHIPPING_INFO(ID),
  FOREIGN KEY (PAYMENT_INFO_ID_FK) REFERENCES PAYMENT_INFO(ID)
);

CREATE TABLE CUSTOMER_ORDER_LINE_ITEM (
  ID int auto_increment primary key,
  ITEM_ID int,
  ITEM_NAME varchar(255),
  QUANTITY int,
  UNIT_PRICE double,
  CUSTOMER_ORDER_ID_FK int,
  FOREIGN KEY (CUSTOMER_ORDER_ID_FK) REFERENCES CUSTOMER_ORDER(ID)
);

INSERT INTO ITEM (ITEM_NUMBER, NAME, DESCRIPTION, AVAILABLE_QUANTITY, UNIT_PRICE, IMAGE) VALUES
  (0, 'Personalized A-Frame Bunny Cottage', 'Two-level wooden A-frame with stairs, a balcony, and a name plaque made for your bunny.', 6, 149.00, '/images/aframe-cottage.jpg'),
  (1, 'Two-Story Bunny Loft', 'Pine house with a carpeted ramp, a rooftop deck, and soft pink pads on both floors.', 8, 119.00, '/images/two-story-loft.jpg'),
  (2, 'Bunny Lounge Couch', 'Solid pine sofa sized for bunnies, with a reversible rainbow cushion.', 10, 79.00, '/images/bunny-couch.jpg'),
  (3, 'Bunny Ears Snuggle Tunnel', 'Plush fleece tunnel bed with floppy ears and a pom-pom tail.', 20, 32.00, '/images/snuggle-tunnel.jpg'),
  (4, 'Hopping Bunnies Ceramic Bowl', 'Heavy, tip-proof ceramic bowl with hand-drawn rainbow bunnies.', 25, 24.00, '/images/bunny-bowl.jpg'),
  (5, 'Bubble Window Bunny Carrier', 'Pink backpack carrier with a clear bubble window so your bunny can see the world.', 10, 68.00, '/images/bubble-carrier.jpg'),
  (6, 'Teddy Bear Mini Backpack', 'Plush teddy backpack with a working zipper, sized for bunnies.', 30, 22.00, '/images/teddy-backpack.jpg'),
  (7, 'Bunny Ears Balaclava', 'Hand-knit balaclava with tall ear sleeves. For bunnies with big attitude.', 25, 18.00, '/images/bunny-balaclava.jpg'),
  (8, 'Chonk Check Bunny Scale', 'Flat digital scale for tracking your bunny’s weight. Honest results guaranteed.', 15, 35.00, '/images/pet-scale.jpg'),
  (9, 'Pom-Pom Play Tunnel', 'Plush pink tunnel with a dangling pom-pom toy. Part hideout, part playground.', 20, 29.00, '/images/bunny-tunnel-poster.jpg'),
  (10, 'Boho Pom-Pom Teepee', 'Canvas teepee with pom-pom trim, a macrame rainbow, and a soft knit blanket inside.', 8, 89.00, '/images/pompom-teepee.jpg'),
  (11, 'Rose Garden Playpen Set', 'Cream playpen with rose garlands, a floral hideaway, a matching tunnel, and a lace-trimmed hay basket.', 4, 189.00, '/images/rose-playpen.jpg'),
  (12, 'Floral Cubby Bed', 'Wooden cubby with a quilted floral cushion, sized for a bunny nap.', 10, 64.00, '/images/cubby-bed.jpg'),
  (13, 'Blush Cozy Corner Set', 'Floor pillows, a ruffled blanket, and a rope toy basket personalized with your bunny’s name.', 6, 96.00, '/images/cozy-corner.jpg'),
  (14, 'Cloud Plush Travel Carrier', 'Soft white carrier with mesh windows, rolled pink blankets, and pom-pom charms.', 12, 74.00, '/images/cloud-carrier.jpg'),
  (15, 'Pink Bear Harness & Leash', 'Breathable mesh harness with a little bear face and a matching pink leash.', 25, 26.00, '/images/bear-harness.jpg'),
  (16, 'Bunny Burrito Blanket', 'Soft cotton swaddle blanket for the perfect bunny burrito.', 30, 19.00, '/images/burrito-blanket.jpg');
