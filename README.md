# CRUD SQLite - Flutter

App de escritorio (Windows/Linux) con Flutter y SQLite para gestionar productos. Operaciones CRUD completas: crear, listar, editar y eliminar.

## Capturas

| Listado | Crear | Editar | Eliminar |
|---------|-------|--------|----------|
| ![Listado](capturas/read.PNG) | ![Crear](capturas/crear.PNG) | ![Editar](capturas/editar.PNG) | ![Eliminar](capturas/eliminar.PNG) |

## Requisitos

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (versión 3.44.6+)
- Windows 10+ (o Linux con soporte de escritorio)
- **Modo de desarrollador** activado en Windows (para soporte de symlinks)

## Instalación

```bash
# Clonar el repositorio
git clone <url-del-repo>
cd crud_sqlite

# Obtener dependencias
flutter pub get

# Ejecutar en modo escritorio
flutter run -d windows
```

## Funcionamiento

La app usa una base de datos **SQLite** local con una sola tabla `productos`:

| Campo | Tipo | Descripción |
|-------|------|-------------|
| `id` | INTEGER (PK) | Auto-incrementable |
| `nombre` | TEXT (NOT NULL) | Nombre del producto |
| `descripcion` | TEXT | Descripción opcional |
| `precio` | REAL | Precio del producto |

### Estructura del proyecto

```
lib/
├── main.dart                   # Punto de entrada, init SQLite FFI
├── models/
│   └── producto.dart           # Modelo Producto
├── database/
│   └── database_helper.dart    # Singleton CRUD (insertar, obtenerTodos, actualizar, eliminar)
└── screens/
    ├── producto_list_page.dart  # Listado con cards, pull-to-refresh, snackbars
    └── producto_form_page.dart  # Formulario crear/editar con validacion
```

### Operaciones

- **Listar** — Cards con avatar, nombre, descripcion y precio. Pull-to-refresh para recargar.
- **Crear** — FAB "Nuevo" abre formulario con nombre (obligatorio), descripcion y precio.
- **Editar** — Tap en cualquier card o icono de lapiz para modificar.
- **Eliminar** — Icono de papelera con confirmacion dialog. SnackBar de confirmacion.

### Dependencias principales

| Paquete | Version | Uso |
|---------|---------|-----|
| `sqflite` | ^2.3.0 | Base de datos SQLite |
| `sqflite_common_ffi` | ^2.3.0 | Soporte SQLite en escritorio |
| `path` | ^1.9.0 | Rutas de archivos |
| `path_provider` | ^2.1.0 | Directorio de la base de datos |
