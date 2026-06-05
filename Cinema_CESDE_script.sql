
CREATE DATABASE cinemax_cesde;

USE cinemax_cesde;

-- Create table Categories ---

CREATE TABLE Categories(
	Id INT  NOT NULL IDENTITY,
	Name VARCHAR(100) NOT NULL,

	PRIMARY KEY (Id)
);

INSERT INTO Categories(Name)
VALUES
('Acción'),
('Comedia'),
('Drama'),
('Terror'),
('Ciencia Ficción'),
('Animación'),
('Romance'),
('Documental');

SELECT * FROM Categories;

-- Create table Languages --

CREATE TABLE Languages(
	Id INT NOT NULL IDENTITY,
	Code VARCHAR(35) NOT NULL,

	PRIMARY KEY  (Id)
);

INSERT INTO Languages
VALUES
('ES'),
('EN'),
('FR'),
('PT'),
('IT');

SELECT * FROM Languages

-- Create table Movies

CREATE TABLE Movies(
	Id INT NOT NULL IDENTITY,
	Name VARCHAR(100) NOT NULL,
	Description TEXT,
	Duration TIME,
	Year INT NOT NULL,
	CategoryId INT NOT NULL,
	LanguageId INT NOT NULL,

	PRIMARY KEY (Id),
	FOREIGN KEY (CategoryId) REFERENCES Categories(Id),
	FOREIGN KEY (LanguageId) REFERENCES Languages(Id)

);


INSERT INTO Movies
(
    Name,
    Description,
    Duration,
    Year,
    CategoryId,
    LanguageId
)
VALUES
(
    'Avatar',
    'Aventura en Pandora',
    '02:42:00',
    2009,
    5,
    2
),
(
    'Titanic',
    'Historia romantica en el Titanic',
    '03:14:00',
    1997,
    7,
    2
),
(
    'El Conjuro',
    'Pelicula de terror paranormal',
    '01:52:00',
    2013,
    4,
    2
),
(
    'Toy Story',
    'Aventura animada de juguetes',
    '01:21:00',
    1995,
    6,
    2
),
(
    'Rapidos y Furiosos',
    'Carreras y accion',
    '01:46:00',
    2001,
    1,
    2
);

SELECT * FROM Movies;

-- SALAS --

CREATE TABLE Salas(
	id INT PRIMARY KEY IDENTITY,
	nombre VARCHAR(50) NOT NULL UNIQUE,
	asientosDisponibles INT NOT NULL
	
);


INSERT INTO Salas
(
nombre,
asientosDisponibles
)
VALUES
('Sala 1',100),
('Sala 2',80),
('Sala 3',120),
('Sala VIP',40),
('Sala IMAX',200);

SELECT * FROM Salas

-- CLIENTES --

CREATE TABLE Clientes(
	id INT PRIMARY KEY IDENTITY,
	nombre VARCHAR(100),
	contacto VARCHAR(20),
	correo VARCHAR(100) UNIQUE
);


INSERT INTO Clientes
(
    nombre,
    contacto,
    correo
)
VALUES
(
    'Juan Pérez',
    '3001234567',
    'juan@email.com'
),
(
    'María Gómez',
    '3019876543',
    'maria@email.com'
),
(
    'Carlos Rodríguez',
    '3104567890',
    'carlos@email.com'
),
(
    'Ana Martínez',
    '3157891234',
    'ana@email.com'
),
(
    'Luis Hernández',
    '3206549871',
    'luis@email.com'
);

SELECT * FROM Clientes

-- BOLETO --  

CREATE TABLE Boletos(
	id INT PRIMARY KEY IDENTITY,
	idCliente INT NOT NULL,
	idSala INT NOT NULL,
	fila VARCHAR(2),
	numAsiento INT NOT NULL,
	referencia VARCHAR(100) NOT NULL,

	FOREIGN KEY (idCliente)
	REFERENCES Clientes(id),

	FOREIGN KEY (idSala)
	REFERENCES Salas(id)
);

SELECT * FROM Clientes

INSERT INTO Boletos
(
    idCliente,
    idSala,
    fila,
    numAsiento,
    referencia
)
VALUES
(1,1,'A',10,'BOL001'),
(2,2,'B',5,'BOL002'),
(3,1,'C',15,'BOL003'),
(4,4,'A',1,'BOL004'),
(5,5,'D',20,'BOL005');


SELECT * FROM Boletos

-- PAGOS --

CREATE TABLE Pagos(
	id INT PRIMARY KEY IDENTITY,
	idBoleto INT NOT NULL,
	total MONEY,
	fecha DATETIME,

	FOREIGN KEY (idBoleto)
	REFERENCES Boletos(id)
);

INSERT INTO Pagos
(
    idBoleto,
    total,
    fecha
)
VALUES
(1,25000,GETDATE()),
(2,18000,GETDATE()),
(3,25000,GETDATE()),
(4,35000,GETDATE()),
(5,40000,GETDATE());

SELECT * FROM Pagos

-----------------------------------------------------------------------------------------------

SELECT
    c.nombre AS Cliente,
    s.nombre AS Sala,
    b.referencia,
    p.total
FROM Pagos p
INNER JOIN Boletos b
    ON p.idBoleto = b.id
INNER JOIN Clientes c
    ON b.idCliente = c.id
INNER JOIN Salas s
    ON b.idSala = s.id;

