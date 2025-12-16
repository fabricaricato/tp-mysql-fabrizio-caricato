CREATE DATABASE veterinaria_patitas_felices;

USE veterinaria_patitas_felices;

-- Ejercicio 2: Crear la tabla 'duenos'
CREATE TABLE duenos (
  id INT PRIMARY KEY AUTO_INCREMENT,
  nombre VARCHAR(50) NOT NULL,
  apellido VARCHAR(50) NOT NULL,
  telefono VARCHAR(20) NOT NULL,
  direccion VARCHAR(100)
);

-- Ejercicio 3: Crear la tabla 'mascotas'
CREATE TABLE mascotas(
	id INT PRIMARY KEY AUTO_INCREMENT,
  nombre VARCHAR(50) NOT NULL,
  especie VARCHAR(30) NOT NULL,
  fecha_nacimiento DATE,
  id_dueno INT, 
  FOREIGN KEY (id_dueno) REFERENCES duenos(id)
);

-- Ejercicio 4: Crear la tabla 'veterinarios'
CREATE TABLE veterinarios(
	id INT PRIMARY KEY AUTO_INCREMENT,
  nombre VARCHAR(50) NOT NULL,
  apellido VARCHAR(50) NOT NULL,
  matricula VARCHAR(20) NOT NULL UNIQUE,
  especialidad VARCHAR(50) NOT NULL
);

-- Ejercicio 5: Crear la tabla 'historial_clinico'
CREATE TABLE historial_clinico(
	id INT PRIMARY KEY AUTO_INCREMENT,
  id_mascota INT,
  id_veterinario INT,
  fecha_registro DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  descripcion VARCHAR(250) NOT NULL,
  FOREIGN KEY (id_veterinario) REFERENCES veterinarios(id),
  FOREIGN KEY (id_mascota) REFERENCES mascotas(id) ON DELETE CASCADE
);

-- === Ejercicio 6 === Insertar:
-- 3 dueños con información completa:
INSERT INTO duenos (nombre, apellido, telefono, direccion) 
VALUES 
('Juan', 'Pérez', '555-0101', 'Av. Libertador 1234'),
('María', 'González', '555-0202', 'Calle Falsa 123'),
('Carlos', 'Rodríguez', '555-0303', 'Boulevard Central 456');

-- 3 mascotas, cada una asociada a un dueño:
INSERT INTO mascotas (nombre, especie, fecha_nacimiento, id_dueno) VALUES
('Firulais', 'Perro', '2020-01-01', 1),
('Mishi',    'Gato',  '2021-05-15', 2),   
('Rex',      'Loro',  '2019-11-20', 3); 

-- 2 veterinarios con especialidades distintas:
INSERT INTO veterinarios (nombre, apellido, matricula, especialidad) VALUES
('Laura', 'Martínez', 'MP-0589', 'Cirugía'),
('Pedro', 'Sánchez', 'MP-1245', 'Dermatología');

-- 3 registros de historial clínico:
INSERT INTO historial_clinico (id_mascota, id_veterinario, descripcion) VALUES 
(1, 1, 'Cirugía de urgencia por fractura en pata'),
(2, 2, 'Tratamiento por alergia cutánea y caída de pelo'),
(3, 1, 'Intervención quirúrgica de esterilización');

-- === Ejercicio 7 === Actualizar:
-- Cambiar la dirección de un dueño (por ID o nombre):
UPDATE duenos SET direccion = "Av. Saenz 901" WHERE id = 1;

-- Actualizar la especialidad de un veterinario (por ID o matrícula):
UPDATE veterinarios SET especialidad = "Odontología" WHERE id = 2;

-- Editar la descripción de un historial clínico (por ID):
UPDATE historial_clinico SET descripcion = 'Cirugía exitosa, paciente en recuperación' WHERE id = 1;

-- === Ejercicio 8 === Eliminar registros:
-- Eliminar una mascota (por ID o nombre):
DELETE FROM mascotas WHERE id = 1;
'''
Acá al usar ON DELETE CASCADE y luego de ejecutar la consulta anterior, se elimina automaticamente (en este caso en historial clinico) todas las filas que tengan el id_mascota = 1
''' 

-- Verificar que se eliminen automáticamente los registros del historial clínico asociados (ON DELETE CASCADE):
FOREIGN KEY (id_mascota) REFERENCES mascotas(id) ON DELETE CASCADE --> agregamos esta linea para que suceda lo anterior explicado

-- Ejercicio 9: JOIN simple
SELECT 
  mascotas.nombre,
  mascotas.especie,
  CONCAT(duenos.nombre, ' ', duenos.apellido) AS Dueno_Completo
FROM mascotas
INNER JOIN duenos ON mascotas.id_dueno = duenos.id;
''' 
Acá he investigado al respecto y pude unir nombre + apellido con el método CONCAT para al final darle una variable que los incluya (Dueno_Completo).
El INNER JOIN busca las filas donde el id_dueno de la mascota coincida con el id del dueño.
'''

--Ejercicio 10: JOIN múltiple con historial
SELECT 
  mascotas.nombre,
  mascotas.especie,
  CONCAT(duenos.nombre, ' ', duenos.apellido) AS Dueno_Completo,
  CONCAT(veterinarios.nombre, ' ', veterinarios.apellido) AS Veterinario_Completo,
  historial_clinico.fecha_registro,
  historial_clinico.descripcion
FROM historial_clinico
INNER JOIN mascotas ON historial_clinico.id_mascota = mascotas.id
INNER JOIN duenos ON mascotas.id_dueno = duenos.id
INNER JOIN veterinarios ON historial_clinico.id_veterinario = veterinarios.id
ORDER BY historial_clinico.fecha_registro DESC;

'''
Acá he investigado nuevamente para poder aplicar el ordenamiento por fecha de registro descendente (aunque las fechas de creación son las mismas porque anteriormente el campo de fecha lo he dejado vacío, por lo que se puso automáticamente la fecha del día de creación), ORDER BY ... DESC ordena la lista para que aparezcan primero los registros más recientes.
''' 