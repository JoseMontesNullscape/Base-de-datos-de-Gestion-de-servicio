<?php

header("Content-Type: application/json; charset=UTF-8");

require_once "conexion.php";

$sql = "SELECT nombre, apepat, hora, localidad, tipoDisp, modelo, precio, fecha, telefono, prioridad
        FROM cuotas";

$consulta = $conexion->prepare($sql);
$consulta->execute();

$resultado = $consulta->fetchAll(PDO::FETCH_ASSOC);

echo json_encode($resultado);

?>