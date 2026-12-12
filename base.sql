INSERT INTO Recepe (id, description, title) VALUES (1, 'Restores 50 health points immediately upon drinking.', 'Healing Potion');
INSERT INTO Recepe (id, description, title) VALUES (2, 'Makes the character transparent for 30 seconds.', 'Invisibility Elixir');
INSERT INTO Recepe (id, description, title) VALUES (3, 'Protects against lava and fire damage for 2 minutes.', 'Fire Resistance Brew');
INSERT INTO Recepe (id, description, title) VALUES (4, 'Legendary artifact capable of transmuting base metal into pure gold.', 'Philosopher Stone');



INSERT INTO Ingridience (id, description, name, recepe_id) VALUES (1, 'Rare mushroom growing in dark caves, a staple of healing potions.', 'Red Toadstool', 1);
INSERT INTO Ingridience (id, description, name, recepe_id) VALUES (2, 'Pure water collected at dawn from magic oak leaves.', 'Morning Dewdrop', 1);
INSERT INTO Ingridience (id, description, name, recepe_id) VALUES (3, 'White mineral that amplifies herbal effects.', 'Powdered Quartz', 1);
INSERT INTO Ingridience (id, description, name, recepe_id) VALUES (4, 'Allows seeing what is hidden or blending into shadows.', 'Bat Eye', 2);
INSERT INTO Ingridience (id, description, name, recepe_id) VALUES (5, 'Silver powder that falls only during a full moon.', 'Moon Dust', 2);
INSERT INTO Ingridience (id, description, name, recepe_id) VALUES (6, 'Common plant with unusual concealing properties.', 'Fern Rhizome', 2);
INSERT INTO Ingridience (id, description, name, recepe_id) VALUES (7, 'Resistant to extreme heat and warm to the touch.', 'Salamander Scale', 3);
INSERT INTO Ingridience (id, description, name, recepe_id) VALUES (8, 'Black dust gathered at the base of an active volcano.', 'Volcanic Ash', 3);
INSERT INTO Ingridience (id, description, name, recepe_id) VALUES (9, 'Tuber growing exclusively near underground magma rivers.', 'Fire Root', 3);
INSERT INTO Ingridience (id, description, name, recepe_id) VALUES (10, 'Liquid metal in constant motion, a symbol of transformation.', 'Alchemical Mercury', 4);
INSERT INTO Ingridience (id, description, name, recepe_id) VALUES (11, 'Yellow crystal with a sharp scent, a source of inner energy.', 'Abyssal Sulfur', 4);
INSERT INTO Ingridience (id, description, name, recepe_id) VALUES (12, 'Dense crimson substance with potent magical power.', 'Dragon Blood', 4);
INSERT INTO Ingridience (id, description, name, recepe_id) VALUES (13, 'Condensed pure magic sealed inside a glass vial.', 'Aether Essence', 4);

INSERT INTO Recepe_SEQ (next_val) VALUES (1);
INSERT INTO Recepe_SEQ (next_val) VALUES (51);

INSERT INTO Ingridience_SEQ (next_val) VALUES (1);
INSERT INTO Ingridience_SEQ (next_val) VALUES (51);
