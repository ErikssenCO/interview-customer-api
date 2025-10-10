# Customer API - Rails 8 con Oracle Database

Este proyecto es una aplicación Rails 8 configurada para usar Oracle Database como sistema de gestión de base de datos.

## Requisitos previos

Para ejecutar este proyecto en tu máquina local, necesitas tener instalado:

### 1. Ruby y Rails

- **Ruby**: 3.4.6 (se recomienda usar rbenv o rvm)
- **Rails**: 8.0.3
- **Bundler**: 2.6.9 o superior

### 2. Oracle Instant Client

Este proyecto requiere Oracle Instant Client para conectarse a la base de datos Oracle.

#### Instalación en macOS (recomendado con Homebrew):

1. **Agregar el tap de Oracle Instant Client**:

   ```bash
   brew tap InstantClientTap/instantclient
   ```

2. **Instalar Instant Client Basic y SDK**:

   ```bash
   brew install instantclient-basic
   brew install instantclient-sdk
   ```

   Esto instalará Oracle Instant Client en `/opt/oracle/instantclient_23_3` (o la versión más reciente disponible).

3. **Verificar la instalación**:

   ```bash
   ls -la /opt/oracle/instantclient_23_3
   ```

   Deberías ver archivos como `libclntsh.dylib`, carpeta `sdk`, etc.

4. **Crear enlaces simbólicos necesarios** (requeridos para ruby-oci8):
   ```bash
   sudo ln -s /opt/oracle/instantclient_23_3 /opt/oracle/instantclient_23_3/lib
   sudo ln -s /opt/oracle/instantclient_23_3/sdk/include /opt/oracle/instantclient_23_3/include
   ```

#### Instalación manual en macOS (alternativa):

Si prefieres instalarlo manualmente o Homebrew no funciona:

