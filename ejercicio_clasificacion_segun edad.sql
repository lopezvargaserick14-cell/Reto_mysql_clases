use base_ejemplo;

CREATE TABLE if not exists peliculas (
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
returns varchar(20)
deterministic
BEGIN
    IF edad < 13 then
        return "Para niños";
    elseif edad < 18 then
        return "Para adolescentes";
    else
        return "Para adultos";
    end if;
END //
DELIMITER ;

select titulo, clasificar_pelicula(edad_recomendada) as clasificacion from peliculas order by titulo asc;
