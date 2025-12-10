#!/bin/bash


# uso: ./update-data.sh data.csv
# a futuro la idea seria que las columnas dentro de data se llamen    float1, int1,str1....
CSV_FILE="$1"
CONTAINER="jose_db"
DB_USER="jose"
DB_NAME="invejose"

if [ -z "$CSV_FILE" ]; then
  echo "Uso: $0 <archivo CSV>"
  exit 1
fi

echo ">> Copiando CSV al contenedor..."
docker cp "$CSV_FILE" $CONTAINER:/tmp/data.csv

echo ">> Ejecutando actualización en Postgres..."
docker exec -i $CONTAINER psql -U $DB_USER -d $DB_NAME <<EOF

DROP TABLE IF EXISTS tmp_data;

CREATE TEMP TABLE tmp_data (
    ext_id INT,
    name TEXT,
    color TEXT
);

-- IMPORTAR CSV (DELIMITADO POR COMAS)
COPY tmp_data(ext_id, name, color)
FROM '/tmp/data.csv'
WITH (FORMAT csv, DELIMITER ',', QUOTE '"');

-- Contar registros cargados
SELECT 'Registros cargados en tmp_data: ' || COUNT(*) AS info_tmp
FROM tmp_data;

-- Actualizar tabla principal usando ext_id
UPDATE replenishment_items AS r
SET data = jsonb_build_object(
                'name', t.name,
                'color', t.color
           ),
    updated_at = NOW()
FROM tmp_data t
WHERE r.ext_id = t.ext_id;

-- Mostrar cuántas filas se actualizaron
SELECT 'Registros actualizados: ' || COUNT(*) AS updated_rows
FROM replenishment_items r
JOIN tmp_data t ON r.ext_id = t.ext_id;

EOF

echo ">> PROCESO COMPLETADO."

