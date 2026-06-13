# Flutter Smoke Shop

Aplicación desarrollada para el Live Coding Workshop del curso **Diseño y Programación de Plataformas Móviles**.

El objetivo de este proyecto es mostrar los conceptos básicos de Flutter mediante una aplicación sencilla utilizando datos smoke y una estructura fácil de entender para estudiantes que están teniendo su primer contacto con el framework.

## ¿Qué vamos a ver?

Durante el workshop se mostrarán conceptos básicos de Flutter:

* Estructura de un proyecto Flutter.
* Widgets y Material Design.
* Componentes reutilizables.
* Manejo de estado con `StatefulWidget`.
* Formularios y validaciones.
* Listas dinámicas.
* Retroalimentación visual mediante `SnackBar`.

La aplicación representa una pequeña tienda ficticia llamada **Flutter Smoke Shop**.

---

# Requisitos

Antes de iniciar asegúrese de tener instalado:

* Git
* Docker Desktop
* Android Studio
* Android Emulator configurado
* Android SDK Platform Tools (ADB)

No es necesario instalar Flutter localmente.

---

# Clonar el proyecto

```bash
git clone https://github.com/USUARIO/flutter-shop-workshop.git

cd flutter-shop-workshop
```

---

# Preparar Docker

Construir la imagen:

```bash
docker compose build
```

Este proceso puede tardar algunos minutos la primera vez porque Docker debe descargar la imagen base de Flutter.

---

# Ejecutar la aplicación

## Paso 1: Iniciar el emulador

Abrir Android Studio.

Ir a:

```text
More Actions → Virtual Device Manager
```

Iniciar cualquier dispositivo Android disponible.

Esperar a que el emulador termine de cargar completamente.

---

## Paso 2: Verificar el emulador

En una terminal ejecutar:

```bash
adb devices
```

Debe aparecer algo similar a:

```text
emulator-5554    device
```

---

## Paso 3: Verificar Flutter dentro de Docker

```bash
docker compose run --rm flutter flutter devices
```

Si todo está correcto, Flutter debería detectar el emulador Android.

---

## Paso 4: Ejecutar la aplicación

```bash
docker compose run --rm flutter flutter run -d emulator-5554
```

Si el identificador del emulador es diferente, utilizar el que aparece en el comando:

```bash
flutter devices
```

---

# Estructura del proyecto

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

### main.dart

Punto de entrada de la aplicación.

### product.dart

Modelo utilizado para representar los productos.

### home_screen.dart

Pantalla principal que contiene:

* Lista de productos.
* Formulario de creación.
* Validaciones.
* Estado vacío.
* SnackBars.

### product_card.dart

Widget reutilizable utilizado para mostrar cada producto.

---

# Actividad del Workshop

Durante el Live Coding realizaremos los siguientes cambios:

### 1. Agregar un nuevo producto

Agregar un nuevo producto a la lista inicial.

### 2. Modificar ProductCard

Cambiar algunos elementos visuales de la tarjeta de productos.

### 3. Agregar una validación

Modificar el formulario para exigir un mínimo de caracteres en el nombre.

### 4. Personalizar el SnackBar

Cambiar el mensaje mostrado cuando se agrega un producto.

### 5. Probar el estado vacío

Eliminar todos los productos usando el botón "Limpiar lista".

---

# Comandos útiles

Ver dispositivos:

```bash
docker compose run --rm flutter flutter devices
```

Ejecutar la aplicación:

```bash
docker compose run --rm flutter flutter run -d emulator-5554
```

Obtener dependencias:

```bash
docker compose run --rm flutter flutter pub get
```

Verificar instalación:

```bash
docker compose run --rm flutter flutter doctor
```

---

# Solución de problemas

### Docker no inicia

Verificar que Docker Desktop esté abierto.

### El emulador no aparece

Ejecutar:

```bash
adb devices
```

Si no aparece ningún dispositivo, reiniciar el emulador desde Android Studio.

### Flutter no detecta el dispositivo

Ejecutar:

```bash
docker compose run --rm flutter flutter devices
```

### La primera ejecución tarda mucho

Es normal. Docker debe descargar la imagen de Flutter y preparar las dependencias necesarias.

---

# Nota

Este proyecto fue creado únicamente con fines educativos para demostrar conceptos básicos de Flutter durante un workshop académico.
