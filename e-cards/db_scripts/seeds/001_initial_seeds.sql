-- Inserindo coleções
INSERT INTO tbl_collections (collectionSetName, releaseDate, totalCardsInCollection)
VALUES
('Base Set', '1999-01-09', 102),
('Jungle', '1999-06-16', 64),
('Fossil', '1999-10-10', 62);

-- Inserindo tipos
INSERT INTO tbl_types (typeName)
VALUES
('Fire'),
('Water'),
('Grass'),
('Electric'),
('Psychic'),
('Fighting'),
('Colorless');

-- Inserindo estágios
INSERT INTO tbl_stages (stageName)
VALUES
('Basic'),
('Stage 1'),
('Stage 2');

-- Inserindo cartas (exemplos do Base Set)
INSERT INTO tbl_cards (
    hp, name, type_id, stage_id, info, attack, demage, weak, resistance, retreat,
    cardNumberCollection, collection_id
)
VALUES
(120, 'Charizard', 1, 3, 'Flame Pokémon, evolves from Charmeleon', 'Fire Spin', '100', 'Water', 'None', '3 Colorless', 4, 1),
(60, 'Pikachu', 4, 1, 'Mouse Pokémon, iconic mascot', 'Thunder Jolt', '30', 'Fighting', 'None', '1 Colorless', 58, 1),
(40, 'Bulbasaur', 3, 1, 'Seed Pokémon, starter Grass type', 'Vine Whip', '20', 'Fire', 'Water', '1 Colorless', 44, 1),
(80, 'Hitmonchan', 6, 1, 'Punching Pokémon', 'Special Punch', '40', 'Psychic', 'None', '2 Colorless', 7, 1),
(50, 'Jigglypuff', 7, 1, 'Balloon Pokémon', 'Lullaby', '10', 'Fighting', 'Psychic', '1 Colorless', 54, 1);