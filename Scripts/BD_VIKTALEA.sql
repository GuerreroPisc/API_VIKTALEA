-- =============================================
-- BD_VIKTALEA - Script de creacion de esquema
-- Servidor: DESKTOP-7LBE810\SQLEXPRESS
-- =============================================

-- Crear la base de datos si no existe
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'BD_VIKTALEA')
BEGIN
    CREATE DATABASE BD_VIKTALEA;
END
GO

USE BD_VIKTALEA;
GO

-- =============================================
-- Tabla: Usuarios
-- =============================================
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Usuarios')
BEGIN
    CREATE TABLE Usuarios (
        Id           INT            IDENTITY(1,1)  NOT NULL,
        Username     NVARCHAR(50)                  NOT NULL,
        PasswordHash NVARCHAR(256)                 NOT NULL,
        IsActive     BIT                           NOT NULL  DEFAULT 1,
        CreatedAt    DATETIME2                     NOT NULL  DEFAULT GETUTCDATE(),
        CONSTRAINT PK_Usuarios        PRIMARY KEY (Id),
        CONSTRAINT UQ_Usuarios_Username UNIQUE (Username)
    );
END
GO

-- =============================================
-- NOTA SOBRE EL INSERT DEL USUARIO:
-- El hash BCrypt de la contrasena '123456' se genera
-- automaticamente al iniciar la aplicacion (seeder en Program.cs).
-- Al ejecutar la app por primera vez, se insertara:
--   Username:  76289810
--   Password:  123456  (almacenada como hash BCrypt)
--
-- Si prefieres insertar manualmente, ejecuta la app una vez,
-- luego consulta el hash generado con:
--   SELECT Username, PasswordHash FROM Usuarios WHERE Username = '76289810';
-- Y usa ese hash en el siguiente INSERT en otra BD si lo necesitas.
-- =============================================

-- Consulta de verificacion
SELECT Id, Username, PasswordHash, IsActive, CreatedAt
FROM Usuarios;
GO
