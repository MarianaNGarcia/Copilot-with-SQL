-- Tabela de coleções
CREATE TABLE tbl_collections (
    id INT AUTO_INCREMENT PRIMARY KEY,
    collectionSetName VARCHAR(100) NOT NULL,
    releaseDate DATE NOT NULL,
    totalCardsInCollection INT NOT NULL
) ENGINE=InnoDB;

-- Tabela de tipos
CREATE TABLE tbl_types (
    id INT AUTO_INCREMENT PRIMARY KEY,
    typeName VARCHAR(50) NOT NULL UNIQUE
) ENGINE=InnoDB;

-- Tabela de estágios
CREATE TABLE tbl_stages (
    id INT AUTO_INCREMENT PRIMARY KEY,
    stageName VARCHAR(50) NOT NULL UNIQUE
) ENGINE=InnoDB;

-- Tabela de cartas
CREATE TABLE tbl_cards (
    id INT AUTO_INCREMENT PRIMARY KEY,
    hp INT,
    name VARCHAR(100) NOT NULL,
    type_id INT NOT NULL,
    stage_id INT NOT NULL,
    info TEXT,
    attack VARCHAR(100),
    demage VARCHAR(50),
    weak VARCHAR(50),
    resistance VARCHAR(50),
    retreat VARCHAR(50),
    cardNumberCollection INT,
    collection_id INT NOT NULL,
    CONSTRAINT fk_collection FOREIGN KEY (collection_id)
        REFERENCES tbl_collections (id)
        ON DELETE CASCADE,
    CONSTRAINT fk_type FOREIGN KEY (type_id)
        REFERENCES tbl_types (id)
        ON DELETE RESTRICT,
    CONSTRAINT fk_stage FOREIGN KEY (stage_id)
        REFERENCES tbl_stages (id)
        ON DELETE RESTRICT
) ENGINE=InnoDB;