#!/bin/bash

# Uso: ./massive-update-color.sh archivo_colores.csv
# CSV debe tener: ext_id,color

if [ $# -ne 1 ]; then
  echo "Uso: $0 <archivo CSV con ext_id,color>"
  exit 1
fi

CSV="$1"
CONTAINER="jose_db"
TABLE="replenishment_items"

echo "[INFO] Copiando CSV al contenedor..."
docker cp "$CSV" "$CONTAINER:/tmp/colors_update.csv"

echo "[INFO] Creando archivo SQL temporal..."
SQL_TEMP=$(mktemp)

cat > "$SQL_TEMP" <<'EOF'
-- Procesar cada línea del CSV
-- Formato esperado: ext_id,color
\set ON_ERROR_STOP on

CREATE TEMP TABLE tmp_color_update (
  ext_id INTEGER,
  color TEXT
);

COPY tmp_color_update (ext_id, color)
FROM '/tmp/colors_update.csv'
CSV;

-- Actualizar JSONB agregando o reemplazando data.color
UPDATE replenishment_items r
SET data = jsonb_set(
              r.data,
              '{color}',
              to_jsonb(t.color),
              true
          )
FROM tmp_color_update t
WHERE r.ext_id = t.ext_id;

EOF

echo "[INFO] Ejecutando actualización..."
docker exec -i "$CONTAINER" psql -U jose -d invejose < "$SQL_TEMP"

echo "[INFO] Limpieza..."
rm "$SQL_TEMP"

echo "[INFO] Proceso completado."

