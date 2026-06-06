# Flutter Smoke Shop

Mini aplicación Flutter Web para un Live Coding Workshop universitario. El proyecto usa datos smoke/mock y está pensado para explicar Flutter de forma sencilla durante una presentación de 1 hora.

## Objetivo del ejemplo

La app muestra una tienda ficticia llamada **Flutter Smoke Shop**. Sirve para practicar:

- estructura básica de un proyecto Flutter
- widgets de Material Design
- componentes reutilizables
- estado local con `StatefulWidget`
- renderizado de listas
- validaciones simples
- empty state
- retroalimentación visual con `SnackBar`

No usa backend, Firebase, base de datos, CI/CD ni paquetes extra para la funcionalidad principal.

## Requisitos

- Git
- Docker
- Docker Compose
- Navegador web

No necesita instalar Flutter localmente. Flutter se ejecuta dentro del contenedor Docker.

## Ejecutar con Docker

### Windows PowerShell

```powershell
git clone <URL_DEL_REPOSITORIO>
cd flutter_smoke_workshop
docker compose up --build
```

### Linux/macOS

```bash
git clone <URL_DEL_REPOSITORIO>
cd flutter_smoke_workshop
docker compose up --build
```

Cuando el contenedor termine de iniciar, abra:

```text
http://localhost:8080
```

El primer inicio puede tardar unos minutos porque Docker debe construir la imagen y Flutter debe preparar las dependencias.

## Ejecutar con Flutter local

Este paso es opcional. Solo aplica si ya tiene Flutter instalado localmente:

```bash
flutter run -d chrome
```

## Estructura principal

```text
lib/
  main.dart
  models/
    product.dart
  screens/
    home_screen.dart
  widgets/
    product_card.dart
```

- `main.dart`: punto de entrada de la app y configuración de `MaterialApp`.
- `models/product.dart`: modelo simple para representar un producto.
- `screens/home_screen.dart`: pantalla principal con estado local, formulario, lista y empty state.
- `widgets/product_card.dart`: componente reutilizable para mostrar cada producto.

## Actividad sugerida para live coding

1. Agregar un nuevo producto inicial en `home_screen.dart`.
2. Cambiar el diseño de `ProductCard`.
3. Modificar una validación del formulario.
4. Probar el botón **Limpiar lista**.
5. Explicar cómo `StatefulWidget` y `setState` actualizan la UI.

## Solución de problemas

### El puerto 8080 está ocupado

Detenga el proceso que usa el puerto 8080 o cambie el puerto publicado en `docker-compose.yml`:

```yaml
ports:
  - "8081:8080"
```

Luego abra:

```text
http://localhost:8081
```

### Docker no responde

Verifique que Docker Desktop o el servicio de Docker esté iniciado.

En Linux puede revisar el servicio con:

```bash
sudo systemctl status docker
```

### El contenedor tarda en iniciar

Es normal durante la primera ejecución. Docker descarga la imagen base de Flutter y Flutter prepara el proyecto web.

### Detener el contenedor

Presione `Ctrl + C` en la terminal donde se está ejecutando Docker Compose.

También puede detenerlo con:

```bash
docker compose down
```
