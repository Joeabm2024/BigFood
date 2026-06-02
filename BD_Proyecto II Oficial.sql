use master;


CREATE DATABASE ProyectoBigFoodOficial

ALTER DATABASE ProyectoBigFoodOficial SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
GO

drop database ProyectoBigFoodOficial

use ProyectoBigFoodOficial


-- Eliminación de tablas si existen
IF OBJECT_ID('Det_Facturas', 'U') IS NOT NULL DROP TABLE Det_Facturas;
IF OBJECT_ID('CuentasPorCobrar', 'U') IS NOT NULL DROP TABLE CuentasPorCobrar;
IF OBJECT_ID('Facturas', 'U') IS NOT NULL DROP TABLE Facturas;
IF OBJECT_ID('Productos', 'U') IS NOT NULL DROP TABLE Productos;
IF OBJECT_ID('Clientes', 'U') IS NOT NULL DROP TABLE Clientes;
IF OBJECT_ID('Bitacora', 'U') IS NOT NULL DROP TABLE Bitacora;
IF OBJECT_ID('Usuarios', 'U') IS NOT NULL DROP TABLE Usuarios;
GO

-- Crear tabla Usuarios con login como PRIMARY KEY
CREATE TABLE Usuarios (
    Id INT IDENTITY(1,1) PRIMARY KEY,  -- Clave primaria, autoincremental
    login VARCHAR(50) NOT NULL UNIQUE,  -- Login único
    password VARCHAR(50) NOT NULL,
    fechaRegistro DATETIME DEFAULT GETDATE(),
    estado VARCHAR(20) NOT NULL
);

-- Crear tabla Bitacora
CREATE TABLE Bitacoras (
	Id INT IDENTITY(1,1) PRIMARY KEY NOT NULL,
    Tabla VARCHAR(50) NOT NULL,
    Usuario VARCHAR(50) NOT NULL,        -- Referencia a Usuarios.login
    Maquina VARCHAR(100) NOT NULL,
    Fecha DATETIME NOT NULL,
    TipoMov VARCHAR(100) NOT NULL,
    Registro VARCHAR(500) NOT NULL,
    FOREIGN KEY (Usuario) REFERENCES Usuarios(login)
);
GO

-- Crear tabla Clientes
CREATE TABLE Clientes (
    cedulaLegal VARCHAR(100) PRIMARY KEY NOT NULL,
    tipoCedula VARCHAR(50) NOT NULL,
    NombreCompleto VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL,
    fechaRegistro DATETIME NOT NULL,
    estado VARCHAR(20) NOT NULL,
    Usuario VARCHAR(50) NOT NULL,       -- Referencia a Usuarios.login
    FOREIGN KEY (Usuario) REFERENCES Usuarios(login)
);
GO

-- Crear tabla Productos
CREATE TABLE Productos (
    CodigoInterno VARCHAR(100) PRIMARY KEY NOT NULL,
    CodigoBarra VARCHAR(100) NOT NULL,
    Descripcion VARCHAR(255) NOT NULL,
    PrecioVenta DECIMAL(12,2) NOT NULL,
    Descuento DECIMAL(12,2) NOT NULL,
    Impuesto DECIMAL(10,2) NOT NULL,
    UnidadMedida VARCHAR(50) NOT NULL,
    PrecioCompra DECIMAL(12,2) NOT NULL,
    Existencia INT NOT NULL,
    Usuario VARCHAR(50) NOT NULL,       -- Referencia a Usuarios.login
    FOREIGN KEY (Usuario) REFERENCES Usuarios(login)
);
GO

-- Crear tabla Facturas
CREATE TABLE Facturas (
    numFactura INT PRIMARY KEY IDENTITY(1,1),
    Fecha DATETIME NOT NULL,
    codCliente VARCHAR(100) NOT NULL,
    Subtotal DECIMAL(12,2),
    MontoDescuento DECIMAL(10,2),
    MontoImpuesto DECIMAL(10,2),
    Total DECIMAL(12,2),
    estado VARCHAR(20) NOT NULL,
    Usuario VARCHAR(50) NOT NULL,       -- Referencia a Usuarios.login
    TipoPago VARCHAR(50) NOT NULL,
    Condicion VARCHAR(50) NOT NULL,
    FOREIGN KEY (codCliente) REFERENCES Clientes(cedulaLegal),
    FOREIGN KEY (Usuario) REFERENCES Usuarios(login)
);
GO

-- Crear tabla Det_Facturas
CREATE TABLE Det_Facturas (
    numFactura INT NOT NULL,
    codInterno VARCHAR(100) NOT NULL,
    cantidad INT NOT NULL,
    PrecioUnitario DECIMAL(12,2) NOT NULL,
    Subtotal DECIMAL(12,2),
    PorImp DECIMAL(10,2) NOT NULL,
    PorDes DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (numFactura, codInterno),
    FOREIGN KEY (numFactura) REFERENCES Facturas(numFactura),
    FOREIGN KEY (codInterno) REFERENCES Productos(CodigoInterno)
);
GO

-- Crear tabla CuentasPorCobrar
CREATE TABLE CuentasPorCobrar (
    numFactura INT NOT NULL,
    codCliente VARCHAR(100) NOT NULL,
	FechaFactura DATETIME NOT NULL,
    FechaRegistro DATETIME NOT NULL,
    MontoFactura DECIMAL(12,2) NOT NULL,
	Usuario VARCHAR(50) NOT NULL,
    estado VARCHAR(20) NOT NULL,
    PRIMARY KEY (numFactura, codCliente),
    FOREIGN KEY (numFactura) REFERENCES Facturas(numFactura),
    FOREIGN KEY (codCliente) REFERENCES Clientes(cedulaLegal),
	FOREIGN KEY (Usuario) REFERENCES Usuarios(login)
);
GO


INSERT INTO Usuarios (login, password, estado)
VALUES ('user', 'user', 'Activo');
GO

select * from Usuarios

select * from Clientes;
select * from Productos;
select * from Facturas
select * from Det_Facturas