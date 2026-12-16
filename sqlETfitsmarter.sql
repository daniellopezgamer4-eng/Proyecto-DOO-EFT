CREATE DATABASE fit_smarter;
USE fit_smarter;

CREATE TABLE usuarios (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50) NOT NULL UNIQUE,
  password VARCHAR(100) NOT NULL
);

CREATE TABLE clientes (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  tipo VARCHAR(10) NOT NULL,         -- COMUN, VIP o ULTRA_VIP
  sede VARCHAR(50) NOT NULL,
  dias_atraso INT NOT NULL DEFAULT 0 -- 0 = al día
);

INSERT INTO usuarios (username, password) VALUES ('admin', '1234');

INSERT INTO clientes (nombre, tipo, sede, dias_atraso) VALUES
  ('Ana Rojas',  'COMUN',     'Centro',      0),
  ('Pedro Soto', 'VIP',       'Providencia', 0),
  ('Carla Mena', 'ULTRA_VIP', 'Centro',      0),
  ('Luis Pérez', 'COMUN',     'Maipú',       12);

select * from usuarios 
select * from clientes 
