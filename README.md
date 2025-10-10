# Customer Application

Aplicación Rails con Oracle Database.

## 🚀 Inicio Rápido con Docker

### Prerrequisitos

- Docker Desktop instalado
- Docker Compose v2+

### 1️⃣ Descargar Oracle Instant Client (REQUERIDO)

# Oracle Instant Client

Este directorio debe contener Oracle Instant Client para que **ruby-oci8** funcione en Docker.

**Este paso es OBLIGATORIO** - El build de Docker fallará sin estos archivos.

## Crear la carpeta oracle en la raíz del proyecto

```bash

mkdir oracle
```

## 📥 Instrucciones de descarga:

### 1. Descargar archivos

Ve a: https://www.oracle.com/database/technologies/instant-client/linux-x86-64-downloads.html

**Descarga estos DOS archivos** (versión 21 o superior recomendada):

- ✅ **Basic Light Package** o **Basic Package**: `instantclient-basic-linuxx64.zip`
- ✅ **SDK Package**: `instantclient-sdk-linuxx64.zip`

**IMPORTANTE:** Descarga la versión para **Linux x86-64**, NO la de macOS.

### 2. Descomprimir

```bash

cd oracle/
unzip instantclient-basic-linuxx64.zip
unzip -o instantclient-sdk-linuxx64.zip
cd ..
```

### 3. Verificar estructura

La estructura debe quedar así:

```
oracle/
├── instantclient_XX_Y/          # ← Directorio descomprimido
│   ├── libclntsh.so            # ← Archivo principal
│   ├── libclntsh.so.XX.1
│   ├── libnnz.so
│   ├── sdk/                    # ← Del SDK package
│   │   └── include/
│   │       └── oci.h
│   └── ... (otros archivos .so)               # ← Este archivo
└── *.zip (opcional - puedes eliminarlos)
```

### 4. Construir Docker

```bash

docker-compose build web
```

## ❓ Problemas comunes

**Error: "No such file or directory" al construir**

- Asegúrate de haber descomprimido ambos archivos ZIP
- Verifica que existe el directorio `instantclient_XX_Y/` (no debe estar vacío)

**Error: "libclntsh.so not found"**

- Descarga el package "Basic" o "Basic Light", no otros packages
- Verifica que `libclntsh.so` existe dentro del directorio instantclient

**¿Necesito Oracle Instant Client en mi Mac?**

- No, solo se necesita dentro del contenedor Docker
- Descarga la versión Linux x86-64 aunque uses Mac con Apple Silicon

## 📝 Nota

Los archivos de Oracle Instant Client están en `.gitignore` para no subirlos al repositorio (son muy grandes).

**Cada desarrollador debe descargarlos una vez** al clonar el proyecto.

### 2️⃣ Construir e Iniciar

```bash

# Construir las imágenes
docker-compose build

# Iniciar los servicios
docker-compose up
```

La aplicación estará disponible en: **http://localhost:3000**

### 3️⃣ Configurar la base de datos (primera vez)

```bash

# Crear la base de datos
docker-compose exec web bundle exec rails db:create

# Ejecutar migraciones
docker-compose exec web bundle exec rails db:migrate

# (Opcional) Cargar datos de prueba
docker-compose exec web bundle exec rails db:seed
```

## 🛠️ Comandos útiles

```bash

# Iniciar en background
docker-compose up -d

# Ver logs
docker-compose logs -f web

# Detener servicios
docker-compose down

# Acceder a Rails console
docker-compose exec web bundle exec rails console

# Ejecutar tests
docker-compose exec web bundle exec rails test

# Reconstruir después de cambios en Gemfile
docker-compose up --build
```

## 🗃️ Base de datos

El proyecto usa Oracle Database en Docker:

- **Desarrollo**: `oracle-dev` en puerto `1521`
- **Test**: `oracle-test` en puerto `1522`

Credenciales (ver `docker-compose.yml`):

- Usuario: `railsapp_dev` / `railsapp_test`
- Password: `railspass`

## 📁 Estructura del proyecto

```
.
├── app/                    # Código de la aplicación
├── config/
│   └── database.yml       # Configuración de BD (usa variables de entorno)
├── docker-compose.yml     # Orquestación de servicios
├── Dockerfile.dev         # Imagen de desarrollo
├── docker-entrypoint.sh   # Script de inicio del contenedor
├── oracle/
│   ├── instantclient_*/   # Oracle Instant Client (descargar manualmente)
│   └── README.md          # Instrucciones de descarga
└── README.md              # Este archivo
```

## 🐛 Solución de problemas

### El servidor no inicia

```bash

# Ver logs completos
docker-compose logs web

# Verificar que Oracle esté corriendo
docker-compose ps
```

### Error de conexión a Oracle

```bash

# Verificar que Oracle esté healthy
docker-compose ps

# Probar conexión manualmente
docker-compose exec web bundle exec rails runner "ActiveRecord::Base.connection.execute('SELECT 1 FROM DUAL')"
```

### Reinstalar gemas

```bash

# Limpiar volumen de gemas
docker-compose down -v
docker volume rm customer_bundle-cache

# Reconstruir
docker-compose up --build
```

## 🔧 Desarrollo local (sin Docker)

Si prefieres correr Rails localmente:

1. Instala Ruby 3.4.6
2. Instala Oracle Instant Client para tu sistema operativo
3. Configura las variables de entorno (ver `.env.example`)
4. `bundle install`
5. `rails server`

**Nota:** Usar Docker es la forma recomendada para evitar problemas de configuración.

## 📚 Más información

- [Documentación de Rails](https://guides.rubyonrails.org/)
- [Oracle Enhanced Adapter](https://github.com/rsim/oracle-enhanced)
- [Docker Compose](https://docs.docker.com/compose/)
