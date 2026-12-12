
# 🍳 Cocina Fácil SP

Aplicación de recetas desarrollada en Flutter y Dart que permite descubrir diferentes platos, consultar ingredientes, conocer su preparación y guardar recetas favoritas.

## 1. Información académica

| Información | Detalle |
|---|---|
| Universidad | ECOTEC |
| Carrera | Ingeniería en Sistemas Inteligentes |
| Asignatura | Programación IV - COM371 |
| Docente | Gregorio Cruz |
| Estudiante | STALIN PAUL CHILUISA |
| Usuario GitHub | stalinchiluisa |
| Actividad | Actividad Integradora 1 |
| Año | 2026 |

## 2. Objetivo del proyecto

Desarrollar una aplicación de recetas que permita aplicar los conocimientos adquiridos durante la asignatura, integrando el consumo de una API REST, navegación entre pantallas, manejo de datos, almacenamiento local y diseño adaptable a diferentes dispositivos.

## 3. Capturas de la aplicación

### Pantalla principal

![Pantalla principal](capturas/inicio.png)

### Detalle de receta

![Detalle de receta](capturas/detalle.png)

### Mis recetas favoritas

![Favoritos](capturas/favoritos.png)

### Modo oscuro

![Modo oscuro](capturas/modo_oscuro.png)

### Buscador de recetas

![Busqueda](capturas/busqueda.png)

### Validación del campo vacío

![Campo vacio](capturas/validacion.png)

### Validación de caracteres mínimos

![Caracteres minimos](capturas/validacion_2.png)

### Diseño adaptable a dispositivos móviles

![Vista movil](capturas/movil.png)

## 4. Funcionalidades implementadas

- Consulta de recetas reales desde Internet.
- Búsqueda de recetas por nombre.
- Accesos rápidos para pollo, pasta, pizza, carne, postres y ensaladas.
- Visualización de fotografías.
- Consulta de ingredientes y cantidades.
- Instrucciones de preparación.
- Navegación entre tres pantallas.
- Sistema de recetas favoritas.
- Almacenamiento local de preferencias.
- Modo claro y oscuro.
- Formulario con dos reglas de validación.
- Indicadores de carga.
- Manejo de errores y botón de reintento.
- Diseño adaptable a diferentes tamaños de pantalla.

## 5. Tecnologías utilizadas

| Tecnología | Función |
|---|---|
| Flutter | Desarrollo de la aplicación |
| Dart | Lenguaje de programación |
| Material UI | Componentes visuales |
| HTTP | Consumo de servicios REST |
| Shared Preferences | Almacenamiento local |
| TheMealDB | API de recetas |
| Flutter Test | Pruebas automatizadas |
| Visual Studio Code | Entorno de desarrollo |
| Git | Control de versiones |
| GitHub | Repositorio del proyecto |

## 6. Organización del código

    lib/
    ├── models/
    │   └── receta.dart
    ├── screens/
    │   ├── home_screen.dart
    │   ├── detalle_screen.dart
    │   └── favoritos_screen.dart
    ├── services/
    │   ├── receta_service.dart
    │   └── favoritos_service.dart
    ├── widgets/
    │   ├── receta_card.dart
    │   └── encabezado_widget.dart
    └── main.dart

    test/
    └── widget_test.dart

    capturas/
    └── Evidencias de funcionamiento

El proyecto se encuentra organizado en modelos, servicios, pantallas y widgets reutilizables, facilitando su mantenimiento y futuras mejoras.

## 7. Instalación y ejecución

### Requisitos

- Flutter SDK.
- Git.
- Google Chrome.
- Conexión a Internet.
- Visual Studio Code (recomendado).

### Clonar el repositorio

    git clone https://github.com/stalinchiluisa/cocina_facil_sp.git

### Ingresar al proyecto

    cd cocina_facil_sp

### Instalar dependencias

    flutter pub get

### Ejecutar la aplicación

    flutter run -d web-server --web-port 8080

Abrir en Google Chrome:

http://localhost:8080

## 8. Consumo de API REST

La aplicación utiliza TheMealDB, una API que proporciona información gastronómica de diferentes países.

Los datos obtenidos incluyen:

- Nombre de la receta.
- Categoría.
- País de origen.
- Fotografías.
- Ingredientes.
- Cantidades.
- Instrucciones de preparación.

