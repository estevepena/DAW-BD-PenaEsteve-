CREATE DATABASE Gym;
USE GYM;
CREATE TABLE CLIENT (
    client_id INT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    registration_date DATE NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL
);
CREATE TABLE EQUIPMENT (
    equipment_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    brand VARCHAR(50) NOT NULL,
    category VARCHAR(50) NOT NULL,
    availability BOOLEAN NOT NULL DEFAULT TRUE,
    quantity INT NOT NULL,
    CONSTRAINT cambiar_categoria CHECK(category IN ('Free Weight', 'Cardio','Strength')),
    CONSTRAINT cantidad_valor CHECK(quantity > 0)
);
CREATE TABLE RENT (
    rent_id INT PRIMARY KEY,
    client_id INT not NULL,
    equipment_id INT NOT NULL,
    start_date DATETIME NOT NULL,
    end_time DATETIME,
    CONSTRAINT referencia_cliente FOREIGN KEY (client_id) REFERENCES CLIENT(client_id),
    CONSTRAINT referencia_equipo FOREIGN KEY (equipment_id) REFERENCES EQUIPMENT(equipment_id)
);
ALTER TABLE RENT RENAME COLUMN end_time TO end_date;