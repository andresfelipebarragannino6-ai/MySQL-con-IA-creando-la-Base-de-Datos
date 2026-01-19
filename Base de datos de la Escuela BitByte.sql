CREATE DATABASE EscuelaBB
	DEFAULT CHARACTER SET utf8mb4
    DEFAULT COLLATE utf8mb4_0900_ai_ci;
    
-- 1. Crear y usar la base de datos con soporte para español
CREATE DATABASE IF NOT EXISTS EscuelaBB
DEFAULT CHARACTER SET utf8mb4 
DEFAULT COLLATE utf8mb4_spanish_ci;

USE EscuelaBB;

-- 2. Tabla: Alumno (Tabla maestra)
CREATE TABLE Alumno (
    id_alumno INT NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    PRIMARY KEY (id_alumno)
);

-- 3. Tabla: Curso (Tabla maestra)
CREATE TABLE Curso (
    id_curso INT NOT NULL AUTO_INCREMENT,
    nombre_curso VARCHAR(100) NOT NULL,
    PRIMARY KEY (id_curso)
);

-- 4. Tabla: Matricula (Depende de Alumno y Curso)
CREATE TABLE Matricula (
    id_matricula INT NOT NULL AUTO_INCREMENT,
    id_alumno INT NOT NULL,
    id_curso INT NOT NULL,
    fecha_matricula DATE NOT NULL,
    tipo_matricula VARCHAR(100),
    PRIMARY KEY (id_matricula),
    CONSTRAINT fk_matricula_alumno FOREIGN KEY (id_alumno) REFERENCES Alumno(id_alumno),
    CONSTRAINT fk_matricula_curso FOREIGN KEY (id_curso) REFERENCES Curso(id_curso)
);

-- 5. Tabla: Seccion (Depende de Curso)
CREATE TABLE Seccion (
    id_seccion INT NOT NULL AUTO_INCREMENT,
    id_curso INT NOT NULL,
    titulo VARCHAR(100) NOT NULL,
    descripcion TEXT,
    numero_seccion INT,
    PRIMARY KEY (id_seccion),
    CONSTRAINT fk_seccion_curso FOREIGN KEY (id_curso) REFERENCES Curso(id_curso)
);

-- 6. Tabla: Ejercicio (Depende de Seccion)
CREATE TABLE Ejercicio (
    id_ejercicio INT NOT NULL AUTO_INCREMENT,
    id_seccion INT NOT NULL,
    pregunta TEXT NOT NULL,
    respuesta_oficial TEXT,
    PRIMARY KEY (id_ejercicio),
    CONSTRAINT fk_ejercicio_seccion FOREIGN KEY (id_seccion) REFERENCES Seccion(id_seccion)
);

-- 7. Tabla: Respuesta (Depende de Alumno y Ejercicio)
CREATE TABLE Respuesta (
    id_respuesta INT NOT NULL AUTO_INCREMENT,
    id_alumno INT NOT NULL,
    id_ejercicio INT NOT NULL,
    respuesta_alumno TEXT NOT NULL,
    PRIMARY KEY (id_respuesta),
    CONSTRAINT fk_respuesta_alumno FOREIGN KEY (id_alumno) REFERENCES Alumno(id_alumno),
    CONSTRAINT fk_respuesta_ejercicio FOREIGN KEY (id_ejercicio) REFERENCES Ejercicio(id_ejercicio)
);

-- 8. Tabla: Notas (Depende de Respuesta)
CREATE TABLE Notas (
    id_nota INT NOT NULL AUTO_INCREMENT,
    id_respuesta INT NOT NULL,
    valor_nota DECIMAL(3,2) NOT NULL,
    PRIMARY KEY (id_nota),
    CONSTRAINT fk_nota_respuesta FOREIGN KEY (id_respuesta) REFERENCES Respuesta(id_respuesta)
);
