# Recetario
App Flutter para buscar recetas en TheMealDB y guardar favoritas.

## Autor
- Jaime Eduardo Valencia Bosquez 
- GitHub: [jaime-valencia20]
Programación para Dispositivos Móviles. Docente: Gregorio Cruz.
Colaboradores: [nombre 1], [nombre 2]

## Capturas
[inicio, detalle, favoritos, carga y error]

## Funcionalidades
Lista y búsqueda con validación, detalle, favoritos persistentes, carga, error y reintento.

## Tecnologías
Flutter, Dart, http, provider, shared_preferences.

## Ejecutar
    git clone [url]
    cd recetario
    flutter pub get
    flutter run

## Investigación: Provider
**Problema:** compartir los favoritos entre pantallas sin pasar datos ni encadenar setState.

**Instalación:** `flutter pub add provider` y `ChangeNotifierProvider` en `main.dart`.

**Código:**

    final saved = context.watch<FavoritesProvider>().isFavorite(meal.id);
    context.read<FavoritesProvider>().toggle(meal);

`watch` redibuja el widget cuando hay cambios; `read` solo ejecuta una acción.
`toggle` llama a `notifyListeners()` y guarda en shared_preferences.

**Dificultades:** [escribe las tuyas]

**Fuentes:**
- https://pub.dev/packages/provider
- https://docs.flutter.dev/data-and-backend/state-mgmt/simple
- https://pub.dev/packages/shared_preferences

## Colaboración
[PR recibidos y autores]

## Uso de IA
Claude (Anthropic) me ayudo con el borrador de este README. Y el analisis de bugs y errores que se me presentaron.  

## APK
[enlace a Releases]
