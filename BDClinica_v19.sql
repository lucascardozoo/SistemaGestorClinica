USE [master]
GO
/****** Object:  Database [BDClinica]    Script Date: 30/06/2025 07:29:10 a. m. ******/
CREATE DATABASE [BDClinica]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'BDClinica', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL15.SQLEXPRESS\MSSQL\DATA\BDClinica.mdf' , SIZE = 8192KB , MAXSIZE = UNLIMITED, FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'BDClinica_log', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL15.SQLEXPRESS\MSSQL\DATA\BDClinica_log.ldf' , SIZE = 8192KB , MAXSIZE = 2048GB , FILEGROWTH = 65536KB )
 WITH CATALOG_COLLATION = DATABASE_DEFAULT
GO
ALTER DATABASE [BDClinica] SET COMPATIBILITY_LEVEL = 150
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [BDClinica].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [BDClinica] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [BDClinica] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [BDClinica] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [BDClinica] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [BDClinica] SET ARITHABORT OFF 
GO
ALTER DATABASE [BDClinica] SET AUTO_CLOSE ON 
GO
ALTER DATABASE [BDClinica] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [BDClinica] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [BDClinica] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [BDClinica] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [BDClinica] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [BDClinica] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [BDClinica] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [BDClinica] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [BDClinica] SET  ENABLE_BROKER 
GO
ALTER DATABASE [BDClinica] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [BDClinica] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [BDClinica] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [BDClinica] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [BDClinica] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [BDClinica] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [BDClinica] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [BDClinica] SET RECOVERY SIMPLE 
GO
ALTER DATABASE [BDClinica] SET  MULTI_USER 
GO
ALTER DATABASE [BDClinica] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [BDClinica] SET DB_CHAINING OFF 
GO
ALTER DATABASE [BDClinica] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [BDClinica] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [BDClinica] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [BDClinica] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO
ALTER DATABASE [BDClinica] SET QUERY_STORE = OFF
GO
USE [BDClinica]
GO
/****** Object:  Table [dbo].[administradores]    Script Date: 30/06/2025 07:29:10 a. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[administradores](
	[id_admin] [int] NOT NULL,
	[nombre] [varchar](50) NOT NULL,
	[contrasenia] [varchar](50) NOT NULL,
 CONSTRAINT [PK_administradores] PRIMARY KEY CLUSTERED 
(
	[id_admin] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[especialidades_medicas]    Script Date: 30/06/2025 07:29:10 a. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[especialidades_medicas](
	[iDEspecialidades] [int] IDENTITY(1,1) NOT NULL,
	[Nombre_Especialidades] [varchar](100) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[iDEspecialidades] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[localidades]    Script Date: 30/06/2025 07:29:10 a. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[localidades](
	[IDLocalidades] [int] IDENTITY(1,1) NOT NULL,
	[id_provincia] [int] NOT NULL,
	[localidad] [varchar](255) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IDLocalidades] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[medicos]    Script Date: 30/06/2025 07:29:10 a. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[medicos](
	[Legajo_Med] [int] NOT NULL,
	[DNI] [varchar](11) NOT NULL,
	[Nombre] [varchar](30) NOT NULL,
	[Apellido] [varchar](30) NOT NULL,
	[Sexo] [char](1) NOT NULL,
	[Nacionalidad] [int] NOT NULL,
	[FechaNacimiento] [date] NOT NULL,
	[Direccion] [varchar](255) NOT NULL,
	[Cod_Provincia_Med] [int] NOT NULL,
	[Cod_Localidad_Med] [int] NOT NULL,
	[CorreoElectronico] [varchar](150) NOT NULL,
	[Telefono] [varchar](50) NOT NULL,
	[Cod_Especialidad_Med] [int] NOT NULL,
	[Dias] [varchar](255) NOT NULL,
	[Horario] [varchar](255) NOT NULL,
	[Usuario] [varchar](100) NOT NULL,
	[Contraseña] [varchar](100) NOT NULL,
	[Activo] [bit] NOT NULL,
 CONSTRAINT [PK_Medicos] PRIMARY KEY CLUSTERED 
(
	[Legajo_Med] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[pacientes]    Script Date: 30/06/2025 07:29:10 a. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[pacientes](
	[DNI] [varchar](11) NOT NULL,
	[Nombre] [varchar](30) NOT NULL,
	[Apellido] [varchar](30) NOT NULL,
	[IDPais] [int] NOT NULL,
	[FechaNacimiento] [date] NOT NULL,
	[Direccion] [varchar](255) NOT NULL,
	[Cod_Provincia_Pac] [int] NOT NULL,
	[Cod_Localidad_Pac] [int] NOT NULL,
	[CorreoElectronico] [varchar](150) NOT NULL,
	[Telefono] [varchar](50) NOT NULL,
	[Sexo] [char](1) NOT NULL,
	[Estado] [bit] NOT NULL,
 CONSTRAINT [PK__paciente__C035B8DCAB549BB2] PRIMARY KEY CLUSTERED 
(
	[DNI] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[paises]    Script Date: 30/06/2025 07:29:10 a. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[paises](
	[IDPais] [int] IDENTITY(1,1) NOT NULL,
	[NombrePais] [varchar](80) NULL,
PRIMARY KEY CLUSTERED 
(
	[IDPais] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[provincias]    Script Date: 30/06/2025 07:29:10 a. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[provincias](
	[IDProvincias] [int] IDENTITY(1,1) NOT NULL,
	[Provincia] [varchar](255) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IDProvincias] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[turnos]    Script Date: 30/06/2025 07:29:10 a. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[turnos](
	[Cod_Turno] [int] IDENTITY(1,1) NOT NULL,
	[Legajo_MedXPer] [int] NOT NULL,
	[DNI_PacXPer] [varchar](11) NOT NULL,
	[Especialidad_Turno] [varchar](50) NOT NULL,
	[FechaTurno] [date] NOT NULL,
	[HoraTurno] [varchar](5) NOT NULL,
	[Asistencia] [bit] NULL,
	[Activo] [bit] NULL,
	[Observaciones] [varchar](150) NULL,
 CONSTRAINT [PK_turnos] PRIMARY KEY CLUSTERED 
(
	[Cod_Turno] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
INSERT [dbo].[administradores] ([id_admin], [nombre], [contrasenia]) VALUES (1, N'admin', N'1234')
GO
INSERT [dbo].[administradores] ([id_admin], [nombre], [contrasenia]) VALUES (2, N'admin1', N'4321')
GO
SET IDENTITY_INSERT [dbo].[especialidades_medicas] ON 
GO
INSERT [dbo].[especialidades_medicas] ([iDEspecialidades], [Nombre_Especialidades]) VALUES (1, N'Medicina General')
GO
INSERT [dbo].[especialidades_medicas] ([iDEspecialidades], [Nombre_Especialidades]) VALUES (2, N'Pediatría')
GO
INSERT [dbo].[especialidades_medicas] ([iDEspecialidades], [Nombre_Especialidades]) VALUES (3, N'Cardiología')
GO
INSERT [dbo].[especialidades_medicas] ([iDEspecialidades], [Nombre_Especialidades]) VALUES (4, N'Dermatología')
GO
INSERT [dbo].[especialidades_medicas] ([iDEspecialidades], [Nombre_Especialidades]) VALUES (5, N'Ginecología')
GO
INSERT [dbo].[especialidades_medicas] ([iDEspecialidades], [Nombre_Especialidades]) VALUES (6, N'Neurología')
GO
INSERT [dbo].[especialidades_medicas] ([iDEspecialidades], [Nombre_Especialidades]) VALUES (7, N'Oncología')
GO
INSERT [dbo].[especialidades_medicas] ([iDEspecialidades], [Nombre_Especialidades]) VALUES (8, N'Psiquiatría')
GO
INSERT [dbo].[especialidades_medicas] ([iDEspecialidades], [Nombre_Especialidades]) VALUES (9, N'Traumatología')
GO
INSERT [dbo].[especialidades_medicas] ([iDEspecialidades], [Nombre_Especialidades]) VALUES (10, N'Oftalmología')
GO
INSERT [dbo].[especialidades_medicas] ([iDEspecialidades], [Nombre_Especialidades]) VALUES (11, N'Otorrinolaringología')
GO
INSERT [dbo].[especialidades_medicas] ([iDEspecialidades], [Nombre_Especialidades]) VALUES (12, N'Endocrinología')
GO
INSERT [dbo].[especialidades_medicas] ([iDEspecialidades], [Nombre_Especialidades]) VALUES (13, N'Gastroenterología')
GO
INSERT [dbo].[especialidades_medicas] ([iDEspecialidades], [Nombre_Especialidades]) VALUES (14, N'Neumología')
GO
INSERT [dbo].[especialidades_medicas] ([iDEspecialidades], [Nombre_Especialidades]) VALUES (15, N'Urología')
GO
INSERT [dbo].[especialidades_medicas] ([iDEspecialidades], [Nombre_Especialidades]) VALUES (16, N'Nefrología')
GO
INSERT [dbo].[especialidades_medicas] ([iDEspecialidades], [Nombre_Especialidades]) VALUES (17, N'Reumatología')
GO
INSERT [dbo].[especialidades_medicas] ([iDEspecialidades], [Nombre_Especialidades]) VALUES (18, N'Cirugía General')
GO
INSERT [dbo].[especialidades_medicas] ([iDEspecialidades], [Nombre_Especialidades]) VALUES (19, N'Cirugía Plástica')
GO
INSERT [dbo].[especialidades_medicas] ([iDEspecialidades], [Nombre_Especialidades]) VALUES (20, N'Cirugía Cardiovascular')
GO
INSERT [dbo].[especialidades_medicas] ([iDEspecialidades], [Nombre_Especialidades]) VALUES (21, N'Anestesiología')
GO
INSERT [dbo].[especialidades_medicas] ([iDEspecialidades], [Nombre_Especialidades]) VALUES (22, N'Hematología')
GO
INSERT [dbo].[especialidades_medicas] ([iDEspecialidades], [Nombre_Especialidades]) VALUES (23, N'Infectología')
GO
INSERT [dbo].[especialidades_medicas] ([iDEspecialidades], [Nombre_Especialidades]) VALUES (24, N'Medicina Interna')
GO
INSERT [dbo].[especialidades_medicas] ([iDEspecialidades], [Nombre_Especialidades]) VALUES (25, N'Geriatría')
GO
SET IDENTITY_INSERT [dbo].[especialidades_medicas] OFF
GO
SET IDENTITY_INSERT [dbo].[localidades] ON 
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (1, 1, N'25 de Mayo')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (2, 1, N'3 de febrero')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (3, 1, N'A. Alsina')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (4, 1, N'A. Gonzáles Cháves')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (5, 1, N'Aguas Verdes')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (6, 1, N'Alberti')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (7, 1, N'Arrecifes')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (8, 1, N'Ayacucho')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (9, 1, N'Azul')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (10, 1, N'Bahía Blanca')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (11, 1, N'Balcarce')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (12, 1, N'Baradero')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (13, 1, N'Benito Juárez')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (14, 1, N'Berisso')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (15, 1, N'Bolívar')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (16, 2, N'11 de Septiembre')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (17, 2, N'20 de Junio')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (18, 2, N'25 de Mayo')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (19, 2, N'Acassuso')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (20, 2, N'Adrogué')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (21, 2, N'Aldo Bonzi')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (22, 2, N'Área Reserva Cinturón Ecológico')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (23, 2, N'Avellaneda')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (24, 2, N'Banfield')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (25, 2, N'Barrio Parque')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (26, 2, N'Barrio Santa Teresita')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (27, 2, N'Beccar')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (28, 2, N'Bella Vista')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (29, 2, N'Berazategui')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (30, 2, N'Bernal Este')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (31, 3, N'Agronomía')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (32, 3, N'Almagro')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (33, 3, N'Balvanera')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (34, 3, N'Barracas')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (35, 3, N'Belgrano')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (36, 3, N'Boca')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (37, 3, N'Boedo')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (38, 3, N'Caballito')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (39, 3, N'Chacarita')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (40, 3, N'Coghlan')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (41, 3, N'Colegiales')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (42, 3, N'Constitución')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (43, 3, N'Flores')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (44, 3, N'Floresta')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (45, 3, N'La Paternal')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (46, 4, N'Aconquija')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (47, 4, N'Ancasti')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (48, 4, N'Andalgalá')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (49, 4, N'Antofagasta')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (50, 4, N'Belén')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (51, 4, N'Capayán')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (52, 4, N'Capital')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (53, 4, N'Capital 4')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (54, 4, N'Corral Quemado')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (55, 4, N'El Alto')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (56, 4, N'El Rodeo')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (57, 4, N'F.Mamerto Esquiú')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (58, 4, N'Fiambalá')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (59, 4, N'Hualfín')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (60, 4, N'Huillapima')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (61, 5, N'Aviá Teraí')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (62, 5, N'Barranqueras')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (63, 5, N'Basail')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (64, 5, N'Campo Largo')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (65, 5, N'Capital')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (66, 5, N'Capitán Solari')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (67, 5, N'Charadai')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (68, 5, N'Charata')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (69, 5, N'Chorotis')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (70, 5, N'Ciervo Petiso')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (71, 5, N'Colonia Benítez')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (72, 5, N'Colonia Elisa')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (73, 5, N'Colonia Popular')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (74, 5, N'Coronel Du Graty')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (75, 5, N'Colonia Benítez')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (76, 6, N'Aldea Apeleg')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (77, 6, N'Aldea Beleiro')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (78, 6, N'Aldea Epulef')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (79, 6, N'Alto Río Sengerr')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (80, 6, N'Buen Pasto')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (81, 6, N'Camarones')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (82, 6, N'Carrenleufú')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (83, 6, N'Cholila')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (84, 6, N'Colonia Centinela')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (85, 6, N'Colan Conhué')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (86, 6, N'Comodoro Rivadavia')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (87, 6, N'Corcovado')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (88, 6, N'Cushamen')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (89, 6, N'Dique F. Ameghino')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (90, 6, N'Dolavón')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (91, 7, N'Achiras')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (92, 7, N'Adelia Maria')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (93, 7, N'Agua de Oro')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (94, 7, N'Alcira Gigena')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (95, 7, N'Aldea Santa Maria')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (96, 7, N'Alejandro Roca')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (97, 7, N'Alejo Ledesma')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (98, 7, N'Alicia')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (99, 7, N'Almafuerte')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (100, 7, N'Alpa Corral')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (101, 7, N'Alta Gracia')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (102, 7, N'Alto Alegre')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (103, 7, N'Alto de Los Quebrachos')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (104, 7, N'Altos de Chipion')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (105, 7, N'Amboy')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (106, 8, N'Alvear')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (107, 8, N'Bella Vista')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (108, 8, N'Berón de Astrada')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (109, 8, N'Bonpland')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (110, 8, N'Caá Cati')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (111, 8, N'Capital')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (112, 8, N'Chavarría')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (113, 8, N'Col. C. Pellegrini')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (114, 8, N'Col. Libertad')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (115, 8, N'Col. Liebig')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (116, 8, N'Col. Sta Rosa')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (117, 8, N'Concepción')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (118, 8, N'Cruz de Los Milagros')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (119, 8, N'Curuzú-Cuatiá')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (120, 8, N'Empedrado')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (121, 9, N'Alarcón')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (122, 9, N'Alcaraz')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (123, 9, N'Alcaraz N.')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (124, 9, N'Alcaraz S.')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (125, 9, N'Aldea Asunción')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (126, 9, N'Aldea Brasilera')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (127, 9, N'Aldea Elgenfeld')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (128, 9, N'Aldea Grapschental')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (129, 9, N'Aldea Ma. Luisa')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (130, 9, N'Aldea Protestante')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (131, 9, N'Aldea Salto')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (132, 9, N'Aldea San Antonio (G)')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (133, 9, N'Aldea San Antonio (P)')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (134, 9, N'Aldea 19')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (135, 9, N'Aldea San Miguel')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (136, 10, N'Buena Vista')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (137, 10, N'Clorinda')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (138, 10, N'Col. Pastoril')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (139, 10, N'Cte. Fontana')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (140, 10, N'El Colorado')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (141, 10, N'El Espinillo')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (142, 10, N'Estanislao Del Campo')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (143, 10, N'Distrito 10')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (144, 10, N'Fortín Lugones')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (145, 10, N'Gral. Lucio V. Mansilla')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (146, 10, N'Gral. Manuel Belgrano')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (147, 10, N'Gral. Mosconi')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (148, 10, N'Gran Guardia')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (149, 10, N'Herradura')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (150, 10, N'Ibarreta')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (151, 11, N'Abdon Castro Tolay')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (152, 11, N'Abra Pampa')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (153, 11, N'Abralaite')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (154, 11, N'Aguas Calientes')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (155, 11, N'Arrayanal')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (156, 11, N'Barrios')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (157, 11, N'Caimancito')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (158, 11, N'Calilegua')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (159, 11, N'Cangrejillos')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (160, 11, N'Caspala')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (161, 11, N'Catuá')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (162, 11, N'Cieneguillas')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (163, 11, N'Coranzulli')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (164, 11, N'Cusi-Cusi')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (165, 11, N'El Aguilar')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (166, 12, N'Abramo')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (167, 12, N'Adolfo Van Praet')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (168, 12, N'Agustoni')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (169, 12, N'Algarrobo del Aguila')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (170, 12, N'Alpachiri')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (171, 12, N'Alta Italia')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (172, 12, N'Anguil')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (173, 12, N'Arata')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (174, 12, N'Ataliva Roca')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (175, 12, N'Bernardo Larroude')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (176, 12, N'Bernasconi')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (177, 12, N'Caleufú')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (178, 12, N'Carro Quemado')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (179, 12, N'Catriló')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (180, 12, N'Ceballos')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (181, 13, N'Arauco')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (182, 13, N'Capital')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (183, 13, N'Castro Barros')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (184, 13, N'Chamical')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (185, 13, N'Chilecito')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (186, 13, N'Coronel F. Varela')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (187, 13, N'Famatina')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (188, 13, N'Gral. A.V.Peñaloza')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (189, 13, N'Gral. Belgrano')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (190, 13, N'Gral. J.F. Quiroga')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (191, 13, N'Gral. Lamadrid')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (192, 13, N'Gral. Ocampo')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (193, 13, N'Gral. San Martín')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (194, 13, N'Independencia')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (195, 13, N'Rosario Penaloza')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (196, 14, N'Capital')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (197, 14, N'Chacras de Coria')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (198, 14, N'Dorrego')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (199, 14, N'Gllen')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (200, 14, N'Godoy Cruz')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (201, 14, N'Gral. Alvear')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (202, 14, N'Guaymallén')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (203, 14, N'Junín')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (204, 14, N'La Paz')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (205, 14, N'Las Heras')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (206, 14, N'Lavalle')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (207, 14, N'Luján')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (208, 14, N'Luján De Cuyo')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (209, 14, N'Maipú')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (210, 14, N'Malargüe')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (211, 15, N'Alba Posse')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (212, 15, N'Almafuerte')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (213, 15, N'Apóstoles')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (214, 15, N'Aristóbulo Del Valle')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (215, 15, N'Arroyo Del Medio')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (216, 15, N'Azara')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (217, 15, N'Bdo. De Irigoyen')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (218, 15, N'Bonpland')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (219, 15, N'Caá Yari')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (220, 15, N'Campo Grande')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (221, 15, N'Campo Ramón')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (222, 15, N'Campo Viera')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (223, 15, N'Candelaria')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (224, 15, N'Capioví')
GO
INSERT [dbo].[localidades] ([IDLocalidades], [id_provincia], [localidad]) VALUES (225, 15, N'Caraguatay')
GO
SET IDENTITY_INSERT [dbo].[localidades] OFF
GO
INSERT [dbo].[medicos] ([Legajo_Med], [DNI], [Nombre], [Apellido], [Sexo], [Nacionalidad], [FechaNacimiento], [Direccion], [Cod_Provincia_Med], [Cod_Localidad_Med], [CorreoElectronico], [Telefono], [Cod_Especialidad_Med], [Dias], [Horario], [Usuario], [Contraseña], [Activo]) VALUES (1, N'11111111', N'Juan', N'Perez', N'M', 10, CAST(N'1986-07-07' AS Date), N'Direccion 123', 1, 9, N'juanperez@correo.com', N'1122334455', 1, N'Martes', N'10:00', N'perez', N'perez123', 1)
GO
INSERT [dbo].[medicos] ([Legajo_Med], [DNI], [Nombre], [Apellido], [Sexo], [Nacionalidad], [FechaNacimiento], [Direccion], [Cod_Provincia_Med], [Cod_Localidad_Med], [CorreoElectronico], [Telefono], [Cod_Especialidad_Med], [Dias], [Horario], [Usuario], [Contraseña], [Activo]) VALUES (2, N'22222222', N'Ana', N'Gomez', N'F', 14, CAST(N'1985-03-15' AS Date), N'Calle Falsa 123', 2, 21, N'anagomez@correo.com', N'1133445566', 2, N'Miercoles', N'12:00', N'gomeza', N'ana12345', 1)
GO
INSERT [dbo].[medicos] ([Legajo_Med], [DNI], [Nombre], [Apellido], [Sexo], [Nacionalidad], [FechaNacimiento], [Direccion], [Cod_Provincia_Med], [Cod_Localidad_Med], [CorreoElectronico], [Telefono], [Cod_Especialidad_Med], [Dias], [Horario], [Usuario], [Contraseña], [Activo]) VALUES (3, N'33333333', N'Carlos', N'Lopez', N'M', 7, CAST(N'1978-11-22' AS Date), N'Av. Libertador 456', 3, 36, N'clopez@correo.com', N'1166554433', 3, N'Viernes', N'14:00', N'clopez', N'carlos321', 1)
GO
INSERT [dbo].[medicos] ([Legajo_Med], [DNI], [Nombre], [Apellido], [Sexo], [Nacionalidad], [FechaNacimiento], [Direccion], [Cod_Provincia_Med], [Cod_Localidad_Med], [CorreoElectronico], [Telefono], [Cod_Especialidad_Med], [Dias], [Horario], [Usuario], [Contraseña], [Activo]) VALUES (4, N'44444444', N'Lucia', N'Martinez', N'F', 1, CAST(N'1990-05-08' AS Date), N'Paso 123', 4, 51, N'lmartinez@correo.com', N'1177889900', 4, N'Jueves', N'08:00', N'lmartinez', N'lucia2020', 1)
GO
INSERT [dbo].[medicos] ([Legajo_Med], [DNI], [Nombre], [Apellido], [Sexo], [Nacionalidad], [FechaNacimiento], [Direccion], [Cod_Provincia_Med], [Cod_Localidad_Med], [CorreoElectronico], [Telefono], [Cod_Especialidad_Med], [Dias], [Horario], [Usuario], [Contraseña], [Activo]) VALUES (5, N'55555555', N'Federico', N'Ruiz', N'M', 8, CAST(N'1982-12-01' AS Date), N'San Juan 987', 5, 66, N'fruiz@correo.com', N'1122337788', 5, N'Lunes', N'09:00', N'fruiz', N'fede2022', 1)
GO
INSERT [dbo].[medicos] ([Legajo_Med], [DNI], [Nombre], [Apellido], [Sexo], [Nacionalidad], [FechaNacimiento], [Direccion], [Cod_Provincia_Med], [Cod_Localidad_Med], [CorreoElectronico], [Telefono], [Cod_Especialidad_Med], [Dias], [Horario], [Usuario], [Contraseña], [Activo]) VALUES (6, N'66666666', N'Valeria', N'Fernandez', N'F', 6, CAST(N'1975-07-30' AS Date), N'Corrientes 555', 6, 81, N'vfernandez@correo.com', N'1100223344', 6, N'Martes', N'16:00', N'vfernan', N'valfer123', 1)
GO
INSERT [dbo].[medicos] ([Legajo_Med], [DNI], [Nombre], [Apellido], [Sexo], [Nacionalidad], [FechaNacimiento], [Direccion], [Cod_Provincia_Med], [Cod_Localidad_Med], [CorreoElectronico], [Telefono], [Cod_Especialidad_Med], [Dias], [Horario], [Usuario], [Contraseña], [Activo]) VALUES (7, N'77777777', N'Matias', N'Sosa', N'M', 9, CAST(N'1988-09-17' AS Date), N'Lavalle 432', 7, 99, N'msosa@correo.com', N'1144112233', 7, N'Miercoles', N'15:00', N'msosa', N'matias456', 1)
GO
INSERT [dbo].[medicos] ([Legajo_Med], [DNI], [Nombre], [Apellido], [Sexo], [Nacionalidad], [FechaNacimiento], [Direccion], [Cod_Provincia_Med], [Cod_Localidad_Med], [CorreoElectronico], [Telefono], [Cod_Especialidad_Med], [Dias], [Horario], [Usuario], [Contraseña], [Activo]) VALUES (8, N'88888888', N'Camila', N'Mendez', N'F', 2, CAST(N'1993-02-10' AS Date), N'Salta 1100', 8, 114, N'cmendez@correo.com', N'1166991122', 8, N'Miercoles', N'10:00', N'cmendez', N'cami2025', 1)
GO
INSERT [dbo].[medicos] ([Legajo_Med], [DNI], [Nombre], [Apellido], [Sexo], [Nacionalidad], [FechaNacimiento], [Direccion], [Cod_Provincia_Med], [Cod_Localidad_Med], [CorreoElectronico], [Telefono], [Cod_Especialidad_Med], [Dias], [Horario], [Usuario], [Contraseña], [Activo]) VALUES (9, N'99999999', N'Javier', N'Alvarez', N'M', 3, CAST(N'1980-06-01' AS Date), N'Av. Rivadavia 8000', 9, 128, N'jalvarez@correo.com', N'1188776655', 9, N'Lunes', N'13:00', N'jalvarez', N'javi78940', 1)
GO
INSERT [dbo].[medicos] ([Legajo_Med], [DNI], [Nombre], [Apellido], [Sexo], [Nacionalidad], [FechaNacimiento], [Direccion], [Cod_Provincia_Med], [Cod_Localidad_Med], [CorreoElectronico], [Telefono], [Cod_Especialidad_Med], [Dias], [Horario], [Usuario], [Contraseña], [Activo]) VALUES (10, N'10101010', N'Paula', N'Rojas', N'F', 5, CAST(N'1991-10-20' AS Date), N'Independencia 321', 10, 141, N'projas@correo.com', N'1155667788', 10, N'Martes', N'16:00', N'projas', N'paular123', 1)
GO
INSERT [dbo].[medicos] ([Legajo_Med], [DNI], [Nombre], [Apellido], [Sexo], [Nacionalidad], [FechaNacimiento], [Direccion], [Cod_Provincia_Med], [Cod_Localidad_Med], [CorreoElectronico], [Telefono], [Cod_Especialidad_Med], [Dias], [Horario], [Usuario], [Contraseña], [Activo]) VALUES (11, N'11111112', N'Sebastian', N'Molina', N'M', 4, CAST(N'1983-04-25' AS Date), N'Catamarca 234', 11, 163, N'smolina@correo.com', N'1133224455', 2, N'Viernes', N'11:00', N'smolina', N'sebas456', 1)
GO
INSERT [dbo].[medicos] ([Legajo_Med], [DNI], [Nombre], [Apellido], [Sexo], [Nacionalidad], [FechaNacimiento], [Direccion], [Cod_Provincia_Med], [Cod_Localidad_Med], [CorreoElectronico], [Telefono], [Cod_Especialidad_Med], [Dias], [Horario], [Usuario], [Contraseña], [Activo]) VALUES (12, N'12121212', N'Romina', N'Castro', N'F', 6, CAST(N'1992-01-17' AS Date), N'Misiones 567', 12, 177, N'rcastro@correo.com', N'1177112233', 4, N'Jueves', N'10:30', N'rcastro', N'romi321369', 1)
GO
INSERT [dbo].[medicos] ([Legajo_Med], [DNI], [Nombre], [Apellido], [Sexo], [Nacionalidad], [FechaNacimiento], [Direccion], [Cod_Provincia_Med], [Cod_Localidad_Med], [CorreoElectronico], [Telefono], [Cod_Especialidad_Med], [Dias], [Horario], [Usuario], [Contraseña], [Activo]) VALUES (13, N'13131313', N'Esteban', N'Silva', N'M', 1, CAST(N'1979-08-12' AS Date), N'Santiago del Estero 678', 13, 189, N'esilva@correo.com', N'1166557788', 1, N'Martes', N'17:00', N'esilva', N'esteban159', 1)
GO
INSERT [dbo].[medicos] ([Legajo_Med], [DNI], [Nombre], [Apellido], [Sexo], [Nacionalidad], [FechaNacimiento], [Direccion], [Cod_Provincia_Med], [Cod_Localidad_Med], [CorreoElectronico], [Telefono], [Cod_Especialidad_Med], [Dias], [Horario], [Usuario], [Contraseña], [Activo]) VALUES (14, N'14141414', N'Melina', N'Bravo', N'F', 2, CAST(N'1986-12-05' AS Date), N'Formosa 890', 14, 202, N'mbravo@correo.com', N'1188990011', 3, N'Lunes', N'09:30', N'mbravo', N'melina456', 1)
GO
INSERT [dbo].[medicos] ([Legajo_Med], [DNI], [Nombre], [Apellido], [Sexo], [Nacionalidad], [FechaNacimiento], [Direccion], [Cod_Provincia_Med], [Cod_Localidad_Med], [CorreoElectronico], [Telefono], [Cod_Especialidad_Med], [Dias], [Horario], [Usuario], [Contraseña], [Activo]) VALUES (15, N'15151515', N'Gustavo', N'Torres', N'M', 7, CAST(N'1976-06-30' AS Date), N'Entre Ríos 910', 15, 217, N'gtorres@correo.com', N'1199223344', 5, N'Viernes', N'13:00', N'gtorres', N'gus123400', 1)
GO
INSERT [dbo].[pacientes] ([DNI], [Nombre], [Apellido], [IDPais], [FechaNacimiento], [Direccion], [Cod_Provincia_Pac], [Cod_Localidad_Pac], [CorreoElectronico], [Telefono], [Sexo], [Estado]) VALUES (N'17171717', N'Marina', N'Dominguez', 3, CAST(N'1992-03-12' AS Date), N'Bulnes 550', 6, 80, N'mdominguez@correo.com', N'1144556677', N'F', 1)
GO
INSERT [dbo].[pacientes] ([DNI], [Nombre], [Apellido], [IDPais], [FechaNacimiento], [Direccion], [Cod_Provincia_Pac], [Cod_Localidad_Pac], [CorreoElectronico], [Telefono], [Sexo], [Estado]) VALUES (N'18181818', N'Franco', N'Molina', 4, CAST(N'1986-12-25' AS Date), N'Roca 234', 7, 102, N'fmolina@correo.com', N'1122446688', N'M', 1)
GO
INSERT [dbo].[pacientes] ([DNI], [Nombre], [Apellido], [IDPais], [FechaNacimiento], [Direccion], [Cod_Provincia_Pac], [Cod_Localidad_Pac], [CorreoElectronico], [Telefono], [Sexo], [Estado]) VALUES (N'19191919', N'Carla', N'Salinas', 2, CAST(N'1998-01-19' AS Date), N'La Rioja 1010', 8, 116, N'csalinas@correo.com', N'1133665544', N'F', 1)
GO
INSERT [dbo].[pacientes] ([DNI], [Nombre], [Apellido], [IDPais], [FechaNacimiento], [Direccion], [Cod_Provincia_Pac], [Cod_Localidad_Pac], [CorreoElectronico], [Telefono], [Sexo], [Estado]) VALUES (N'20202020', N'Lucas', N'Vega', 5, CAST(N'1991-07-07' AS Date), N'Belgrano 999', 9, 133, N'lvega@correo.com', N'1155772233', N'M', 1)
GO
INSERT [dbo].[pacientes] ([DNI], [Nombre], [Apellido], [IDPais], [FechaNacimiento], [Direccion], [Cod_Provincia_Pac], [Cod_Localidad_Pac], [CorreoElectronico], [Telefono], [Sexo], [Estado]) VALUES (N'21212121', N'Sofía', N'Ibarra', 1, CAST(N'1996-05-30' AS Date), N'Dean Funes 312', 10, 148, N'sibarra@correo.com', N'1199775566', N'F', 1)
GO
INSERT [dbo].[pacientes] ([DNI], [Nombre], [Apellido], [IDPais], [FechaNacimiento], [Direccion], [Cod_Provincia_Pac], [Cod_Localidad_Pac], [CorreoElectronico], [Telefono], [Sexo], [Estado]) VALUES (N'22232323', N'Tomás', N'Acosta', 6, CAST(N'1989-09-10' AS Date), N'Zeballos 88', 11, 158, N'tacosta@correo.com', N'1166443322', N'M', 1)
GO
INSERT [dbo].[pacientes] ([DNI], [Nombre], [Apellido], [IDPais], [FechaNacimiento], [Direccion], [Cod_Provincia_Pac], [Cod_Localidad_Pac], [CorreoElectronico], [Telefono], [Sexo], [Estado]) VALUES (N'23242424', N'Florencia', N'Miranda', 3, CAST(N'1993-04-04' AS Date), N'Av. Italia 670', 12, 166, N'fmiranda@correo.com', N'1188223344', N'F', 1)
GO
INSERT [dbo].[pacientes] ([DNI], [Nombre], [Apellido], [IDPais], [FechaNacimiento], [Direccion], [Cod_Provincia_Pac], [Cod_Localidad_Pac], [CorreoElectronico], [Telefono], [Sexo], [Estado]) VALUES (N'24252525', N'Ignacio', N'Benitez', 2, CAST(N'1980-11-15' AS Date), N'Garay 740', 13, 187, N'ibenitez@correo.com', N'1100998855', N'M', 1)
GO
INSERT [dbo].[pacientes] ([DNI], [Nombre], [Apellido], [IDPais], [FechaNacimiento], [Direccion], [Cod_Provincia_Pac], [Cod_Localidad_Pac], [CorreoElectronico], [Telefono], [Sexo], [Estado]) VALUES (N'25262626', N'Julieta', N'Ferreyra', 7, CAST(N'1997-08-22' AS Date), N'Montevideo 123', 14, 201, N'jferreyra@correo.com', N'1144335566', N'F', 1)
GO
INSERT [dbo].[pacientes] ([DNI], [Nombre], [Apellido], [IDPais], [FechaNacimiento], [Direccion], [Cod_Provincia_Pac], [Cod_Localidad_Pac], [CorreoElectronico], [Telefono], [Sexo], [Estado]) VALUES (N'26272727', N'Emiliano', N'Pereyra', 4, CAST(N'1985-06-05' AS Date), N'Castro Barros 300', 15, 224, N'epereyra@correo.com', N'1122113344', N'M', 1)
GO
INSERT [dbo].[pacientes] ([DNI], [Nombre], [Apellido], [IDPais], [FechaNacimiento], [Direccion], [Cod_Provincia_Pac], [Cod_Localidad_Pac], [CorreoElectronico], [Telefono], [Sexo], [Estado]) VALUES (N'27282828', N'Martina', N'Campos', 2, CAST(N'1994-02-11' AS Date), N'Mitre 432', 5, 70, N'mcampos@correo.com', N'1199112233', N'F', 1)
GO
INSERT [dbo].[pacientes] ([DNI], [Nombre], [Apellido], [IDPais], [FechaNacimiento], [Direccion], [Cod_Provincia_Pac], [Cod_Localidad_Pac], [CorreoElectronico], [Telefono], [Sexo], [Estado]) VALUES (N'28292929', N'Esteban', N'Reyes', 4, CAST(N'1983-06-20' AS Date), N'Alsina 555', 6, 83, N'ereyes@correo.com', N'1188332211', N'M', 1)
GO
INSERT [dbo].[pacientes] ([DNI], [Nombre], [Apellido], [IDPais], [FechaNacimiento], [Direccion], [Cod_Provincia_Pac], [Cod_Localidad_Pac], [CorreoElectronico], [Telefono], [Sexo], [Estado]) VALUES (N'29303030', N'Aylen', N'Torres', 3, CAST(N'1999-12-03' AS Date), N'Bme. Mitre 888', 7, 97, N'atorres@correo.com', N'1133778899', N'F', 1)
GO
INSERT [dbo].[pacientes] ([DNI], [Nombre], [Apellido], [IDPais], [FechaNacimiento], [Direccion], [Cod_Provincia_Pac], [Cod_Localidad_Pac], [CorreoElectronico], [Telefono], [Sexo], [Estado]) VALUES (N'30313131', N'Bruno', N'Silva', 1, CAST(N'1990-03-17' AS Date), N'Juan B. Justo 100', 8, 116, N'bsilva@correo.com', N'1122117766', N'M', 1)
GO
INSERT [dbo].[pacientes] ([DNI], [Nombre], [Apellido], [IDPais], [FechaNacimiento], [Direccion], [Cod_Provincia_Pac], [Cod_Localidad_Pac], [CorreoElectronico], [Telefono], [Sexo], [Estado]) VALUES (N'31323232', N'Agustina', N'Moyano', 5, CAST(N'1995-10-09' AS Date), N'Boedo 250', 9, 133, N'amoyano@correo.com', N'1177883344', N'F', 1)
GO
SET IDENTITY_INSERT [dbo].[paises] ON 
GO
INSERT [dbo].[paises] ([IDPais], [NombrePais]) VALUES (1, N'Argentina')
GO
INSERT [dbo].[paises] ([IDPais], [NombrePais]) VALUES (2, N'Brasil')
GO
INSERT [dbo].[paises] ([IDPais], [NombrePais]) VALUES (3, N'Bolivia')
GO
INSERT [dbo].[paises] ([IDPais], [NombrePais]) VALUES (4, N'Chile')
GO
INSERT [dbo].[paises] ([IDPais], [NombrePais]) VALUES (5, N'Colombia')
GO
INSERT [dbo].[paises] ([IDPais], [NombrePais]) VALUES (6, N'Costa Rica')
GO
INSERT [dbo].[paises] ([IDPais], [NombrePais]) VALUES (7, N'Cuba')
GO
INSERT [dbo].[paises] ([IDPais], [NombrePais]) VALUES (8, N'Ecuador')
GO
INSERT [dbo].[paises] ([IDPais], [NombrePais]) VALUES (9, N'El Salvador')
GO
INSERT [dbo].[paises] ([IDPais], [NombrePais]) VALUES (10, N'Guatemala')
GO
INSERT [dbo].[paises] ([IDPais], [NombrePais]) VALUES (11, N'Haiti')
GO
INSERT [dbo].[paises] ([IDPais], [NombrePais]) VALUES (12, N'Honduras')
GO
INSERT [dbo].[paises] ([IDPais], [NombrePais]) VALUES (13, N'Mexico')
GO
INSERT [dbo].[paises] ([IDPais], [NombrePais]) VALUES (14, N'Nicaragua')
GO
INSERT [dbo].[paises] ([IDPais], [NombrePais]) VALUES (15, N'Panama')
GO
INSERT [dbo].[paises] ([IDPais], [NombrePais]) VALUES (16, N'Paraguay')
GO
INSERT [dbo].[paises] ([IDPais], [NombrePais]) VALUES (17, N'Perú')
GO
INSERT [dbo].[paises] ([IDPais], [NombrePais]) VALUES (18, N'Republica Dominicana')
GO
INSERT [dbo].[paises] ([IDPais], [NombrePais]) VALUES (19, N'Uruguay')
GO
INSERT [dbo].[paises] ([IDPais], [NombrePais]) VALUES (20, N'Venezuela')
GO
SET IDENTITY_INSERT [dbo].[paises] OFF
GO
SET IDENTITY_INSERT [dbo].[provincias] ON 
GO
INSERT [dbo].[provincias] ([IDProvincias], [Provincia]) VALUES (1, N'Buenos Aires')
GO
INSERT [dbo].[provincias] ([IDProvincias], [Provincia]) VALUES (2, N'Buenos Aires-GBA')
GO
INSERT [dbo].[provincias] ([IDProvincias], [Provincia]) VALUES (3, N'Capital Federal')
GO
INSERT [dbo].[provincias] ([IDProvincias], [Provincia]) VALUES (4, N'Catamarca')
GO
INSERT [dbo].[provincias] ([IDProvincias], [Provincia]) VALUES (5, N'Chaco')
GO
INSERT [dbo].[provincias] ([IDProvincias], [Provincia]) VALUES (6, N'Chubut')
GO
INSERT [dbo].[provincias] ([IDProvincias], [Provincia]) VALUES (7, N'Córdoba')
GO
INSERT [dbo].[provincias] ([IDProvincias], [Provincia]) VALUES (8, N'Corrientes')
GO
INSERT [dbo].[provincias] ([IDProvincias], [Provincia]) VALUES (9, N'Entre Ríos')
GO
INSERT [dbo].[provincias] ([IDProvincias], [Provincia]) VALUES (10, N'Formosa')
GO
INSERT [dbo].[provincias] ([IDProvincias], [Provincia]) VALUES (11, N'Jujuy')
GO
INSERT [dbo].[provincias] ([IDProvincias], [Provincia]) VALUES (12, N'La Pampa')
GO
INSERT [dbo].[provincias] ([IDProvincias], [Provincia]) VALUES (13, N'La Rioja')
GO
INSERT [dbo].[provincias] ([IDProvincias], [Provincia]) VALUES (14, N'Mendoza')
GO
INSERT [dbo].[provincias] ([IDProvincias], [Provincia]) VALUES (15, N'Misiones')
GO
SET IDENTITY_INSERT [dbo].[provincias] OFF
GO
SET IDENTITY_INSERT [dbo].[turnos] ON 
GO
INSERT [dbo].[turnos] ([Cod_Turno], [Legajo_MedXPer], [DNI_PacXPer], [Especialidad_Turno], [FechaTurno], [HoraTurno], [Asistencia], [Activo], [Observaciones]) VALUES (1, 1, N'17171717', N'1', CAST(N'2025-07-01' AS Date), N'11:00', 0, 1, N'')
GO
INSERT [dbo].[turnos] ([Cod_Turno], [Legajo_MedXPer], [DNI_PacXPer], [Especialidad_Turno], [FechaTurno], [HoraTurno], [Asistencia], [Activo], [Observaciones]) VALUES (2, 2, N'17171717', N'2', CAST(N'2025-07-02' AS Date), N'13:00', 0, 1, N'')
GO
INSERT [dbo].[turnos] ([Cod_Turno], [Legajo_MedXPer], [DNI_PacXPer], [Especialidad_Turno], [FechaTurno], [HoraTurno], [Asistencia], [Activo], [Observaciones]) VALUES (3, 3, N'18181818', N'3', CAST(N'2025-07-11' AS Date), N'14', 0, 1, NULL)
GO
INSERT [dbo].[turnos] ([Cod_Turno], [Legajo_MedXPer], [DNI_PacXPer], [Especialidad_Turno], [FechaTurno], [HoraTurno], [Asistencia], [Activo], [Observaciones]) VALUES (4, 4, N'19191919', N'4', CAST(N'2025-07-10' AS Date), N'9', 0, 1, NULL)
GO
INSERT [dbo].[turnos] ([Cod_Turno], [Legajo_MedXPer], [DNI_PacXPer], [Especialidad_Turno], [FechaTurno], [HoraTurno], [Asistencia], [Activo], [Observaciones]) VALUES (5, 5, N'21212121', N'5', CAST(N'2025-07-01' AS Date), N'9', 0, 1, NULL)
GO
INSERT [dbo].[turnos] ([Cod_Turno], [Legajo_MedXPer], [DNI_PacXPer], [Especialidad_Turno], [FechaTurno], [HoraTurno], [Asistencia], [Activo], [Observaciones]) VALUES (6, 6, N'20202020', N'6', CAST(N'2025-07-01' AS Date), N'16', 0, 1, NULL)
GO
INSERT [dbo].[turnos] ([Cod_Turno], [Legajo_MedXPer], [DNI_PacXPer], [Especialidad_Turno], [FechaTurno], [HoraTurno], [Asistencia], [Activo], [Observaciones]) VALUES (7, 7, N'22232323', N'7', CAST(N'2025-07-23' AS Date), N'15', 0, 1, NULL)
GO
INSERT [dbo].[turnos] ([Cod_Turno], [Legajo_MedXPer], [DNI_PacXPer], [Especialidad_Turno], [FechaTurno], [HoraTurno], [Asistencia], [Activo], [Observaciones]) VALUES (8, 8, N'23242424', N'8', CAST(N'2025-07-23' AS Date), N'10', 0, 1, NULL)
GO
INSERT [dbo].[turnos] ([Cod_Turno], [Legajo_MedXPer], [DNI_PacXPer], [Especialidad_Turno], [FechaTurno], [HoraTurno], [Asistencia], [Activo], [Observaciones]) VALUES (9, 9, N'24252525', N'9', CAST(N'2025-07-14' AS Date), N'13', 0, 1, NULL)
GO
INSERT [dbo].[turnos] ([Cod_Turno], [Legajo_MedXPer], [DNI_PacXPer], [Especialidad_Turno], [FechaTurno], [HoraTurno], [Asistencia], [Activo], [Observaciones]) VALUES (10, 10, N'25262626', N'10', CAST(N'2025-08-05' AS Date), N'16', 0, 1, NULL)
GO
INSERT [dbo].[turnos] ([Cod_Turno], [Legajo_MedXPer], [DNI_PacXPer], [Especialidad_Turno], [FechaTurno], [HoraTurno], [Asistencia], [Activo], [Observaciones]) VALUES (11, 11, N'26272727', N'2', CAST(N'2025-08-08' AS Date), N'11', 0, 1, NULL)
GO
INSERT [dbo].[turnos] ([Cod_Turno], [Legajo_MedXPer], [DNI_PacXPer], [Especialidad_Turno], [FechaTurno], [HoraTurno], [Asistencia], [Activo], [Observaciones]) VALUES (12, 12, N'27282828', N'4', CAST(N'2025-08-21' AS Date), N'10', 0, 1, NULL)
GO
INSERT [dbo].[turnos] ([Cod_Turno], [Legajo_MedXPer], [DNI_PacXPer], [Especialidad_Turno], [FechaTurno], [HoraTurno], [Asistencia], [Activo], [Observaciones]) VALUES (13, 13, N'28292929', N'1', CAST(N'2025-08-26' AS Date), N'17', 0, 1, NULL)
GO
INSERT [dbo].[turnos] ([Cod_Turno], [Legajo_MedXPer], [DNI_PacXPer], [Especialidad_Turno], [FechaTurno], [HoraTurno], [Asistencia], [Activo], [Observaciones]) VALUES (14, 14, N'29303030', N'3', CAST(N'2025-08-25' AS Date), N'10', 0, 1, NULL)
GO
INSERT [dbo].[turnos] ([Cod_Turno], [Legajo_MedXPer], [DNI_PacXPer], [Especialidad_Turno], [FechaTurno], [HoraTurno], [Asistencia], [Activo], [Observaciones]) VALUES (15, 15, N'31323232', N'5', CAST(N'2025-09-12' AS Date), N'13', 0, 1, NULL)
GO
SET IDENTITY_INSERT [dbo].[turnos] OFF
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ__medicos__C035B8DDA4018B5F]    Script Date: 30/06/2025 07:29:10 a. m. ******/
ALTER TABLE [dbo].[medicos] ADD  CONSTRAINT [UQ__medicos__C035B8DDA4018B5F] UNIQUE NONCLUSTERED 
(
	[DNI] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ_Medicos_DNI]    Script Date: 30/06/2025 07:29:10 a. m. ******/
