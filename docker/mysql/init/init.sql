CREATE DATABASE IF NOT EXISTS kiosko_ventas;
CREATE DATABASE IF NOT EXISTS kiosko_inventario;
CREATE DATABASE IF NOT EXISTS kiosko_pagos;
CREATE DATABASE IF NOT EXISTS kiosko_promociones;
CREATE DATABASE IF NOT EXISTS kiosko_usuarios;
CREATE DATABASE IF NOT EXISTS kiosko_proveedores;
CREATE DATABASE IF NOT EXISTS kiosko_clientes;
CREATE DATABASE IF NOT EXISTS kiosko_reportes;
CREATE DATABASE IF NOT EXISTS kiosko_notificaciones;
CREATE DATABASE IF NOT EXISTS kiosko_auditoria;

-- Garantizar permisos para root (esto es comúnmente necesario dependiendo de cómo se levante docker)
GRANT ALL PRIVILEGES ON *.* TO 'root'@'%' WITH GRANT OPTION;
FLUSH PRIVILEGES;