1. **Descargar Oracle Instant Client Basic y SDK** desde [Oracle Downloads](https://www.oracle.com/database/technologies/instant-client/downloads.html)

   - Descarga: `instantclient-basic-macos-arm64.dmg` (para Apple Silicon)
   - Descarga: `instantclient-sdk-macos-arm64.dmg` (para Apple Silicon)
   - O las versiones x86_64 si usas Intel

2. **Montar e instalar los archivos DMG**:

   ```bash
   # Abre los archivos .dmg descargados (haz doble clic o usa el comando open)
   open ~/Downloads/instantclient-basic-macos-arm64*.dmg
   open ~/Downloads/instantclient-sdk-macos-arm64*.dmg

   # Esto montará las imágenes de disco. Copia el contenido a /opt/oracle
   sudo mkdir -p /opt/oracle
   sudo cp -R /Volumes/instantclient-basic-macos.arm64* /opt/oracle/
   sudo cp -R  /Volumes/instantclient-sdk-macos.arm64*/sdk /opt/oracle/instantclient_23_3/

   # Desmonta las imágenes
   hdiutil detach /Volumes/instantclient-basic-macos.arm64*
   hdiutil detach /Volumes/instantclient-sdk-macos.arm64*
   ```

   **Nota**: El nombre exacto del directorio puede variar según la versión (por ejemplo, `instantclient_23_3`). Ajusta el comando según corresponda.

3. **Crear enlaces simbólicos necesarios** (requeridos para ruby-oci8):
   ```bash
   sudo ln -s /opt/oracle/instantclient_23_3 /opt/oracle/instantclient_23_3/lib
   sudo ln -s /opt/oracle/instantclient_23_3/sdk/include /opt/oracle/instantclient_23_3/include
   ```

### 3. Base de datos Oracle

Necesitas acceso a una base de datos Oracle. Puedes usar:

- Oracle Database XE (Express Edition) - Gratis
- Oracle Cloud Free Tier
- Una instancia Oracle existente

## Configuración del proyecto

### 1. Clonar el repositorio

```bash
git clone <repository-url>
cd customer-api
```

### 2. Instalar las dependencias

**IMPORTANTE**: Debes exportar las variables de entorno antes de ejecutar `bundle install`:

```bash
export DYLD_LIBRARY_PATH=/opt/oracle/instantclient_23_3
export OCI_DIR=/opt/oracle/instantclient_23_3
bundle install
```

### 3. Configurar las variables de entorno

Copia el archivo de ejemplo y configura tus credenciales:

```bash
cp .env.example .env
```

Edita el archivo `.env` con tus credenciales de Oracle:

```env
ORACLE_USERNAME=tu_usuario
ORACLE_PASSWORD=tu_password
ORACLE_HOST=localhost
ORACLE_PORT=1521
ORACLE_DATABASE_DEV=//localhost:1521/XEPDB1

# Variables necesarias para ruby-oci8
DYLD_LIBRARY_PATH=/opt/oracle/instantclient_23_3
OCI_DIR=/opt/oracle/instantclient_23_3
```

### 4. Configurar la base de datos

```bash
# Exportar variables de entorno (si no las exportaste globalmente)
export DYLD_LIBRARY_PATH=/opt/oracle/instantclient_23_3
export OCI_DIR=/opt/oracle/instantclient_23_3

# Crear la base de datos (si es necesario)
rails db:create

# Ejecutar migraciones
rails db:migrate

# (Opcional) Cargar datos de prueba
rails db:seed
```

## Ejecutar el proyecto

### Servidor de desarrollo

```bash
# Asegúrate de exportar las variables de entorno
export DYLD_LIBRARY_PATH=/opt/oracle/instantclient_23_3
export OCI_DIR=/opt/oracle/instantclient_23_3

# Iniciar el servidor
rails server
```

La aplicación estará disponible en `http://localhost:3000`

### Ejecutar tests

```bash
rails test
```

### Consola de Rails

```bash
rails console
```

## Tecnologías utilizadas

- **Ruby**: 3.4.6
- **Rails**: 8.0.3
- **Base de datos**: Oracle Database
- **Adaptador**: activerecord-oracle_enhanced-adapter 8.0.0
- **Driver**: ruby-oci8 (desde GitHub para compatibilidad con Ruby 3.4.6)
- **Templates**: Slim
- **CSS**: Tailwind CSS

## Notas importantes

### ruby-oci8 desde GitHub

Este proyecto usa `ruby-oci8` desde el repositorio de GitHub en lugar de la versión de RubyGems porque:

- La versión 2.2.14 de RubyGems **no es compatible** con Ruby 3.4.6
- La versión de GitHub tiene los últimos parches de compatibilidad

### Variables de entorno obligatorias

**SIEMPRE** debes exportar estas variables antes de ejecutar comandos de Rails:

```bash
export DYLD_LIBRARY_PATH=/opt/oracle/instantclient_23_3
export OCI_DIR=/opt/oracle/instantclient_23_3
```

O agrégalas a tu archivo `.bashrc`, `.zshrc` o similar:

```bash
echo 'export DYLD_LIBRARY_PATH=/opt/oracle/instantclient_23_3' >> ~/.zshrc
echo 'export OCI_DIR=/opt/oracle/instantclient_23_3' >> ~/.zshrc
source ~/.zshrc
```

## Troubleshooting

### Error: "libclntsh.dylib not found"

Asegúrate de que las variables de entorno `DYLD_LIBRARY_PATH` y `OCI_DIR` estén configuradas correctamente.

### Error al compilar ruby-oci8

Verifica que los enlaces simbólicos existan:

```bash
ls -la /opt/oracle/instantclient_23_3/lib
ls -la /opt/oracle/instantclient_23_3/include
```

### Problemas de conexión a Oracle

1. Verifica que tu base de datos Oracle esté corriendo
2. Confirma que las credenciales en `.env` sean correctas
3. Prueba la conexión con `rails db:migrate:status`

## Documentación adicional

Para más detalles sobre la configuración de Oracle, consulta [ORACLE_SETUP.md](ORACLE_SETUP.md)

## Recursos

- [Ruby on Rails Guides](https://guides.rubyonrails.org/)
- [Oracle Enhanced Adapter](https://github.com/rsim/oracle-enhanced)
- [ruby-oci8](https://github.com/kubo/ruby-oci8)
- [Oracle Instant Client](https://www.oracle.com/database/technologies/instant-client.html)
