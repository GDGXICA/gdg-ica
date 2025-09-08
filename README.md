# GDG ICA


## 🚀 Sobre el Proyecto

Este proyecto es una iniciativa del equipo de desarrollo para crear el aplicactivo móvil oficial del Google Developer Group (GDG) ICA. La web está construida utilizando tecnologías modernas.

### 📝 Licencia del Proyecto

Este proyecto está bajo la Licencia MIT, lo que permite su uso, modificación y distribución con fines personales o comerciales.
Las contribuciones son bienvenidas. Si querés proponer mejoras, hacelo a través de un Pull Request (PR).

Consulta los términos completos en el archivo [LICENSE.md](LICENSE.md).

### 🛠️ Tecnologías

- [Flutter](https://flutter.dev/)
- [Android Studio](https://developer.android.com/studio)


## ⚠️ Requerimientos

- Git
- Flutter 3.32.8
- Android Studio 2024.1.1.12


## 🔧 Instalación

Modifica el archivo `.env.template` a `.env` y agrega las variables correspondientes

Instala las dependencias

```sh
flutter pub get
```

Inicia el proyecto en modo desarrollo

```sh
tecla F5
```

## 🚀 Estructura del proyecto

Dentro del proyecto, tu verás las siguientes carpetas y archivos:

```plaintext
/
├── assets/
├── lib/
|   └──core
|   └──shared/
│   └── features/
│   |   └── auth
|   └──main.dart
└── pubspec.yaml
```

## 🧞 Comandos

Todos los comandos se ejecutan desde la raíz del proyecto, desde una terminal:

| Comando                               | Acción                                                      |
| :---------------                      | :----------------------------------------------             |
| `flutter pub get`                     | Descarga las dependencias del `pubspec.yaml`                |
| `tecla F5`                            | Corre la app en un emulador o dispositivo conectado         |
| `flutter build apk --release`         | Construir tu sitio para producción `./build/`                |
| `flutter build appbundle`             | Generar un .`aab` para subir a la google play               |
| `flutter doctor`                      | Diagnostica el entorno (SDKs, emuladores, errores comunes)  |