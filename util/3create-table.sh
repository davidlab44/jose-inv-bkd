#!/bin/bash

# create-table-v2.sh
# Uso: ./create-table-v2.sh nombre_tabla
# create angular service asap

if [ $# -ne 1 ]; then
  echo "Uso: $0 <nombre_tabla>"
  exit 1
fi

TABLA="$1"
SECUENCIA="${TABLA}_id_seq"

# SQL sin expansión (literal)
read -r -d '' SQL <<'EOF'
-- Crear función para updated_at
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Crear tabla
CREATE TABLE IF NOT EXISTS __TABLA__ (
    id SERIAL PRIMARY KEY,
    ext_id INT,
    state TEXT DEFAULT NULL,
    created_at TIMESTAMPTZ DEFAULT now(),
    updated_at TIMESTAMPTZ DEFAULT now(),
    data JSONB NOT NULL
);

-- Crear trigger
DROP TRIGGER IF EXISTS trg___TABLA___updated_at ON __TABLA__;
CREATE TRIGGER trg___TABLA___updated_at
BEFORE UPDATE ON __TABLA__
FOR EACH ROW
EXECUTE FUNCTION update_updated_at_column();

-- Permisos
GRANT USAGE, SELECT ON SEQUENCE __SECUENCIA__ TO web_anon;
GRANT UPDATE ON SEQUENCE __SECUENCIA__ TO web_anon;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.__TABLA__ TO web_anon;
EOF

# Sustituir variables
SQL="${SQL//__TABLA__/$TABLA}"
SQL="${SQL//__SECUENCIA__/$SECUENCIA}"

# Ejecutar
docker exec -i jose_db psql -U jose -d invejose -c "$SQL"

