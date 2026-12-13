<p align="center">
  <img src="assets/images/logo.png" alt="Logo de Recetario" width="120">
</p>

<h1 align="center">Recetario</h1>

<p align="center">
  App móvil en Flutter para buscar recetas en TheMealDB, explorarlas por categorías y guardar las favoritas en el dispositivo.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white" alt="Flutter">
  <img src="https://img.shields.io/badge/Dart-0175C2?logo=dart&logoColor=white" alt="Dart">
  <img src="https://img.shields.io/badge/Estado-Provider-E8590C" alt="Provider">
  <img src="https://img.shields.io/badge/API-TheMealDB-green" alt="TheMealDB">
</p>

---

## 1. Descripción
**Recetario** permite buscar recetas por nombre, navegar por categorías, abrir una receta al azar y guardar favoritas que se conservan al cerrar la app. Los ingredientes y la preparación se traducen al español dentro de la app.

## 2. Datos del autor
| Campo | Detalle |
|---|---|
| Nombre | Jaime Eduardo Valencia Bosquez |
| GitHub | [@jaime-valencia20](https://github.com/jaime-valencia20) |
| Asignatura | Programación para Dispositivos Móviles (Programación IV) |
| Docente | Gregorio Cruz |
| Institución | Universidad Ecotec |
| Colaboradores | [Compañero 1 (@usuario)](https://github.com/usuario1), [Compañero 2 (@usuario)](https://github.com/usuario2) |

## 3. Capturas
| Splash | Inicio y búsqueda | Validación del formulario |
|:--:|:--:|:--:|
| <img src="capturas/01_splash.png" width="200"> | <img src="capturas/02_inicio.png" width="200"> | <img src="capturas/03_validacion.png" width="200"> |

| Detalle (traducido) | Categorías | Recetas por categoría |
|:--:|:--:|:--:|
| <img src="capturas/04_detalle.png" width="200"> | <img src="capturas/05_categorias.png" width="200"> | <img src="capturas/06_recetas_categoria.png" width="200"> |

| Favoritos | Modo oscuro | Estado de carga |
|:--:|:--:|:--:|
| <img src="capturas/07_favoritos.png" width="200"> | <img src="capturas/08_modo_oscuro.png" width="200"> | <img src="capturas/09_carga.png" width="200"> |

| Estado de error con reintento |
|:--:|
| <img src="capturas/10_error.png" width="200"> |

## 4. Funcionalidades
- Búsqueda de recetas con formulario validado (campo obligatorio, mínimo 3 letras, solo letras).
- Lista dinámica de tarjetas y pantalla de detalle con ingredientes y preparación traducidos al español.
- Exploración por categorías (cuadrícula) y recetas de cada categoría.
- Receta sorpresa al azar.
- Favoritos compartidos entre pantallas y guardados en el dispositivo.
- Estados de carga, error y botón de reintento.
- Modo claro y oscuro que se recuerda al reabrir la app.
- Animación Hero entre la lista y el detalle, y pantalla de inicio animada con el logo.

## 5. Tecnologías y paquetes
| Paquete | Uso |
|---|---|
| `http` | Consumo de la API REST |
| `provider` | Gestión de estado (favoritos y tema) |
| `shared_preferences` | Persistencia local |
| `translator` | Traducción al español de ingredientes y preparación |

API utilizada: [TheMealDB](https://www.themealdb.com/api.php).

## 6. Instrucciones para clonar y ejecutar
```bash
git clone https://github.com/jaime-valencia20/Integradora_Recetario.git
cd Integradora_Recetario
flutter pub get
flutter run
```
Requisitos: Flutter SDK instalado, un emulador o un celular Android con depuración USB y conexión a internet. Para correr las pruebas: `flutter test`.

## 7. Investigación: gestión de estado con Provider
**Problema que resuelve.** Los favoritos se usan en varias pantallas (búsqueda, detalle, categorías y favoritos). Con `setState` habría que pasar datos y funciones de una pantalla a otra. Provider guarda ese estado en un solo lugar y avisa a los widgets cuando cambia.

**Instalación y configuración.**
```bash
flutter pub add provider
```
En `main.dart` se envuelve la app con `MultiProvider`, que crea `FavoritesProvider` y `ThemeProvider`.

**Código clave explicado.**
```dart
// El widget se redibuja cuando cambian los favoritos
final saved = context.watch<FavoritesProvider>().isFavorite(meal.id);

// Ejecuta una acción sin redibujar
context.read<FavoritesProvider>().toggle(meal);
```
`watch` escucha los cambios y reconstruye el widget; `read` solo llama al método. Dentro de `toggle`, la clase llama a `notifyListeners()` para avisar a todos los que escuchan y guarda la lista en `shared_preferences`.

**Dificultades encontradas.** [Escribe aquí tus dificultades reales.]

**Fuentes consultadas.**
1. Documentación del paquete: https://pub.dev/packages/provider
2. Flutter, gestión de estado simple: https://docs.flutter.dev/data-and-backend/state-mgmt/simple
3. Paquete shared_preferences: https://pub.dev/packages/shared_preferences

## 8. Colaboración
| Mejora | Autor | Repositorio / PR | Estado |
|---|---|---|---|
| Funcional: [descripción] | [@usuario] | [enlace al PR] | Fusionado |
| Calidad: [descripción] | [@usuario] | [enlace al PR] | Fusionado |

Mejoras que aporté a otros repositorios: [enlace al PR 1] y [enlace al PR 2].

## 9. Uso de IA
Usé Claude (Anthropic) y GitHub Copilot como apoyo en la correción de bugs y borradores de este README; Copilot ayudó a explicar  avisos de análisis. y Claude me ayudo a dar ideas de como mejorar mi codigo.

## 10. Enlaces
- APK: [Releases del repositorio](https://github.com/jaime-valencia20/Integradora_Recetario/releases)
- Video demo (opcional): [enlace]

## Estructura del proyecto
```
lib/
├── main.dart
├── models/      meal.dart, category.dart
├── services/    meal_service.dart, favorites_provider.dart, theme_provider.dart, translation_service.dart
├── screens/     splash, main_shell, home, detail, categories, category_meals, favorites
├── widgets/     meal_card.dart, search_form.dart, favorite_button.dart, error_view.dart
└── theme/       app_theme.dart
test/            pruebas del modelo, favoritos y buscador
```

## Pruebas
`flutter test` ejecuta pruebas unitarias del modelo, de los favoritos y de las categorías, y una prueba de widget de la validación del buscador.