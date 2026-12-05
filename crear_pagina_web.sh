#!/bin/bash

FICHERO="$(dirname "$0")/color.txt"
COLOR=$(head -n 1 "$FICHERO" | tr -d '[:space:]')
DIR="$(dirname "$0")/web"

cat >"$DIR/index.html" <<EOF

<!DOCTYPE html>
<html lang="es">
<head>
	<meta charset="UTF-8">
	<title> Práctica Página web HTML</title>
	<style>
	body {background-color: $COLOR; color: black; font-family: Arial, sans-serif; text-align: center; }
	</style>
</head>
<body>
	<h1>Prácticas GitHUb y Docker</h1>
	<p>Página creada gracias a un Script en Bash</p>
</body>
</html>
EOF

echo "El index se hizo con el fondo de $COLOR"
