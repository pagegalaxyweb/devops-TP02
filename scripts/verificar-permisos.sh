#!/bin/bash
echo "=== INICIANDO AUDITORÍA DE SEGURIDAD TP02 ==="

# 1. Verificar Usuario y Grupo
id devops-deploy &>/dev/null && echo "[OK] Usuario 'devops-deploy' existe" || echo "[ERROR] No existe el usuario"
getent group deploy-team &>/dev/null && echo "[OK] Grupo 'deploy-team' existe" || echo "[ERROR] No existe el grupo"

# 2. Verificar Permisos de carpetas
check_perm() {
    local perm=$(stat -c "%a" "$1")
    if [ "$perm" == "$2" ]; then
        echo "[OK] $1 → $perm"
    else
        echo "[FAIL] $1 → tiene $perm pero debería ser $2"
    fi
}

check_perm "/opt/deploy-app/scripts" "750"
check_perm "/opt/deploy-app/logs" "770"
check_perm "/opt/deploy-app/config" "750"

# 3. Pruebas de acceso
echo "--- Pruebas de Acción ---"
sudo -u devops-deploy test -r /opt/deploy-app/config/app.conf && echo "[OK] Puede LEER config"
sudo -u devops-deploy test -w /opt/deploy-app/config/app.conf || echo "[OK] No puede ESCRIBIR config (correcto)"
sudo -u devops-deploy test -w /opt/deploy-app/logs/deploy.log && echo "[OK] Puede ESCRIBIR logs"

# 4. Verificar sudo
sudo -u devops-deploy sudo -l &>/dev/null
[ $? -ne 0 ] && echo "[OK] Sin privilegios sudo (seguridad correcta)" || echo "[RIESGO] El usuario tiene acceso a sudo"

echo "=== AUDITORÍA FINALIZADA ==="
