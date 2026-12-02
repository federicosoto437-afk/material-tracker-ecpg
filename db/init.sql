CREATE TABLE almacenes (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    ciudad VARCHAR(100) NOT NULL
);

CREATE TABLE materiales (
    id SERIAL PRIMARY KEY,
    sku VARCHAR(20) NOT NULL UNIQUE,
    nombre VARCHAR(100) NOT NULL,
    unidad VARCHAR(20) NOT NULL,
    cantidad NUMERIC(12,2) NOT NULL DEFAULT 0 CHECK (cantidad >= 0),
    almacen_id INTEGER NOT NULL REFERENCES almacenes(id),
    ubicacion VARCHAR(50),
    actualizado_en TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_materiales_almacen ON materiales(almacen_id);

INSERT INTO almacenes (nombre, ciudad) VALUES
    ('Almacen Central', 'Austin, TX'),
    ('Obra Torre Norte', 'Round Rock, TX');

INSERT INTO materiales (sku, nombre, unidad, cantidad, almacen_id, ubicacion) VALUES
    ('CEM-50', 'Cemento gris 50 kg', 'bulto', 500, 1, 'Pasillo 1 - Estante A'),
    ('VAR-38', 'Varilla corrugada 3/8', 'pieza', 300, 1, 'Pasillo 2 - Estante C'),
    ('ARE-01', 'Arena de rio', 'm3', 35, 2, 'Patio exterior');
