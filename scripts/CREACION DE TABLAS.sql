-- *******************************************************************************
-- * SCRIPT ELABORADO POR AFPC EN EL SENA PARA EL PROYECTO DE HOTELERIA 		  *
-- * OCTUBRE 25 DE 2024, PRIMER DIA DE COMENZAR LA BASE DE DATOS HOTELERIA       *
-- *******************************************************************************
-- * BORRADO DE LAS TABLAS POR SI YA EXISTE EN LA BASE DE DATOS                  *
-- *******************************************************************************
/*DROP TABLE IF EXISTS administrador;
DROP TABLE IF EXISTS huesped;
DROP TABLE IF EXISTS aprendiz;
DROP TABLE IF EXISTS reserva;
DROP TABLE IF EXISTS hotel;
DROP TABLE IF EXISTS habitacion;
DROP TABLE IF EXISTS consumibles;*/

-- *******************************************************************************
-- * CREACIÓN DE LAS TABLAS DE HOTELERIA HECHO POR AFPC EL PRIMER 				  * 
-- *******************************************************************************
CREATE TABLE IF NOT EXISTS hotel(
nit NUMERIC(10) NOT NULL PRIMARY KEY,
nombre VARCHAR NOT NULL,
telefono NUMERIC(10) NOT NULL,
direccion VARCHAR NOT NULL
);

CREATE TABLE IF NOT EXISTS administrador(
id NUMERIC(10) NOT NULL PRIMARY KEY,
nit NUMERIC(10) NOT NULL,
nombre VARCHAR NOT NULL,
apellido VARCHAR NOT NULL,
fechaNacimiento DATE NOT NULL,
telefono NUMERIC(10) NOT NULL,
correoElectronico VARCHAR,
FOREIGN KEY (nit) REFERENCES hotel(nit)
);

CREATE TABLE IF NOT EXISTS aprendiz(
id NUMERIC(10) NOT NULL PRIMARY KEY,
idAdministrador SMALLINT NOT NULL,
tipoDocumento VARCHAR NOT NULL,
numeroFicha NUMERIC(8) NOT NULL,
nombreCompleto VARCHAR NOT NULL,
telefono NUMERIC(10) NOT NULL,
correoElectronico VARCHAR NOT NULL,
fechaHoraIngreso TIMESTAMP,
FOREIGN KEY (idAdministrador) REFERENCES administrador(id)
);

CREATE TABLE IF NOT EXISTS huesped(
id NUMERIC(10) NOT NULL PRIMARY KEY,
idAdministrador NUMERIC(10) NOT NULL,
tipoDoumento VARCHAR NOT NULL,
nombreCompleto VARCHAR NOT NULL,
telefono NUMERIC(10) NOT NULL,
fechaNacimiento DATE NOT NULL,
ciudad VARCHAR NOT NULL,
direccion VARCHAR NOT NULL,
correoElectronico VARCHAR,
contactoEmermegncia NUMERIC(10) NOT NULL,
FOREIGN KEY(idAdministrador) REFERENCES administrador(id)
);

CREATE TABLE IF NOT EXISTS habitacion(
numeroHabitacion NUMERIC(3) NOT NULL PRIMARY KEY,
nit NUMERIC(10) NOT NULL,
camas NUMERIC(2) NOT NULL,
sabana NUMERIC(2) NOT NULL,
sobreSabana NUMERIC(2) NOT NULL,
almohada NUMERIC(4) NOT NULL,
cobija NUMERIC(2) NOT NULL,
cobertor NUMERIC(2) NOT NULL,
fular NUMERIC(2) NOT NULL,
cojin NUMERIC(2) NOT NULL,
toallaCuerpo NUMERIC(2) NOT NULL,
toallaCara NUMERIC(2) NOT NULL,
FOREIGN KEY(nit) REFERENCES hotel(nit)
);

CREATE TABLE IF NOT EXISTS reserva(
codigoReserva SERIAL NOT NULL PRIMARY KEY,
idAdministrador NUMERIC(10) NOT NULL,
idAprendiz NUMERIC(10) NOT NULL,
numeroHabitacion NUMERIC(3) NOT NULL,
idHuesped NUMERIC(10) NOT NULL,
tarifa SMALLINT NOT NULL,
cantidadDias NUMERIC(10) NOT NULL,
abono SMALLINT,
FOREIGN KEY(idAdministrador) REFERENCES administrador(id),
FOREIGN KEY(idAprendiz) REFERENCES aprendiz(id),
FOREIGN KEY(numeroHabitacion) REFERENCES habitacion(numeroHabitacion),
FOREIGN KEY(idHuesped) REFERENCES huesped(id)
);
