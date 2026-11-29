CREATE SCHEMA gym;
USE gym;
CREATE TABLE client (
    client_id INT AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    registration_date DATE NOT NULL,
    email VARCHAR(100) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    CONSTRAINT pk_client PRIMARY KEY (client_id),
    CONSTRAINT uq_client_email UNIQUE (email)
);
CREATE TABLE equipment (
    equipment_id INT NOT NULL,
    equipment_name VARCHAR (100) NOT NULL,
    brand VARCHAR (50) NOT NULL,
    category VARCHAR (20) NOT NULL,
    availability BOOLEAN NOT NULL DEFAULT TRUE,
    quantity INT NOT NULL,
    CONSTRAINT pk_equipment PRIMARY KEY (equipment_id),
    CONSTRAINT chk_equipment_category CHECK (category IN('Free Weight', 'Cardio', 'Strength')),
    CONSTRAINT chk_equipment_quantity CHECK (quantity > 0)
);
CREATE TABLE rent (
    rent_id INT NOT NULL AUTO_INCREMENT,
    client_id INT NOT NULL,
    equipment_id INT NOT NULL,
    start_date DATETIME NOT NULL,
    end_date DATETIME,
    CONSTRAINT pk_rent PRIMARY KEY (rent_id),
    CONSTRAINT fk_rent_client FOREIGN KEY (client_id) REFERENCES client(client_id),
    CONSTRAINT fk_rent_equipment FOREIGN KEY (equipment_id) REFERENCES equipment(equipment_id)
);

-- Table alterations.
-- 2.1
ALTER TABLE equipment ADD COLUMN tier VARCHAR(10) NOT NULL;
ALTER TABLE equipment ADD CONSTRAINT chk_equipment_tier CHECK (tier IN ('Free', 'Normal', 'Premium'));
-- 2.2
ALTER TABLE equipment ADD CONSTRAINT chk_min_equipment_quantity CHECK (quantity >= 3);
-- 2.3
ALTER TABLE client ADD CONSTRAINT chk_registration_date CHECK (registration_date > '2026-03-13');
-- 2.4
ALTER TABLE rent ADD CONSTRAINT chk_start_date CHECK (TIME(start_date) BETWEEN '06:00:00' AND '21:00:00');
-- 2.5
ALTER TABLE equipment DROP CHECK chk_min_equipment_quantity;
-- 2.6
ALTER TABLE client DROP COLUMN phone;
-- 2.7
ALTER TABLE equipment ADD CONSTRAINT uq_equipment_name UNIQUE (equipment_name);
-- 2.8
 ALTER TABLE rent DROP PRIMARY KEY, ADD PRIMARY KEY (rent_id, client_id, equipment_id);
 -- 2.9
 CREATE UNIQUE INDEX idx_rent_one_active_per_client ON rent ((CASE WHEN end_date IS NULL THEN client_id END));
-- 2.10
RENAME TABLE client TO member; 
-- 2.11
DROP TABLE rent;
-- 2.12
CREATE USER 'LuciaLeon'@'localhost' IDENTIFIED BY 'lucialeon1';
GRANT SELECT, INSERT ON gym.equipment TO 'LuciaLeon'@'localhost';
