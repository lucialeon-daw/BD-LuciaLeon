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
