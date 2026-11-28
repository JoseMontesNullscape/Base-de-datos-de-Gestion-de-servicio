<?php

header("Content-Type: application/json; charset=UTF-8");

require_once "conexion.php";

$contenido = file_get_contents("php://input");

$datos = json_decode($contenido, true);

if ($datos === null) {
    http_response_code(400);

    echo json_encode([
        "error" => "No se pudo interpretar el JSON"
    ]);

    exit;
}

$nombre = $datos['nombre'] ?? '';
$apepat = $datos['apepat'] ?? '';
$hora = $datos['hora'] ?? '';
$localidad = $datos['localidad'] ?? '';
$tipoDisp = $datos['tipoDisp'] ?? '';
$modelo = $datos['modelo'] ?? '';
$precio = $datos['precio'] ?? '';
$fecha = $datos['fecha'] ?? '';
$telefono = $datos['telefono'] ?? '';
$prioridad = $datos['prioridad'] ?? '';

$sql = "INSERT INTO cuotas (nombre, apepat, hora, localidad, tipoDisp, modelo, precio, fecha, telefono, prioridad)
        VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

$consulta = $conexion->prepare($sql);
$resultado = $consulta->execute([$nombre, $apepat, $hora, $localidad, $tipoDisp, $modelo, $precio, $fecha, $telefono, $prioridad]);

if ($resultado) {
    echo json_encode([
        "mensaje" => "Registro guardado correctamente"
    ]);
} else {
    echo json_encode([
        "mensaje" => "Error al guardar el registro"
    ]);
}

?>