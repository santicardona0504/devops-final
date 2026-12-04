# Proyecto Final DevOps - estudiante07

## 1. Descripción

Proyecto académico de una API para la gestión de tareas, desarrollada en Python y conectada a PostgreSQL. Se implementa utilizando Docker, herramientas de seguridad y monitoreo.

## 2. Tecnologías utilizadas

- Python y Flask.
- PostgreSQL.
- Docker y Docker Compose.
- Git y GitHub.
- Gitleaks.
- Semgrep.
- Syft.
- Trivy.
- Hadolint.

## 3. Estructura del proyecto

- `app/`: código fuente de la aplicación.
- `Dockerfile`: configuración de la imagen de la API.
- `docker-compose.yml`: configuración de los servicios.
- `.env.example`: plantilla de variables de entorno.
- `.gitignore`: archivos excluidos de Git.
- `seguridad.sh`: script de seguridad y monitoreo.
- `reports/`: resultados de los análisis de seguridad.
- `monitoreo.log`: registro del monitoreo.
- `INSTRUCCIONES.md`: instrucciones del proyecto.

## 4. Puesta en marcha

Clonar el repositorio:

```bash
git clone https://github.com/santicardona0504/devops-final.git
cd devops-final
```

Crear y configurar las variables de entorno:

```bash
cp .env.example .env
nano .env
```

Configurar el estudiante, el puerto y la contraseña de PostgreSQL. El archivo `.env` no debe subirse a GitHub.

Construir e iniciar los contenedores:

```bash
docker compose up -d --build
```

Verificar los contenedores:

```bash
docker ps
```

Acceder a la API:

```text
http://localhost:8007/
```

## 5. Comandos Linux utilizados

### Exploración y configuración

```bash
cd ~/proyectos/devops-final
ls -la
find . -maxdepth 2 -type f | sort
cat INSTRUCCIONES.md
cat .env.example
cp .env.example .env
nano .env
nano docker-compose.yml
docker compose config
```

### Docker

```bash
# Ver imágenes descargadas
docker images

# Ver imágenes del proyecto
docker compose images

# Ver contenedores activos
docker ps

# Ver todos los contenedores
docker ps -a

# Construir e iniciar servicios
docker compose up -d --build

# Probar la API
curl http://localhost:8007/
curl http://localhost:8007/health
```

### Seguridad y monitoreo

Crear la carpeta de reportes y el script:

```bash
mkdir -p reports
nano seguridad.sh
chmod +x seguridad.sh
```

Verificar las herramientas instaladas:

```bash
for herramienta in gitleaks semgrep syft trivy hadolint; do
    echo "$herramienta:"
    command -v "$herramienta" || echo "No instalado"
done
```

Ejecutar los análisis:

```bash
./seguridad.sh
```

Consultar los resultados:

```bash
ls -lh reports/
ls -lh monitoreo.log
tail -40 monitoreo.log
```

### Git y GitHub

Consultar el estado del repositorio:

```bash
git status --short
git status
```

Configurar los archivos ignorados y comprobar que `.env` esté protegido:

```bash
nano .gitignore
git check-ignore -v .env
git ls-files .env
```

Agregar los archivos del proyecto:

```bash
git add .gitignore docker-compose.yml monitoreo.log reports/ seguridad.sh
```

Crear y publicar los cambios:

```bash
git commit -m "feat: agregar Docker, seguridad y monitoreo"
git push origin main
```

Actualizar los reportes:

```bash
git add seguridad.sh monitoreo.log reports/
git commit -m "fix: completar reportes de seguridad"
git push origin main
```

Actualizar la documentación:

```bash
nano README.md
git add README.md
git commit -m "docs: completar documentacion del proyecto"
git push origin main
```

Consultar el historial de cambios:

```bash
git log --oneline --graph
```

## 6. Seguridad

- El archivo `.env` está excluido de Git.
- PostgreSQL no publica su puerto al exterior.
- Los resultados de seguridad se almacenan en `reports/`.
- El monitoreo registra el estado de la API y los contenedores.

## 7. Autor

Santiago Cardona  
Estudiante 07 - Proyecto académico DevOps.