-----------------------------------------------------------------------------------------------





--------------------------------------------


------------------------------------------------------ PROCEDIMIENTOS ALMACENADOS --------------------------------------------------------------------------------------------------------------

-- ConsultarPeliculas --

CREATE PROCEDURE ConsultarPeliculas
AS
BEGIN
	SELECT *
	FROM Movies;
END;

-- prueba-- ConsultarPeliculas -----

EXEC ConsultarPeliculas

------------------------------------
------- BuscarPelicula -------------

CREATE PROCEDURE BuscarPelicula
	@Id INT
AS
BEGIN
	SELECT *
	FROM Movies
	WHERE Id = @Id
END;

------- prueba ---- BuscarPelicula --------------------

EXEC BuscarPelicula 3;

-------------------------------------------------------
-------------------- InsertarPelicula ----------------

CREATE PROCEDURE InsertarPelicula
(
    @Name VARCHAR(100),
    @Description TEXT,
    @Duration TIME,
    @Year INT,
    @CategoryId INT,
    @LanguageId INT
)
AS
BEGIN

    INSERT INTO Movies
    (
        Name,
        Description,
        Duration,
        Year,
        CategoryId,
        LanguageId
    )
    VALUES
    (
        @Name,
        @Description,
        @Duration,
        @Year,
        @CategoryId,
        @LanguageId
    );

END;
---------------------------------------------------------------------------------------------------------
----------------------PRUEBA--InsertarPelicula-------------------------------

EXEC InsertarPelicula
@Name = 'Avatar 3: fuego y ceniza',
@Description = 'Fantasía postapocaliptica',
@Duration = '03:01:00',
@Year = 2019,
@CategoryId = 1,
@LanguageId = 2;

EXEC InsertarPelicula
@Name = 'Avengers: Doomsday',
@Description = 'Pelicula de Superheroes',
@Duration = '03:01:00',
@Year = 2026,
@CategoryId = 1,
@LanguageId = 2;



--------------------------------------------------------------------------------------------
--------------------------------- CrearCliente -----------------------------------------------------------
CREATE PROCEDURE CrearCliente
(
	@Nombre VARCHAR(100),
	@Contacto VARCHAR(20),
	@Correo VARCHAR(100)
)

AS
BEGIN

	INSERT INTO Clientes
	(
	nombre,
	contacto,
	correo
	)
	VALUES
	(
	@Nombre,
	@Contacto,
	@Correo
	);
END;
-----------------------------------------------------------------------------

EXEC CrearCliente
    @Nombre = 'Pedro Ramírez',
    @Contacto = '3115558899',
    @Correo = 'pedro@email.com';

	EXEC CrearCliente
	@Nombre = 'Alejandro Ayala',
	@contacto = '3224567896',
	@correo = 'alejo@mail.co';


-----------------------------------------------------------------------------
-- RegistrarBoleto --

CREATE PROCEDURE RegistrarBoleto
(
	@IdCliente INT,
	@IdSala INT,
	@Fila VARCHAR(2),
	@Asiento INT,
	@Referencia VARCHAR(100)
)

AS
BEGIN

	INSERT INTO Boletos
	(
		idCliente,
		idSala,
		fila,
		numAsiento,
		referencia
	)

	VALUES
	(
		@IdCliente,
		@IdSala,
		@Fila,
		@Asiento,
		@Referencia
	);

END;

------------------ prueba --- RegistrarBoleto ------------------------------------------------------------------------

EXEC RegistrarBoleto
    @IdCliente = 1,
    @IdSala = 2,
    @Fila = 'B',
    @Asiento = 15,
    @Referencia = 'BOL006';

	EXEC RegistrarBoleto
    @IdCliente = 2,
    @IdSala = 2,
    @Fila = 'B',
    @Asiento = 16,
    @Referencia = 'BOL007';

	EXEC RegistrarBoleto
    @IdCliente = 3,
    @IdSala = 2,
    @Fila = 'B',
    @Asiento = 17,
    @Referencia = 'BOL008'

------------------------------------------------------------------------


-- RegistrarPago --


CREATE PROCEDURE RegistrarPago
(
	@IdBoleto INT,
	@Total MONEY
)

AS
BEGIN

	INSERT INTO Pagos
	(
	idBoleto,
	total,
	fecha
	)

	VALUES
	(
		@IdBoleto,
		@Total,
		GETDATE()
	);
END;

---------- prueba -- RegistrarPago ------------------------------

EXEC RegistrarPago
    @IdBoleto = 6,
    @Total = 28000;

	EXEC RegistrarPago
    @IdBoleto = 7,
    @Total = 28000;

	EXEC RegistrarPago
    @IdBoleto = 8,
    @Total = 38999;

-----------------------------------------------------------------
----------------- CrearTicket -----------------------------------

CREATE PROCEDURE CrearTicket
AS
BEGIN

	SELECT
		c.nombre AS Cliente,
		s.nombre AS Sala,
		b.referencia,
		p.total,
		p.fecha
	FROM Pagos p
	INNER JOIN Boletos b
		ON p.idBoleto = b.id

	INNER JOIN Clientes c
		ON b.idCliente = c.id

	INNER JOIN Salas s
		ON b.idSala = s.id;

END;

EXEC CrearTicket
------------------------------------------------------------------------------------------------------------------



