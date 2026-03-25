create database TIENDA_TEC

use TIENDA_TEC;

create table PRODUCTO (
	ProductoID INT IDENTITY(1,1) PRIMARY KEY,
	Descripcion VARCHAR (100) NOT NULL,
	Precio FLOAT NOT NULL,
	Stock INT NOT NULL
);

create table VENTA (
	VentaId INT IDENTITY (1,1) PRIMARY KEY,
	ProductoId INT NOT NULL,
	FechaVenta DATETIME NOT NULL,
	Cantidad INT NOT NULL,
	CONSTRAINT FK_VENTA_PRODUCTO
		FOREIGN KEY (ProductoId)
		REFERENCES PRODUCTO(ProductoId)
);

exec sp_rename
	'PRODUCTO.ProductoID',
	'ProductoId',
	'COLUMN';
INSERT INTO PRODUCTO (Descripcion, Precio, Stock)
VALUES ('Laptop Lenovo P52', 1200000, 10);
INSERT INTO PRODUCTO (Descripcion, Precio, Stock)
VALUES ('Mouse Razer', 35000, 50);
INSERT INTO PRODUCTO (Descripcion, Precio, Stock)
VALUES ('Teclado Logitech G105', 75000, 20);
INSERT INTO PRODUCTO (Descripcion, Precio, Stock)
VALUES ('Monitor Samsung UHD', 420000, 15);
INSERT INTO PRODUCTO (Descripcion, Precio, Stock)
VALUES ('External HDD 2TB', 85000, 32);

Select * from PRODUCTO 

update PRODUCTO 
SET Precio = Precio * 1.15;

select * from PRODUCTO

DELETE FROM PRODUCTO
WHERE Stock = 0;

Select * from PRODUCTO WHERE Precio BETWEEN 50000 and 500000;

select * from PRODUCTO WHERE Descripcion like '%Pro%';

SELECT SUM(Precio * Stock) As TotalInvertido from PRODUCTO

SELECT AVG(Precio) AS PrecioPromedio FROM PRODUCTO

CREATE PROCEDURE sp_CatalogoOrdenado 
AS 
SELECT *FROM PRODUCTO ORDER BY Precio DESC;

CREATE PROCEDURE sp_AlertaExistencias    
	@Limite int
	AS
	SELECT *FROM PRODUCTO
	WHERE Stock < @Limite
	ORDER BY Stock;


CREATE PROCEDURE sp_RegistrarTransaccion
	@ProductoId int,
	@Cantidad int
	AS
	INSERT INTO VENTA (ProductoId, Cantidad, FechaVenta)
	VALUES (@ProductoId, @Cantidad, GETDATE());

CREATE PROCEDURE sp_CambiarCosto
	@ProductoId int,    
	@NuevoValor float
	AS
	UPDATE PRODUCTO
	SET Precio = @NuevoValor
	WHERE ProductoId = @ProductoId;

	SELECT    
	P.ProductoId,
	P.Descripcion,    
	SUM(V.Cantidad) AS UnidadesVendidas
	FROM PRODUCTO P
	INNER JOIN VENTA V
	ON P.ProductoId = V.ProductoId
	GROUP BY P.ProductoId, P.Descripcion
	ORDER BY UnidadesVendidas DESC;