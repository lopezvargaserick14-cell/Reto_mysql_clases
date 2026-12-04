use base_ejemplo;

CREATE TABLE  if not exists peliculas (
  id INT AUTO_INCREMENT PRIMARY KEY,
  titulo VARCHAR(100),
  edad_recomendada INT
);

INSERT INTO peliculas (id, titulo, edad_recomendada) values
(1, "Avatar", 10),
(2, "Interestellar", 15),
(3, "Jumanji", 25);

DELIMITER //
create function clasificar_pelicula(edad int)
returns varchar(50)
deterministic
no sql
BEGIN
	IF edad_recomendada < 12 then 
		return "Para niños";
	elseif edad_recomendada < 18 then
		return "Para bolsones";
	else
		return "Para adultos";
	end if;
END //
DELIMITER ;

select titulo, edad_recomendada from peliculas order by titulo asc;