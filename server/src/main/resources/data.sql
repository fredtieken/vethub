-- Seed data for users (passwords are hashed with BCrypt - Java $2a$ format)
-- admin: password123
-- vet: password456
-- owner: password789
INSERT INTO users (id, username, password, email, role, enabled) VALUES (1, 'admin', '$2a$10$K08yfMtpFLjsPCP5Lh2IEeYfvV0bMTC.GHYvCgJ34ChC9iNm734cq', 'admin@vethub.com', 'ADMIN', true) ON CONFLICT DO NOTHING;
INSERT INTO users (id, username, password, email, role, enabled) VALUES (2, 'vet', '$2a$10$qVqWchW3TceofFLAX9ia0eY7L1Ht1t/VU/uh1xpqgiwuUbg4v2Xs2', 'vet@vethub.com', 'VET', true) ON CONFLICT DO NOTHING;
INSERT INTO users (id, username, password, email, role, enabled) VALUES (3, 'owner', '$2a$10$J52VjYZ2C7wUhy0zEluqfOG4qhwW1hS9ooJ64LI1RZpmBVdaTGnLy', 'owner@vethub.com', 'OWNER', true) ON CONFLICT DO NOTHING;

-- Reset users sequence
SELECT SETVAL('users_id_seq', 4);

-- Seed data for pet_types
INSERT INTO pet_types (id, name) VALUES (1, 'Cat') ON CONFLICT DO NOTHING;
INSERT INTO pet_types (id, name) VALUES (2, 'Dog') ON CONFLICT DO NOTHING;
INSERT INTO pet_types (id, name) VALUES (3, 'Lizard') ON CONFLICT DO NOTHING;
INSERT INTO pet_types (id, name) VALUES (4, 'Snake') ON CONFLICT DO NOTHING;
INSERT INTO pet_types (id, name) VALUES (5, 'Bird') ON CONFLICT DO NOTHING;
INSERT INTO pet_types (id, name) VALUES (6, 'Hamster') ON CONFLICT DO NOTHING;

-- Seed data for specialties
INSERT INTO specialties (id, name) VALUES (1, 'Radiology') ON CONFLICT DO NOTHING;
INSERT INTO specialties (id, name) VALUES (2, 'Surgery') ON CONFLICT DO NOTHING;
INSERT INTO specialties (id, name) VALUES (3, 'Dentistry') ON CONFLICT DO NOTHING;

-- Seed data for vets
INSERT INTO vets (id, first_name, last_name) VALUES (1, 'James', 'Carter') ON CONFLICT DO NOTHING;
INSERT INTO vets (id, first_name, last_name) VALUES (2, 'Helen', 'Leary') ON CONFLICT DO NOTHING;
INSERT INTO vets (id, first_name, last_name) VALUES (3, 'Linda', 'Douglas') ON CONFLICT DO NOTHING;
INSERT INTO vets (id, first_name, last_name) VALUES (4, 'Rafael', 'Ortega') ON CONFLICT DO NOTHING;
INSERT INTO vets (id, first_name, last_name) VALUES (5, 'Henry', 'Stevens') ON CONFLICT DO NOTHING;
INSERT INTO vets (id, first_name, last_name) VALUES (6, 'Sharon', 'Jenkins') ON CONFLICT DO NOTHING;

-- Seed data for vet_specialties associations
INSERT INTO vet_specialties (vet_id, specialty_id) VALUES (2, 1) ON CONFLICT DO NOTHING;
INSERT INTO vet_specialties (vet_id, specialty_id) VALUES (3, 2) ON CONFLICT DO NOTHING;
INSERT INTO vet_specialties (vet_id, specialty_id) VALUES (3, 3) ON CONFLICT DO NOTHING;
INSERT INTO vet_specialties (vet_id, specialty_id) VALUES (4, 2) ON CONFLICT DO NOTHING;
INSERT INTO vet_specialties (vet_id, specialty_id) VALUES (5, 1) ON CONFLICT DO NOTHING;

