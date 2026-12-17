/* Create database */
CREATE SCHEMA premier_league;
USE premier_league;

/* Create tables */

CREATE TABLE sponsor(
    ID_sponsor INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(20) NOT NULL
);

CREATE TABLE liga(
    ID_liga INT PRIMARY KEY AUTO_INCREMENT,
    año INT NOT NULL
);

CREATE TABLE sponsor_liga(
    ID_sponsor INT NOT NULL,
    ID_liga INT NOT NULL,
    PRIMARY KEY(ID_sponsor, ID_liga),
    FOREIGN KEY(ID_sponsor) REFERENCES sponsor(ID_sponsor),
    FOREIGN KEY(ID_liga) REFERENCES liga(ID_liga)
);


CREATE TABLE equipo(
    ID_equipo INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL,
    aficionados_cantidad INT NOT NULL
);

CREATE TABLE liga_equipo(
    ID_liga INT NOT NULL,
    ID_equipo INT NOT NULL,
    PRIMARY KEY(ID_liga, ID_equipo),
    FOREIGN KEY(ID_liga) REFERENCES liga(ID_liga),
    FOREIGN KEY(ID_equipo) REFERENCES equipo(ID_equipo)
);

CREATE TABLE lesion (
    ID_lesion INT PRIMARY KEY,
    fecha DATETIME NOT NULL,
    duracion INT
);

CREATE TABLE jugador (
    ID_jugador INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    edad INT NOT NULL,
    nacionalidad VARCHAR(50) NOT NULL,
    ID_equipo INT NOT NULL,
    FOREIGN KEY(ID_equipo) REFERENCES equipo(ID_equipo)
);

CREATE TABLE jugador_lesion(
    ID_jugador INT NOT NULL,
    ID_lesion INT NOT NULL,
    PRIMARY KEY(ID_jugador, ID_lesion),
    FOREIGN KEY(ID_jugador) REFERENCES jugador(ID_jugador),
    FOREIGN KEY(ID_lesion) REFERENCES lesion(ID_lesion)
);

CREATE TABLE entrenador (
    ID_entrenador INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    trayectoria TEXT
);

CREATE TABLE contrato (
  ID_contrato INT PRIMARY KEY AUTO_INCREMENT,
  ID_jugador INT,
  ID_entrenador INT,
  duracion  INT,
  fecha DATE NOT NULL,
  salario INT NOT NULL,
  FOREIGN KEY (ID_jugador) REFERENCES jugador(ID_jugador),
  FOREIGN KEY (ID_entrenador) REFERENCES entrenador(ID_entrenador)
);

CREATE TABLE cesion(
    ID_cesion INT PRIMARY KEY AUTO_INCREMENT,
    ID_contrato INT NOT NULL,
    ID_equipo INT NOT NULL,
    FOREIGN KEY(ID_contrato) REFERENCES contrato(ID_contrato),
    FOREIGN KEY(ID_equipo) REFERENCES equipo(ID_equipo)
);

CREATE TABLE transferencia(
    ID_transferencia INT PRIMARY KEY AUTO_INCREMENT,
    ID_contrato INT NOT NULL,
    ID_equipo INT NOT NULL,/*equipo del que se esta transfiriendo*/
    FOREIGN KEY(ID_contrato) REFERENCES contrato(ID_contrato),
    FOREIGN KEY(ID_equipo) REFERENCES equipo(ID_equipo)
);

CREATE TABLE arbitro(
    ID_arbitro INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(25)
);

CREATE TABLE alineacion(
    ID_alineacion INT PRIMARY KEY AUTO_INCREMENT
);

CREATE TABLE alineacion_jugador(
    ID_jugador INT NOT NULL,
    ID_alineacion INT NOT NULL,
    PRIMARY KEY(ID_jugador, ID_alineacion),
    posicion VARCHAR(20) NOT NULL,
    titular BOOLEAN NOT NULL,
    FOREIGN KEY(ID_jugador) REFERENCES jugador(ID_jugador),
    FOREIGN KEY(ID_alineacion) REFERENCES alineacion(ID_alineacion)
);

CREATE TABLE estadisticas_partido_equipo(
    ID_estadisticas_partido_equipo INT PRIMARY KEY AUTO_INCREMENT,
    ID_equipo INT NOT NULL,
    ID_alineacion INT NOT NULL,
    FOREIGN KEY(ID_equipo) REFERENCES equipo(ID_equipo),
    FOREIGN KEY(ID_alineacion) REFERENCES alineacion(ID_alineacion)
);

CREATE TABLE estadisticas_partido_jugador(
    ID_estadisticas_partido_jugador INT PRIMARY KEY AUTO_INCREMENT,
    ID_jugador INT NOT NULL,
    ID_estadisticas_partido_equipo INT NOT NULL,
    tiempo_jugado INT NOT NULL,
    FOREIGN KEY(ID_jugador) REFERENCES jugador(ID_jugador),
    FOREIGN KEY(ID_estadisticas_partido_equipo) REFERENCES estadisticas_partido_equipo(ID_estadisticas_partido_equipo)
);


