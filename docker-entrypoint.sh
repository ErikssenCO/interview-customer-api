#!/bin/bash
set -e

# Eliminar el archivo PID del servidor si existe
rm -f /app/tmp/pids/server.pid

# Esperar a que la base de datos esté lista (si es necesario)
echo "Esperando a que Oracle esté listo..."
until nc -z ${ORACLE_HOST:-oracle-dev} ${ORACLE_PORT:-1521} 2>/dev/null; do
  echo "Oracle no está listo - esperando..."
  sleep 2
done

echo "Oracle está listo - iniciando aplicación Rails..."

# Solo preparar la base de datos del entorno actual (development)
# No intentar preparar test u otros entornos
RAILS_ENV=${RAILS_ENV:-development} bundle exec bin/rails db:prepare

# Configurar NLS_LANG para evitar warnings
export NLS_LANG=AMERICAN_AMERICA.UTF8

# Ejecutar el comando pasado como argumentos
exec "$@"