-- Seed data for owners
INSERT INTO owners (id, first_name, last_name, address, city, telephone) VALUES (1, 'George', 'Franklin', '110 W. Liberty St.', 'Madison', '6085551023') ON CONFLICT DO NOTHING;
INSERT INTO owners (id, first_name, last_name, address, city, telephone) VALUES (2, 'Betty', 'Davis', '638 Cardinal Ave.', 'Sun Prairie', '6085551749') ON CONFLICT DO NOTHING;
INSERT INTO owners (id, first_name, last_name, address, city, telephone) VALUES (3, 'Eduardo', 'Rodriquez', '2693 Commerce St.', 'McFarland', '6085558763') ON CONFLICT DO NOTHING;
INSERT INTO owners (id, first_name, last_name, address, city, telephone) VALUES (4, 'Harold', 'Davis', '563 Friendly St.', 'Windsor', '6085553198') ON CONFLICT DO NOTHING;
INSERT INTO owners (id, first_name, last_name, address, city, telephone) VALUES (5, 'Peter', 'McTavish', '2387 S. Fair Way', 'Madison', '6085552765') ON CONFLICT DO NOTHING;
INSERT INTO owners (id, first_name, last_name, address, city, telephone) VALUES (6, 'Jean', 'Coleman', '105 N. Lake St.', 'Monona', '6085552654') ON CONFLICT DO NOTHING;
INSERT INTO owners (id, first_name, last_name, address, city, telephone) VALUES (7, 'Jeff', 'Black', '1450 Oak Blvd.', 'Monona', '6085555387') ON CONFLICT DO NOTHING;
INSERT INTO owners (id, first_name, last_name, address, city, telephone) VALUES (8, 'Maria', 'Escobito', '345 Maple St.', 'Madison', '6085557683') ON CONFLICT DO NOTHING;
INSERT INTO owners (id, first_name, last_name, address, city, telephone) VALUES (9, 'David', 'Schroeder', '2749 Blackhawk Trail', 'Madison', '6085559435') ON CONFLICT DO NOTHING;
INSERT INTO owners (id, first_name, last_name, address, city, telephone) VALUES (10, 'Carlos', 'Estaban', '2335 Independence La.', 'Waunakee', '6085555487') ON CONFLICT DO NOTHING;

-- Seed data for pets
INSERT INTO pets (id, name, birth_date, type_id, owner_id) VALUES (1, 'Leo', '2020-09-07', 1, 1) ON CONFLICT DO NOTHING;
INSERT INTO pets (id, name, birth_date, type_id, owner_id) VALUES (2, 'Basil', '2022-08-06', 6, 2) ON CONFLICT DO NOTHING;
INSERT INTO pets (id, name, birth_date, type_id, owner_id) VALUES (3, 'Rosy', '2021-04-17', 2, 3) ON CONFLICT DO NOTHING;
INSERT INTO pets (id, name, birth_date, type_id, owner_id) VALUES (4, 'Jewel', '2020-03-07', 2, 3) ON CONFLICT DO NOTHING;
INSERT INTO pets (id, name, birth_date, type_id, owner_id) VALUES (5, 'Iggy', '2020-11-30', 3, 4) ON CONFLICT DO NOTHING;
INSERT INTO pets (id, name, birth_date, type_id, owner_id) VALUES (6, 'George', '2020-01-20', 4, 5) ON CONFLICT DO NOTHING;
INSERT INTO pets (id, name, birth_date, type_id, owner_id) VALUES (7, 'Samantha', '2022-09-04', 1, 6) ON CONFLICT DO NOTHING;
INSERT INTO pets (id, name, birth_date, type_id, owner_id) VALUES (8, 'Max', '2022-09-04', 1, 6) ON CONFLICT DO NOTHING;
INSERT INTO pets (id, name, birth_date, type_id, owner_id) VALUES (9, 'Lucky', '2021-08-06', 5, 7) ON CONFLICT DO NOTHING;
INSERT INTO pets (id, name, birth_date, type_id, owner_id) VALUES (10, 'Mulligan', '2007-02-24', 2, 8) ON CONFLICT DO NOTHING;
INSERT INTO pets (id, name, birth_date, type_id, owner_id) VALUES (11, 'Freddy', '2020-03-09', 5, 9) ON CONFLICT DO NOTHING;
INSERT INTO pets (id, name, birth_date, type_id, owner_id) VALUES (12, 'Lucky', '2020-06-24', 2, 10) ON CONFLICT DO NOTHING;
INSERT INTO pets (id, name, birth_date, type_id, owner_id) VALUES (13, 'Sly', '2022-06-08', 1, 10) ON CONFLICT DO NOTHING;

-- Seed data for visits
INSERT INTO visits (id, pet_id, date, description) VALUES (1, 7, '2023-01-01', 'Rabies shot') ON CONFLICT DO NOTHING;
INSERT INTO visits (id, pet_id, date, description) VALUES (2, 8, '2023-03-04', 'Rabies shot') ON CONFLICT DO NOTHING;
INSERT INTO visits (id, pet_id, date, description) VALUES (3, 8, '2023-06-04', 'Neutered') ON CONFLICT DO NOTHING;
INSERT INTO visits (id, pet_id, date, description) VALUES (4, 7, '2023-09-04', 'Spayed') ON CONFLICT DO NOTHING;

-- Reset identity sequences to continue after seed data
SELECT SETVAL('pet_types_id_seq', 7);
SELECT SETVAL('specialties_id_seq', 4);
SELECT SETVAL('vets_id_seq', 7);
SELECT SETVAL('owners_id_seq', 11);
SELECT SETVAL('pets_id_seq', 14);
SELECT SETVAL('visits_id_seq', 5);
