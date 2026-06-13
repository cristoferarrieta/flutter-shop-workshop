# Flutter Smoke Shop

Flutter Smoke Shop es una aplicación Flutter sencilla que demuestra un flujo de catálogo de productos. Permite listar productos, agregarlos mediante un formulario con validaciones y gestionar el estado local de la lista, con retroalimentación visual y manejo del estado vacío.

El proyecto está construido con Material Design y widgets reutilizables. Puede ejecutarse como aplicación móvil en Android Emulator o como Flutter Web mediante Docker.

## Características

- Listado de productos
- Formulario para crear productos
- Validación de formularios
- Tarjetas reutilizables para productos
- Manejo de estado vacío
- Retroalimentación visual con SnackBar
- Ejecución en Android Emulator
- Ejecución alternativa con Docker Web

## Ejecución rápida

### Opción móvil: Android Emulator

Esta opción ejecuta la app como aplicación móvil real en un emulador Android. Requiere tener Flutter instalado localmente.

```powershell
flutter pub get
flutter devices
flutter run -d emulator-5554
```

Si el emulador tiene otro identificador, reemplace `emulator-5554` por el valor mostrado en `flutter devices`.

### Opción alternativa: Docker Web

Esta opción no requiere tener Flutter instalado localmente. Ejecuta la app como Flutter Web dentro de Docker.

```powershell
docker compose up -d --build
docker compose ps
```

Abrir:

```text
http://localhost:8080
```

Para detener la aplicación:

```powershell
docker compose down
```

Nota: Docker Web es útil como alternativa de ejecución, pero no reemplaza la validación en Android Emulator.

## Requisitos

Para ejecutar como aplicación móvil en Android Emulator:

- Git
- Flutter stable
- Android Studio
- Android Emulator configurado

Para ejecutar con Docker Web:

- Git
- Docker Desktop

## Clonar el proyecto

```powershell
git clone https://github.com/cristoferarrieta/flutter-shop-workshop.git
cd flutter-shop-workshop
```

## Estructura del proyecto

```text
lib/
├── main.dart
├── models/
│   └── product.dart
├── screens/
│   └── home_screen.dart
└── widgets/
    └── product_card.dart
```

- `main.dart`: punto de entrada de la aplicación.
- `models/product.dart`: modelo que representa un producto.
- `screens/home_screen.dart`: pantalla principal con la lista de productos, el formulario de creación, las validaciones, el estado vacío y los SnackBars.
- `widgets/product_card.dart`: widget reutilizable para mostrar cada producto.

## Ejercicios de desarrollo

Este proyecto se puede extender con cambios pequeños de interfaz y manejo de estado, por ejemplo:

- Agregar un nuevo producto inicial
- Actualizar el diseño de la tarjeta de producto
- Agregar una validación adicional al formulario
- Personalizar el mensaje del SnackBar
- Probar el estado vacío

## Comandos útiles

Ejecutar en Android Emulator:

```powershell
flutter pub get
flutter devices
flutter run -d emulator-5554
```

Ejecutar con Docker Web:

```powershell
docker compose up -d --build
```

Ver estado del contenedor:

```powershell
docker compose ps
```

Ver logs del contenedor:

```powershell
docker compose logs flutter
```

Detener Docker:

```powershell
docker compose down
```

Ver dispositivos disponibles para Flutter local:

```powershell
flutter devices
```

## Solución de problemas

### Flutter no detecta el emulador

Ejecute:

```powershell
flutter devices
```

Si no aparece un dispositivo Android, abra Android Studio y levante un emulador desde Device Manager.

### Flutter no se reconoce como comando

Flutter no está instalado o no está agregado al PATH del sistema. Use Docker Web si no tiene Flutter instalado localmente.

### Docker no inicia

Verifique que Docker Desktop esté abierto antes de ejecutar:

```powershell
docker compose up -d --build
```

### El contenedor no aparece corriendo

Ejecute:

```powershell
docker compose ps
```

Si el contenedor está detenido, revise los logs desde Docker Desktop o con:

```powershell
docker compose logs flutter
```

### Docker Web funciona, pero no se ve como móvil

Docker ejecuta Flutter Web. Para validar la app como móvil, use Android Emulator.

Opcionalmente, puede usar el modo responsive del navegador para revisar tamaños móviles:

```text
F12 → Ctrl + Shift + M
```
