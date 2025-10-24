CREATE TABLE IF NOT EXISTS cliente(
    id_cliente INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(75) NOT NULL,
    edad INT NOT NULL,
    ciudad VARCHAR(45) NOT NULL
);

CREATE TABLE IF NOT EXISTS pedido(
    id_pedido INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    fecha DATE NOT NULL,
    id_cliente INT NOT NULL
);

CREATE TABLE IF NOT EXISTS producto(
    id_producto INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    precio DECIMAL(10,2) NOT NULL,
    nombre VARCHAR(45) NOT NULL,
    stock INT NOT NULL
);

CREATE TABLE IF NOT EXISTS pedido_producto(
    id_pedido INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL,
    PRIMARY KEY (id_pedido, id_producto)
);

ALTER TABLE pedido
    ADD CONSTRAINT fk_pedido_cliente FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente);

ALTER TABLE pedido_producto
    ADD CONSTRAINT fk_producto_pedido FOREIGN KEY (id_pedido) REFERENCES pedido(id_pedido);

ALTER TABLE pedido_producto
    ADD CONSTRAINT fk_producto_pedido2 FOREIGN KEY (id_producto) REFERENCES producto(id_producto);

INSERT INTO cliente(nombre,edad,ciudad) VALUES
('Ana López', 30, 'Madrid'),
('Carlos Ruiz', 45, 'Sevilla'),
('Lucia', 45, 'Granada');

INSERT INTO pedido(fecha, id_cliente) VALUES
('2023-12-02', 1),
('2023-12-03', 2),
('2023-12-04', 3),
('2023-12-04', 1);

INSERT INTO producto(precio,nombre,stock) VALUES
(800.0, 'Portátil', 2),
(10, 'Ratón', 50),
(20, 'Teclado', 50);

INSERT INTO pedido_producto(id_pedido,id_producto,cantidad) VALUES
(1,1,1),
(1,2,2),
(2,3,2),
(3,1,1);
