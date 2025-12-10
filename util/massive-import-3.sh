#!/bin/bash
# Uso: ./massive-import-3.sh
# Usa exclusivamente: jose_db:/tmp/replenishment.csv

CONTAINER=jose_db
TABLA=replenishment_items
CSV_IN_CONTAINER=/tmp/replenishment.csv
AWK_IN_CONTAINER=/tmp/replenishment.awk

set -euo pipefail

echo "[INFO] Verificando que el CSV exista en el contenedor..."
docker exec -i "$CONTAINER" test -s "$CSV_IN_CONTAINER" || {
  echo "[ERROR] El archivo $CSV_IN_CONTAINER NO existe o está vacío en el contenedor $CONTAINER"
  exit 1
}

echo "[INFO] Escribiendo AWK dentro del contenedor (sobrescribe $AWK_IN_CONTAINER)..."

# IMPORTANTE: usamos -i para pasar el heredoc por STDIN al docker exec
docker exec -i "$CONTAINER" sh -c "cat > '$AWK_IN_CONTAINER'" <<'AWK_EOF'
#!/usr/bin/awk -f
BEGIN { FS="," }
# aceptar líneas con al menos 2 campos y primer campo numérico
NF >= 2 && $1 ~ /^[0-9]+$/ {
    gsub(/\r/, "", $0)
    ext_id = $1
    name   = $2

    gsub(/^ +| +$/, "", ext_id)
    gsub(/^ +| +$/, "", name)

    # generar json simple (string-escape mínimo)
    gsub(/"/, "\\\"", name)    # escapar comillas en name
    json = sprintf("{\"ext_id\":\"%s\",\"name\":\"%s\"}", ext_id, name)

    print ext_id "\t" json
}
AWK_EOF

echo "[INFO] Forzando permisos y comprobando tamaño del AWK en el contenedor..."
docker exec -i "$CONTAINER" chmod +x "$AWK_IN_CONTAINER" >/dev/null 2>&1 || true
docker exec -i "$CONTAINER" ls -l "$AWK_IN_CONTAINER"

echo "[INFO] Vista previa: primeras 3 líneas procesadas por AWK (desde dentro del contenedor):"
docker exec -i "$CONTAINER" sh -c "awk -f '$AWK_IN_CONTAINER' $CSV_IN_CONTAINER | head -n 3" || true

echo "[INFO] Ejecutando COPY en PostgreSQL..."
docker exec -i "$CONTAINER" psql -U jose -d invejose -c "\
COPY $TABLA (ext_id, data) \
FROM PROGRAM 'awk -f $AWK_IN_CONTAINER $CSV_IN_CONTAINER' \
WITH (FORMAT text);"

echo "[INFO] Hecho."

