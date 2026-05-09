# TP02 — Gestión de usuarios y permisos en Linux
Configuración de un usuario de sistema con permisos granulares para deploy automatizado[cite: 147, 148].

## Escenario
Usuario `devops-deploy` que puede ejecutar scripts y escribir logs, pero no puede modificar archivos de configuración ni usar sudo[cite: 149, 150]. Es un patrón real usado en pipelines CI/CD[cite: 151].

## Modelo de permisos
| Recurso | Propietario | Grupo | Permisos | devops-deploy puede |
|---|---|---|---|---|
| `/opt/deploy-app/scripts` | devops-deploy | deploy-team | 750 | leer + ejecutar [cite: 155] |
| `/opt/deploy-app/logs` | devops-deploy | deploy-team | 770 | leer + escribir [cite: 156] |
| `/opt/deploy-app/config` | root | deploy-team | 750 | solo leer [cite: 157] |

## Uso
1. **Crear usuario y estructura:**
   ```bash
   sudo groupadd deploy-team
   sudo useradd --create-home --shell /bin/bash --groups deploy-team devops-deploy
