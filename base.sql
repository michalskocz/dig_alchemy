CREATE TABLE IF NOT EXISTS Recepe (
    id BIGINT NOT NULL,
    title VARCHAR(40) NOT NULL,
    description VARCHAR(255) NOT NULL,
    PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS Ingridience (
    id BIGINT NOT NULL,
    name VARCHAR(255) NOT NULL,
    description VARCHAR(255) NOT NULL,
    recepe_id BIGINT NOT NULL,
    PRIMARY KEY (id),
    CONSTRAINT fk_ingridience_recepe
        FOREIGN KEY (recepe_id) REFERENCES Recepe (id)
);

CREATE TABLE IF NOT EXISTS Recepe_SEQ (
    next_val BIGINT
);

CREATE TABLE IF NOT EXISTS Ingridience_SEQ (
    next_val BIGINT
);

INSERT IGNORE INTO Recepe (id, description, title) VALUES
    (1, 'Restores 50 health points immediately upon drinking.', 'Healing Potion'),
    (2, 'Makes the character transparent for 30 seconds.', 'Invisibility Elixir'),
    (3, 'Protects against lava and fire damage for 2 minutes.', 'Fire Resistance Brew'),
    (4, 'Legendary artifact capable of transmuting base metal into pure gold.', 'Philosopher Stone');

INSERT IGNORE INTO Ingridience (id, description, name, recepe_id) VALUES
    (1, 'Rare mushroom growing in dark caves, a staple of healing potions.', 'Red Toadstool', 1),
    (2, 'Pure water collected at dawn from magic oak leaves.', 'Morning Dewdrop', 1),
    (3, 'White mineral that amplifies herbal effects.', 'Powdered Quartz', 1),
    (4, 'Allows seeing what is hidden or blending into shadows.', 'Bat Eye', 2),
    (5, 'Silver powder that falls only during a full moon.', 'Moon Dust', 2),
    (6, 'Common plant with unusual concealing properties.', 'Fern Rhizome', 2),
    (7, 'Resistant to extreme heat and warm to the touch.', 'Salamander Scale', 3),
    (8, 'Black dust gathered at the base of an active volcano.', 'Volcanic Ash', 3),
    (9, 'Tuber growing exclusively near underground magma rivers.', 'Fire Root', 3),
    (10, 'Liquid metal in constant motion, a symbol of transformation.', 'Alchemical Mercury', 4),
    (11, 'Yellow crystal with a sharp scent, a source of inner energy.', 'Abyssal Sulfur', 4),
    (12, 'Dense crimson substance with potent magical power.', 'Dragon Blood', 4),
    (13, 'Condensed pure magic sealed inside a glass vial.', 'Aether Essence', 4);

DELETE FROM Recepe_SEQ;
INSERT INTO Recepe_SEQ (next_val) VALUES (51);

DELETE FROM Ingridience_SEQ;
INSERT INTO Ingridience_SEQ (next_val) VALUES (51);