# 🌟 Auto-Ayúdate

**Auto-Ayúdate** es una aplicación móvil de autoayuda emocional y bienestar personal diseñada para ayudarte a gestionar tus emociones, registrar tu estado emocional diario y llevar un diario personal.

## ✨ Características

- 📊 **Monitoreo Emocional**: Registra y visualiza tu estado emocional a lo largo del tiempo con gráficas interactivas
- 📔 **Diario Personal**: Escribe y gestiona tus pensamientos y experiencias diarias
- 🔐 **Autenticación Segura**: Sistema de usuario para mantener tus datos privados
- 🎵 **Sonido Relajante**: Música y audio para meditación y relajación
- 🎨 **Interfaz Moderna**: Diseño intuitivo y atractivo con temas personalizables
- 💾 **Almacenamiento Local**: Datos persistentes sin necesidad de conexión a internet
- 🌍 **Soporte en Español**: Interfaz completamente en español
- 📱 **Multiplataforma**: Compatible con Android, iOS, Web, Windows, macOS y Linux

## 🛠️ Requisitos Previos

Antes de instalar Auto-Ayúdate, asegúrate de tener instalado:

- **Flutter SDK**: Versión 3.11.0 o superior
  - [Instalar Flutter](https://flutter.dev/docs/get-started/install)
- **Dart SDK**: Incluido con Flutter
- **Android Studio** o **Xcode** (según la plataforma que desees compilar)
- **Git**: Para clonar el repositorio

### Verificar Instalación

```bash
flutter --version
dart --version
flutter doctor
```

## 📥 Instalación

### 1. Clonar el Repositorio

```bash
git clone <URL_DEL_REPOSITORIO>
cd auto_ayudate
```

### 2. Obtener Dependencias

```bash
flutter pub get
```

### 3. Generar Archivos Requeridos

El proyecto utiliza generadores de código (build_runner y hive_generator). Ejecuta:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### 4. Ejecutar la Aplicación

#### En emulador/dispositivo Android
```bash
flutter run
```

#### En dispositivo iOS
```bash
flutter run -d iphone
```

#### En Web
```bash
flutter run -d chrome
```

#### En Windows, macOS o Linux
```bash
flutter run -d windows  # Windows
flutter run -d macos    # macOS
flutter run -d linux    # Linux
```

## 🚀 Uso

### Pantalla de Bienvenida
Al iniciar la aplicación, verás la pantalla de bienvenida (splash screen) que te llevará automáticamente a la pantalla de autenticación.

### Autenticación
1. Crea una nueva cuenta o inicia sesión con tus credenciales
2. Los datos se sincronizarán localmente en tu dispositivo

### Registrar tu Estado Emocional
1. Navega a la sección de "Emociones"
2. Selecciona tu estado emocional actual
3. Añade notas o contexto si lo deseas
4. Guarda tu registro

### Escribir en tu Diario
1. Ve a la sección de "Diario"
2. Haz clic en "Crear nueva entrada"
3. Escribe tus pensamientos y experiencias
4. Guarda tu entrada

### Visualizar Gráficas
1. Accede a la sección de "Análisis" o "Estadísticas"
2. Observa tus patrones emocionales a través del tiempo
3. Ajusta los filtros de fecha según sea necesario

### Reproducir Audio
1. Ve a la sección de "Relajación" o "Sonidos"
2. Selecciona una pista de audio
3. Controla la reproducción (play, pausa, volumen)

## 📁 Estructura del Proyecto

```
auto_ayudate/
├── lib/
│   ├── main.dart              # Punto de entrada de la aplicación
│   ├── core/
│   │   ├── constants.dart     # Constantes globales
│   │   └── theme.dart         # Temas de la aplicación
│   ├── models/
│   │   ├── journal_model.dart # Modelo de diario
│   │   ├── mood_model.dart    # Modelo de emociones
│   │   └── user_model.dart    # Modelo de usuario
│   ├── providers/
│   │   ├── auth_provider.dart     # Proveedor de autenticación
│   │   ├── journal_provider.dart  # Proveedor de diario
│   │   └── mood_provider.dart     # Proveedor de emociones
│   ├── screens/               # Pantallas de la aplicación
│   ├── services/              # Servicios (ej: Hive para BD)
│   ├── widgets/               # Widgets reutilizables
│   └── assets/                # Imágenes, animaciones e iconos
├── android/                   # Configuración Android
├── ios/                       # Configuración iOS
├── web/                       # Configuración Web
├── windows/                   # Configuración Windows
├── macos/                     # Configuración macOS
├── linux/                     # Configuración Linux
├── test/                      # Pruebas
├── pubspec.yaml              # Dependencias del proyecto
└── README.md                 # Este archivo
```

## 📦 Dependencias Principales

| Paquete | Versión | Propósito |
|---------|---------|----------|
| `provider` | ^6.1.2 | Gestión de estado global |
| `hive` | ^2.2.3 | Base de datos local |
| `fl_chart` | ^0.68.0 | Gráficas y visualizaciones |
| `shared_preferences` | ^2.2.3 | Almacenamiento de preferencias |
| `google_fonts` | ^6.2.1 | Fuentes personalizadas |
| `audioplayers` | ^6.6.0 | Reproducción de audio |
| `intl` | ^0.19.0 | Internacionalización (i18n) |
| `lottie` | ^3.1.2 | Animaciones |
| `flutter_colorpicker` | ^1.1.0 | Selector de colores |

## 🔧 Comandos Útiles

```bash
# Limpiar el proyecto
flutter clean

# Obtener dependencias nuevamente
flutter pub get

# Generar archivos (build_runner)
flutter pub run build_runner build

# Ver dispositivos disponibles
flutter devices

# Ejecutar con modo debug detallado
flutter run -v

# Compilar para release
flutter build apk      # Android APK
flutter build ios      # iOS
flutter build web      # Web
flutter build windows  # Windows
flutter build macos    # macOS
flutter build linux    # Linux

# Ejecutar pruebas
flutter test

# Analizador de código
flutter analyze
```

## 📋 Configuración del Proyecto

### pubspec.yaml
El archivo `pubspec.yaml` contiene todas las dependencias y configuraciones del proyecto. Se utiliza `flutter_launcher_icons` para generar iconos automáticamente.

### Inicialización
En `main.dart`, la aplicación:
1. Inicializa Hive para almacenamiento local
2. Configura el idioma a español
3. Configura los proveedores de estado (Provider)
4. Carga el tema de la aplicación

**Hecho con ❤️ para mejorar tu bienestar emocional**
