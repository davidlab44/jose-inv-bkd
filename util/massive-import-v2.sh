#!/bin/bash

#./massive-import.sh /tmp/users.csv

if [ $# -ne 1 ]; then
  echo "Uso: $0 <archivo CSV>"
  exit 1
fi

CSV="$1"
TABLA="replenishment_item"

SQL=$(cat <<EOF
COPY $TABLA (ext_id, data)
FROM PROGRAM \$\$
awk -F',' '
  NF >= 3 && \$1 ~ /^[0-9]+$/ {
    gsub(/\\r/, "", \$0);

    ext_id=\$1;
    name=\$2;
    role=\$3;

    gsub(/^ +| +$/, "", ext_id);
    gsub(/^ +| +$/, "", name);
    gsub(/^ +| +$/, "", role);

    json = sprintf("{\\"name\\": \\"%s\\", \\"role\\": %s}", name, role);

    print ext_id "\\t" json;
  }
' "$CSV"
\$\$
WITH (FORMAT text);
EOF
)

docker exec -i jose_db psql -U jose -d invejose -c "$SQL"

