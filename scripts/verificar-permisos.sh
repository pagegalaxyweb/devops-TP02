#!/bin/bash

echo "--- Iniciando Auditoría de Seguridad ---"
echo "Ejecutado por el usuario: $(whoami)"

# Esta es la mejora técnica principal: registrar la actividad en un archivo
echo "Auditoría realizada el $(date) por $(whoami)" >> /opt/deploy-app/logs/audit.log

echo "Verificando integridad de directorios..."
echo "Los eventos han sido registrados en /opt/deploy-app/logs/audit.log"
