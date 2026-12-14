# Recetario Ecotec

Aplicación móvil desarrollada en Flutter que consume la API REST pública de **TheMealDB** para explorar, buscar y guardar recetas internacionales de forma persistente, integrando soporte de tema claro y oscuro configurable por el usuario.

---

## Datos del autor

* **Estudiante:** James Andrew Aguirre Diaz
* **Usuario de GitHub:** [@jaguirre-svg](https://github.com/jaguirre-svg)
* **Institución:** Universidad Ecotec (`ecoteconline.edu.ec`)
* **Asignatura:** Programación para Dispositivos Móviles (Programación IV)
* **Docente:** Gregorio Cruz
* **Modalidad:** Entrega individual

---

## Capturas de pantalla

| Inicio (Modo Claro) | Inicio (Modo Oscuro Persistente) |
| :---: | :---: |
| ![Inicio Claro](screenshots/inicio_claro.png) | ![Inicio Oscuro](screenshots/inicio_oscuro.png) |

| Validación de Búsqueda | Detalle y Guardado en Favoritos |
| :---: | :---: |
| ![Validación](screenshots/validacion.png) | ![Detalle y Favoritos](screenshots/detalle_favoritos.png) |

| Pantalla de Favoritos | Manejo de Error de Red |
| :---: | :---: |
| ![Favoritos](screenshots/favoritos.png) | ![Error de Conexión](screenshots/error1.png) |

---

## Funcionalidades implementadas

* **Navegación multipantalla (R1):** Flujo entre pantalla principal (`InicioScreen`), detalle de receta (`DetalleScreen`) y recetas guardadas (`FavoritosScreen`) mediante `Navigator` con paso de objetos `Receta`.
* **Consumo asíncrono de API REST (R2):** Peticiones HTTP `GET` con `async/await` y control de tiempo de espera (`timeout`) hacia `https://www.themealdb.com/api/json/v1/1/search.php`.
* **Modelado con Null Safety (R3):** Clase `Receta` con fábrica `Receta.fromJson` que extrae dinámicamente hasta 20 pares de ingredientes y medidas, además de `toJson` y `fromLocalJson` para almacenamiento local.
* **Listas dinámicas y widgets reutilizables (R4):** Renderizado eficiente con `ListView.builder` utilizando el componente personalizado `RecetaCard`.
* **Estados de carga, error y vacío (R5):** Retroalimentación visual mediante `VistaCargando`, `VistaError` (con botón de reintento) y `VistaVacia`.
* **Persistencia local de favoritos (R6):** Almacenamiento y recuperación de recetas favoritas en el dispositivo mediante `shared_preferences`.
* **Formulario con validación (R7):** Barra de búsqueda (`BuscadorRecetasForm`) con `Form` y `TextFormField` que valida longitud mínima de 3 caracteres y restricción de caracteres alfabéticos.
* **Arquitectura modular (R8):** Separación estricta en `lib/models/`, `lib/services/`, `lib/screens/` y `lib/widgets/`, manteniendo cada pantalla por debajo de 250 líneas y `flutter analyze` sin advertencias.

---

## Tecnologías y paquetes utilizados

* **Framework y lenguaje:** Flutter 3.50.3 / Dart (Null Safety)
* **Paquete `http`:** Consumo de endpoints REST de TheMealDB.
* **Paquete `shared_preferences`:** Persistencia clave-valor local para favoritos y preferencia de tema.
* **Control de versiones:** Git y GitHub con flujo de *Conventional Commits* y protección de rama `main`.

---

## Instrucciones para clonar y ejecutar

1. Clonar el repositorio:
   ```bash
   git clone [https://github.com/jaguirre-svg/recetario-flutter-ecotec.git](https://github.com/jaguirre-svg/recetario-flutter-ecotec.git)
   cd recetario-flutter-ecotec
   ```
2. Instalar las dependencias del proyecto:
   ```bash
   flutter pub get
   ```
3. Ejecutar la aplicación en un dispositivo conectado o navegador Chrome:
   ```bash
   flutter run -d chrome
   ```

---

## Investigación aplicada: Tema claro y oscuro persistente

### Problema que resuelve
Por defecto, una aplicación Flutter reinicia su configuración visual cada vez que se cierra, obligando al usuario a volver a activar el modo oscuro manualmente en cada sesión. Implementar un tema claro/oscuro persistente mejora la accesibilidad visual en entornos de baja iluminación y conserva la preferencia del usuario entre ejecuciones.

### Instalación y configuración
1. Se agregó el paquete oficial `shared_preferences` ejecutando:
   ```bash
   flutter pub add shared_preferences
   ```
2. En `MaterialApp` (`lib/main.dart`), se configuraron las propiedades `theme`, `darkTheme` (con paleta personalizada en azul marino `#0D2149` y dorado `#D4AF37`) y `themeMode`, vinculadas a un estado booleano `_esTemaOscuro`.

### Fragmento de código explicado
En `lib/services/preferencias_service.dart` se encapsuló la lectura y escritura asíncrona del estado del tema:

```dart
Future<bool> obtenerTemaOscuro() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getBool(_keyTemaOscuro) ?? false;
}

Future<void> guardarTemaOscuro(bool esOscuro) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setBool(_keyTemaOscuro, esOscuro);
}
```
* **Explicación:** `SharedPreferences.getInstance()` obtiene la instancia del almacenamiento local del dispositivo. `getBool` recupera el valor guardado bajo la clave `'tema_oscuro_activo'` (devolviendo `false` si es la primera apertura) y `setBool` persiste el cambio inmediatamente cada vez que el usuario acciona el `Switch` en la barra superior.

### Dificultades encontradas y solución
Al migrar la paleta por defecto hacia colores institucionales personalizados (`ColorScheme.light` y `ColorScheme.dark`), la recarga en caliente (*Hot Reload*) arrojó una excepción de interpolación entre estilos de texto previos y nuevos. Se resolvió aplicando un reinicio completo de estado (*Hot Restart*) y declarando constantes de color explícitas en `ThemeData`.

### Fuentes consultadas
1. Flutter Documentation. (2026). *Use themes to share colors and font styles*. https://docs.flutter.dev/cookbook/design/themes
2. Flutter Documentation. (2026). *Store key-value data on disk with shared_preferences*. https://docs.flutter.dev/cookbook/persistence/key-value
3. Dart & Flutter Package Repository (`pub.dev`). (2026). *shared_preferences package documentation*. https://pub.dev/packages/shared_preferences

---

## Colaboración en GitHub

* **Modalidad:** Entrega individual. Se implementó flujo de trabajo con *Conventional Commits* (`feat:`, `style:`, `chore:`, `docs:`, `test:`) y configuración de regla de protección de rama en `main`.

---

## Uso de Inteligencia Artificial

En cumplimiento con las normas de integridad académica de la asignatura, se declara el uso de **Google Gemini** como herramienta de apoyo durante el desarrollo para:
* Consulta de sintaxis de widgets en Flutter y manejo de `SharedPreferences`.
* Revisión de estructura del archivo `analysis_options.yaml` para resolver advertencias de `flutter analyze`.
* Apoyo en la redacción técnica y estructuración de la documentación en Markdown.

Todo el código fue integrado, probado, adaptado en paleta institucional (azul marino y dorado) y verificado localmente por el autor.

---

## Video demostrativo

* **Enlace al video demo (2-3 min):** https://drive.google.com/file/d/1x5rAXReiEZxxtsBe8IbrdgCzORkFflxa/view?usp=sharing