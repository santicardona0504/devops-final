
#!/bin/bash

# Proyecto DevOps - estudiante07
# Analisis de seguridad y monitoreo

set -u

mkdir -p reports
FECHA=$(date '+%Y-%m-%d %H:%M:%S')

echo "Iniciando analisis: $FECHA"

ejecutar() {
    nombre="$1"
    shift

    echo "Ejecutando $nombre..."
    if ! command -v "$1" >/dev/null 2>&1; then
        echo "$nombre no esta instalado." | tee "reports/${nombre}.log"
        return
    fi

    "$@" 
    resultado=$?

    if [ "$resultado" -eq 0 ]; then
        echo "$nombre finalizado correctamente."
    else
        echo "$nombre termino con advertencias o errores."
    fi
}

# 1. Gitleaks
ejecutar "gitleaks" gitleaks detect \
    --source . \
    --report-format json \
    --report-path reports/gitleaks.json \
    --exit-code 0

# 2. Semgrep
ejecutar "semgrep" semgrep scan \
    --config auto \
    --json \
    --output reports/semgrep.json .

# 3. Syft
ejecutar "syft" syft dir:. \
    -o json=reports/syft.json

# 4. Trivy
ejecutar "trivy" trivy fs \
    --format json \
    --output reports/trivy.json .

# 5. Hadolint
echo "Ejecutando hadolint..."

if hadolint --format json Dockerfile > reports/hadolint.json; then
    echo "Hadolint finalizado correctamente."
else
    echo "Hadolint encontró advertencias o errores. Revisa reports/hadolint.json"
fi

# 6. Funcion de monitoreo
monitorear() {
    {
        echo "=================================="
        echo "Monitoreo: $(date '+%Y-%m-%d %H:%M:%S')"
        echo "=================================="

        echo "Estado de la API:"
        curl -s -o /dev/null -w "HTTP %{http_code}\n" \
            --max-time 10 http://localhost:8007/ || echo "API no responde"

        echo ""
        echo "Estado de los contenedores:"
        docker inspect -f '{{.Name}}: {{.State.Status}}' \
            est07_api est07_db 2>&1

        echo ""
        echo "Ultimos registros de la API:"
        docker logs --tail 10 est07_api 2>&1

        echo ""
        echo "Ultimos registros de PostgreSQL:"
        docker logs --tail 10 est07_db 2>&1

    } >> monitoreo.log
}

# Ejecutar monitoreo
monitorear

echo "Proceso finalizado."
echo "Resultados guardados en reports/ y monitoreo.log"

echo "Proceso finalizado."
echo "Resultados guardados en reports/ y monitoreo.log"
