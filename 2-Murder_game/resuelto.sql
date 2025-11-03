-- Ver el nombre de las personas
SELECT * 
FROM person

-- Informe del crimen
SELECT *
FROM crime_scene_report
WHERE city = 'SQL City';
-- Es un hombre
--Las imágenes de seguridad muestran que había dos testigos. El primero vive en la última casa de Northwestern
-- Dr. El segundo, llamado Annabel, vive en algún lugar de Franklin Ave.
--Buscar el nombre testigos
SELECT *
FROM person
WHERE address_street_name = 'Franklin Ave' ;

--Testigo1: Annabel Miller id:16371
--Buscar testigo 2
SELECT name, address_street_name, address_number, id
        FROM person
        WHERE address_street_name = "Northwestern Dr"
        ORDER BY address_number DESC
        LIMIT 1;
--testigo 2: Morty Schapiro	id: 14887
--Interview Morty
SELECT *
FROM interview
WHERE person_id = 14887;
--Oí un disparo y luego vi a un hombre salir corriendo. Llevaba una bolsa de gimnasio "Get Fit Now".
-- El número de socio empezaba por "48Z". Solo los miembros Gold tienen esas bolsas. El hombre se 
--subió a un coche con matrícula "H42W".

--Interview Annabel
SELECT *
FROM interview
WHERE person_id = 16371 ;
--	Vi ocurrir el asesinato y reconocí al asesino en mi gimnasio cuando estaba entrenando la semana pasada, el 9 de enero.
--Mirar que personas son gold, el nº de socio empiece por 48Z
SELECT *
FROM get_fit_now_member
WHERE id LIKE '48Z%' AND membership_status = 'gold';

--sospechoso: Joe Germuska id:28819	y Jeremy Bowers	id: 67318
--Ver quien entrenó el 9 de enero
SELECT *
FROM get_fit_now_check_in
WHERE check_in_date = 20180109
  AND membership_id LIKE '48Z%';

--Entrenaron idgym: 48Z7A y 48Z55
--Encontrar licencias de coche
SELECT * 
FROM drivers_license 
WHERE plate_number LIKE '%H42W%';

-- 183779 = H42W0X
-- 423327 = 0H42W2
-- 664760 = 4H42WR