### Búsqueda por nombre

    https://www.themealdb.com/api/json/v1/1/search.php?s=chicken

### Consulta por identificador

    https://www.themealdb.com/api/json/v1/1/lookup.php?i=52771

Documentación oficial:

https://www.themealdb.com/api.php

## 9. Investigación aplicada

### Tema: Modo claro y oscuro persistente

Esta funcionalidad permite que el usuario personalice la apariencia de la aplicación y conserve su preferencia mediante almacenamiento local.

### Configuración

Se utilizó el paquete shared_preferences para guardar la configuración seleccionada.

    flutter pub add shared_preferences

### Fragmento de código

    await preferencias.setBool('modo_oscuro', valor);

    themeMode: modoOscuro
        ? ThemeMode.dark
        : ThemeMode.light,

### Explicación técnica

ThemeData permite definir la apariencia de la aplicación, mientras que ThemeMode determina cuál de los temas se encuentra activo.

SharedPreferencesAsync permite almacenar y recuperar la preferencia del usuario.

### Análisis personal

[Completar con una explicación personal de lo aprendido durante la implementación y las pruebas de persistencia.]

### Dificultades encontradas

Durante el desarrollo se presentaron diferentes inconvenientes técnicos:

- Configuración inicial de Flutter.
- Error 403 de autenticación en GitHub.
- Migración de componentes a Material UI.
- Activación del modo de desarrollador en Windows.
- Ocupación del puerto 8080.
- Refactorización de pantallas para cumplir el límite de 250 líneas.

Estos inconvenientes fueron atendidos progresivamente mediante la revisión de mensajes de error, configuración del entorno y corrección del código.

### Fuentes de investigación

1. Flutter - Themes:
https://docs.flutter.dev/cookbook/design/themes

2. Flutter - ThemeMode:
https://api.flutter.dev/flutter/material/ThemeMode.html

3. Shared Preferences:
https://pub.dev/packages/shared_preferences

## 10. Pruebas automatizadas

Se implementaron cuatro pruebas:

- Creación de objetos Receta.
- Conversión de datos JSON.
- Manejo de valores nulos.
- Visualización de tarjetas.

Comandos utilizados:

    flutter analyze

    flutter test

### Resultados obtenidos

- Análisis de código sin observaciones.
- Cuatro pruebas automatizadas exitosas.

![Pruebas automatizadas](capturas/pruebas.png)

## 11. Control de versiones y colaboración

Se utilizó Git y GitHub para registrar los avances del desarrollo mediante commits descriptivos.

El proyecto supera el mínimo de 15 commits solicitado en la actividad integradora.

Repositorio público:

https://github.com/stalinchiluisa/cocina_facil_sp

### Colaboradores y Pull Requests

El desarrollo de la aplicación se ha realizado de manera individual.

La sección de colaboración se encuentra pendiente de completar o de recibir autorización del docente para una modalidad alternativa.

## 12. Uso de inteligencia artificial

Durante el desarrollo se utilizó ChatGPT como herramienta de apoyo para:

- Comprender conceptos de Flutter y Dart.
- Configurar el entorno de desarrollo.
- Generar fragmentos de código.
- Identificar y solucionar errores.
- Mejorar el diseño de las pantallas.
- Organizar y refactorizar el código.
- Elaborar pruebas automatizadas.
- Estructurar la documentación.

Los fragmentos fueron incorporados y probados progresivamente en Visual Studio Code.

La declaración detallada de uso de inteligencia artificial se incluirá en el informe académico.


## 13. Video demostrativo

El siguiente video presenta el funcionamiento real de Cocina Fácil SP, incluyendo la navegación, búsqueda de recetas, validaciones, favoritos, modo oscuro persistente y manejo de errores.

**Duración:** 2 minutos y 58 segundos.

[▶ Ver video demostrativo de Cocina Fácil SP](https://drive.google.com/file/d/1l8jIN8JzvHsKzaWwVFeQTTuW_a8wIKxv/view?usp=sharing)


## 14. Limitaciones

La consulta de recetas requiere conexión a Internet.

Los identificadores de las recetas favoritas y las preferencias del tema se almacenan localmente.

Las pruebas visuales se realizaron en Chrome, incluyendo la simulación de dispositivos móviles.

---

### Cocina Fácil SP

Proyecto académico desarrollado para la Universidad ECOTEC.

2026.