CREATE TABLE partido(
    ID_partido INT PRIMARY KEY AUTO_INCREMENT,
    ID_liga INT NOT NULL,
    fecha DATETIME,
    ID_arbitro INT NOT NULL,
    ID_estadistica_equipoA INT NOT NULL,
    ID_estadistica_equipoB INT NOT NULL,
    FOREIGN KEY(ID_arbitro) REFERENCES arbitro(ID_arbitro),
    FOREIGN KEY(ID_liga) REFERENCES liga(ID_liga),
    FOREIGN KEY(ID_estadistica_equipoA) REFERENCES estadisticas_partido_equipo(ID_estadisticas_partido_equipo),
    FOREIGN KEY(ID_estadistica_equipoB) REFERENCES estadisticas_partido_equipo(ID_estadisticas_partido_equipo)
);



/*

CREATE TABLE EstadisticasPartidoEquipo(
    ID_estadisticasPartidoEquipo INT PRIMARY KEY AUTO_INCREMENT,
    ID_partido INT NOT NULL,
    ID_equipoA INT NOT NULL,
    ID_equipoB INT NOT NULL,
    ID_alineacionA INT NOT NULL,
    ID_alineacionB INT NOT NULL,
    FOREIGN KEY(ID_equipoA) REFERENCES equipo(ID_equipo),
    FOREIGN KEY(ID_equipoB) REFERENCES equipo(ID_equipo),
    FOREIGN KEY(ID_partido) REFERENCES partido(ID_partido),
    FOREIGN KEY(ID_alineacionA) REFERENCES alineacion(ID_alineacion),
    FOREIGN KEY(ID_alineacionB) REFERENCES alineacion(ID_alineacion)
);
*/



CREATE TABLE incidencia (
    ID_incidencia INT PRIMARY KEY AUTO_INCREMENT,
    ID_partido INT NOT NULL,
    descripcion TEXT NOT NULL,
    FOREIGN KEY(ID_partido) REFERENCES partido(ID_partido)
);

CREATE TABLE liga_partido(
    ID_liga INT NOT NULL,
    ID_partido INT NOT NULL,
    PRIMARY KEY(ID_liga, ID_partido),
    FOREIGN KEY(ID_liga) REFERENCES liga(ID_liga),
    FOREIGN KEY(ID_partido) REFERENCES partido(ID_partido)
);

CREATE TABLE accion(
    ID_accion INT PRIMARY KEY AUTO_INCREMENT,
    ID_jugador INT NOT NULL,
    descripcion VARCHAR(50) NOT NULL,
    FOREIGN KEY(ID_jugador) REFERENCES jugador(ID_JUGADOR)
);

CREATE TABLE CP (
    ID_codigo_postal VARCHAR(10) PRIMARY KEY,
    ciudad VARCHAR(100) NOT NULL
);

CREATE TABLE estadio (
    ID_estadio INT PRIMARY KEY AUTO_INCREMENT,
    ID_equipo INT NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    aforo_cantidad INT,
    ID_codigo_postal VARCHAR(10),
    FOREIGN KEY (ID_codigo_postal) REFERENCES CP(ID_codigo_postal),
    FOREIGN KEY (ID_equipo) REFERENCES equipo(ID_equipo)
);

CREATE TABLE ascenso(
    ID_ascenso INT PRIMARY KEY AUTO_INCREMENT
);

CREATE TABLE ascenso_liga(
    ID_ascenso INT NOT NULL,
    ID_liga INT NOT NULL,
    PRIMARY KEY(ID_ascenso, ID_liga),
    FOREIGN KEY(ID_ascenso) REFERENCES ascenso(ID_ascenso),
    FOREIGN KEY(ID_liga) REFERENCES liga(ID_liga)
);

CREATE TABLE ascenso_equipo(
    ID_ascenso INT NOT NULL,
    ID_equipo INT NOT NULL,
    PRIMARY KEY(ID_ascenso, ID_equipo),
    FOREIGN KEY(ID_ascenso) REFERENCES ascenso(ID_ascenso),
    FOREIGN KEY(ID_equipo) REFERENCES equipo(ID_equipo)
);

CREATE TABLE descenso(
    ID_descenso INT PRIMARY KEY AUTO_INCREMENT
);

CREATE TABLE descenso_liga(
    ID_descenso INT NOT NULL,
    ID_liga INT NOT NULL,
    PRIMARY KEY(ID_descenso, ID_liga),
    FOREIGN KEY(ID_descenso) REFERENCES descenso(ID_descenso),
    FOREIGN KEY(ID_liga) REFERENCES liga(ID_liga)
);

CREATE TABLE descenso_equipo(
    ID_descenso INT NOT NULL,
    ID_equipo INT NOT NULL,
    PRIMARY KEY(ID_descenso, ID_equipo),
    FOREIGN KEY(ID_descenso) REFERENCES descenso(ID_descenso),
    FOREIGN KEY(ID_equipo) REFERENCES equipo(ID_equipo)
);


CREATE TABLE persona (
    ID_persona INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    edad INT NOT NULL
);

CREATE TABLE socio(
    ID_socio INT PRIMARY KEY AUTO_INCREMENT,
    tier VARCHAR(25) NOT NULL,
    ID_persona INT NOT NULL,
    ID_equipo INT NOT NULL,
    FOREIGN KEY(ID_persona) REFERENCES persona(ID_persona),
    FOREIGN KEY(ID_equipo) REFERENCES equipo(ID_equipo)
);