ALTER TABLE [dbo].[medicos] ADD  CONSTRAINT [UQ_Medicos_DNI] UNIQUE NONCLUSTERED 
(
	[DNI] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ_Medicos_Usuario]    Script Date: 30/06/2025 07:29:10 a. m. ******/
ALTER TABLE [dbo].[medicos] ADD  CONSTRAINT [UQ_Medicos_Usuario] UNIQUE NONCLUSTERED 
(
	[Usuario] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ__paciente__C035B8DD3DE84966]    Script Date: 30/06/2025 07:29:10 a. m. ******/
ALTER TABLE [dbo].[pacientes] ADD  CONSTRAINT [UQ__paciente__C035B8DD3DE84966] UNIQUE NONCLUSTERED 
(
	[DNI] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[medicos] ADD  DEFAULT ((1)) FOR [Activo]
GO
ALTER TABLE [dbo].[pacientes] ADD  CONSTRAINT [DF__pacientes__Estad__403A8C7D]  DEFAULT ((1)) FOR [Estado]
GO
ALTER TABLE [dbo].[turnos] ADD  DEFAULT ((0)) FOR [Asistencia]
GO
ALTER TABLE [dbo].[turnos] ADD  DEFAULT ((1)) FOR [Activo]
GO
ALTER TABLE [dbo].[localidades]  WITH CHECK ADD  CONSTRAINT [fk_localidades_provincias] FOREIGN KEY([id_provincia])
REFERENCES [dbo].[provincias] ([IDProvincias])
GO
ALTER TABLE [dbo].[localidades] CHECK CONSTRAINT [fk_localidades_provincias]
GO
ALTER TABLE [dbo].[medicos]  WITH CHECK ADD  CONSTRAINT [FK__medicos__Cod_Esp__440B1D61] FOREIGN KEY([Cod_Especialidad_Med])
REFERENCES [dbo].[especialidades_medicas] ([iDEspecialidades])
GO
ALTER TABLE [dbo].[medicos] CHECK CONSTRAINT [FK__medicos__Cod_Esp__440B1D61]
GO
ALTER TABLE [dbo].[medicos]  WITH CHECK ADD  CONSTRAINT [FK__medicos__Cod_Esp__46E78A0C] FOREIGN KEY([Cod_Especialidad_Med])
REFERENCES [dbo].[especialidades_medicas] ([iDEspecialidades])
GO
ALTER TABLE [dbo].[medicos] CHECK CONSTRAINT [FK__medicos__Cod_Esp__46E78A0C]
GO
ALTER TABLE [dbo].[medicos]  WITH CHECK ADD  CONSTRAINT [FK__medicos__Cod_Loc__44FF419A] FOREIGN KEY([Cod_Localidad_Med])
REFERENCES [dbo].[localidades] ([IDLocalidades])
GO
ALTER TABLE [dbo].[medicos] CHECK CONSTRAINT [FK__medicos__Cod_Loc__44FF419A]
GO
ALTER TABLE [dbo].[medicos]  WITH CHECK ADD  CONSTRAINT [FK__medicos__Cod_Loc__47DBAE45] FOREIGN KEY([Cod_Localidad_Med])
REFERENCES [dbo].[localidades] ([IDLocalidades])
GO
ALTER TABLE [dbo].[medicos] CHECK CONSTRAINT [FK__medicos__Cod_Loc__47DBAE45]
GO
ALTER TABLE [dbo].[medicos]  WITH CHECK ADD  CONSTRAINT [FK__medicos__Cod_Pro__45F365D3] FOREIGN KEY([Cod_Provincia_Med])
REFERENCES [dbo].[provincias] ([IDProvincias])
GO
ALTER TABLE [dbo].[medicos] CHECK CONSTRAINT [FK__medicos__Cod_Pro__45F365D3]
GO
ALTER TABLE [dbo].[medicos]  WITH CHECK ADD  CONSTRAINT [FK__medicos__Cod_Pro__48CFD27E] FOREIGN KEY([Cod_Provincia_Med])
REFERENCES [dbo].[provincias] ([IDProvincias])
GO
ALTER TABLE [dbo].[medicos] CHECK CONSTRAINT [FK__medicos__Cod_Pro__48CFD27E]
GO
ALTER TABLE [dbo].[pacientes]  WITH CHECK ADD  CONSTRAINT [FK__pacientes__Cod_L__5EBF139D] FOREIGN KEY([Cod_Localidad_Pac])
REFERENCES [dbo].[localidades] ([IDLocalidades])
GO
ALTER TABLE [dbo].[pacientes] CHECK CONSTRAINT [FK__pacientes__Cod_L__5EBF139D]
GO
ALTER TABLE [dbo].[pacientes]  WITH CHECK ADD  CONSTRAINT [FK__pacientes__Cod_P__5DCAEF64] FOREIGN KEY([Cod_Provincia_Pac])
REFERENCES [dbo].[provincias] ([IDProvincias])
GO
ALTER TABLE [dbo].[pacientes] CHECK CONSTRAINT [FK__pacientes__Cod_P__5DCAEF64]
GO
ALTER TABLE [dbo].[pacientes]  WITH CHECK ADD  CONSTRAINT [FK__pacientes__IDPai__5CD6CB2B] FOREIGN KEY([IDPais])
REFERENCES [dbo].[paises] ([IDPais])
GO
ALTER TABLE [dbo].[pacientes] CHECK CONSTRAINT [FK__pacientes__IDPai__5CD6CB2B]
GO
USE [master]
GO
ALTER DATABASE [BDClinica] SET  READ_WRITE 
GO
