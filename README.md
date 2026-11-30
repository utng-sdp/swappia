# Swappia 
> *"Lo que tú tienes, alguien más lo necesita."*

Aplicación móvil de trueque e intercambio de servicios y bienes entre vecinos de una misma colonia o comunidad en **Dolores Hidalgo, C.I.N., Guanajuato**.

---

## Datos Institucionales y Equipo

* **Institución:** Universidad Tecnológica del Norte de Guanajuato ([UTNG](https://www.utng.edu.mx/))
* **Área:** Tecnologías de la Información — Ingeniería en Desarrollo y Gestión de Software
* **Materia:** Desarrollo Móvil Integral (Unidad de aprendizaje: *Definición del proceso de desarrollo móvil*)
* **Profesor:** Barrientos Avalos José de Jesús Eduardo
* **Grupo:** GIDS6101-E

### Integrantes del Equipo
| Nombre | Matrícula |
| :--- | :--- |
| **Aguayo Santana Carlos Samael** | `1223100396` |
| **Loredo Melendez José de Jesús** | `1223100429` |
| **Pardo Zamarripa Juan Diego** | `1223100425` |

---

## Planteamiento del Problema y Propuesta de Valor

### El Problema
En colonias y comunidades semi-rurales cercanas a Dolores Hidalgo existen tres fricciones principales:
1. **Falta de visibilidad de oficios locales:** Personas con oficios (electricistas, costureras, quienes hacen mandados, artesanos de talavera/cerámica) dependen exclusivamente del boca en boca y carecen de un canal digital accesible para darse a conocer en su entorno inmediato.
2. **Desperdicio de bienes útiles:** Existen productos y bienes en buen estado sin usar porque venderlos tradicionalmente implica negociar con desconocidos o plataformas impersonales.
3. **Comercio informal basado en confianza:** El comercio informal y tianguis operan sobre la confianza vecinal, pero sin una herramienta digital comunitaria que respalde acuerdos ni reputación.

### La Solución: Swappia
Swappia digitaliza y potencia la confianza vecinal a través de un canal hiperlocal que permite:
* Crear un **perfil vecinal único** para publicar *"Lo que ofrezco"* y *"Lo que busco"*.
* **Emparejamiento geolocalizado** dentro del radio de la colonia o comunidad mediante consultas espaciales en PostgreSQL.
* **Modalidad de pago flexible:** Trueque puro, dinero en efectivo o combinación mixta.
* **Reputación vecinal:** Sistema de calificaciones entre vecinos reales para fomentar la seguridad y confianza comunitaria.

---

## Alcance del Proyecto & Funcionalidades

### MVP (Producto Mínimo Viable — Indispensable)
- [x] **Inicialización y configuración base de arquitectura por capas.**
- [x] **Registro e inicio de sesión** (Supabase Auth - perfil vecino + ubicación en cascada por API de Códigos Postales).
- [x] **Publicar oferta o necesidad** (Servicios u oficios y bienes materiales con fotos, descripción y selector CP -> Municipio -> Colonia).
- [x] **Búsqueda y filtros hiperlocales** por código postal/colonia/comunidad y categorías.
- [x] **Proponer intercambio:** Selección de tipo de acuerdo (dinero, trueque o mixto) mediante `ProposeExchangeDialog` y `ExchangeFactory`.
- [x] **Confirmación del intercambio:** Pantalla `ExchangeConfirmationView` con actualización en vivo (Supabase Realtime).
- [x] **Calificar tras el intercambio:** Reputación vecinal (`RateUserView`, tabla `ratings` y trigger automático en PostgreSQL).

### Roadmap Futuro
- [ ] Sistema de puntos *"Manzanas"* para trueques indirectos y acumulativos.
- [ ] Chat en tiempo real integrado con Supabase Realtime.
- [ ] Notificaciones push de oportunidades cercanas.
- [ ] Verificación de identidad avanzada de vecinos.
- [ ] Integración con comercios y artesanos locales registrados.

---

## 📋 Resumen Completo de Issues (Tablero Scrum — 100% Completado)

> *Nota: Las issues de seguimiento [#1](https://github.com/utng-sdp/swappia/issues/1) (`Swappia - Sprint 1`) y [#2](https://github.com/utng-sdp/swappia/issues/2) (`registro/login`) fueron agrupadores iniciales del tablero.*

| Issue | Título | Responsable Asignado | Estado |
| :--- | :--- | :--- | :---: |
| [#3](https://github.com/utng-sdp/swappia/issues/3) | Configuración Inicial del Repositorio Git y Proyecto Flutter | **Pardo Zamarripa Juan Diego** (`1223100425`) | ✅ Completada |
| [#4](https://github.com/utng-sdp/swappia/issues/4) | Redacción del README.md y definición de propuesta de valor | **Aguayo Santana Carlos Samael** (`1223100396`) | ✅ Completada |
| [#5](https://github.com/utng-sdp/swappia/issues/5) | Definición metodológica Scrum y configuración del backlog | **Loredo Melendez José de Jesús** (`1223100429`) | ✅ Completada |
| [#6](https://github.com/utng-sdp/swappia/issues/6) | `feat(core):` Cliente Singleton de Supabase y configuración de `.env` | **Pardo Zamarripa Juan Diego** (`1223100425`) | ✅ Completada |
| [#7](https://github.com/utng-sdp/swappia/issues/7) | `feat(ui):` Sistema de diseño, tema global y UI Kit responsivo | **Aguayo Santana Carlos Samael** (`1223100396`) | ✅ Completada |
| [#8](https://github.com/utng-sdp/swappia/issues/8) | `feat(domain):` Entidad e interfaz del repositorio de usuario (`UserEntity`) | **Loredo Melendez José de Jesús** (`1223100429`) | ✅ Completada |
| [#9](https://github.com/utng-sdp/swappia/issues/9) | `feat(auth):` Implementación del Data Source remoto con Supabase Auth | **Pardo Zamarripa Juan Diego** (`1223100425`) | ✅ Completada |
| [#10](https://github.com/utng-sdp/swappia/issues/10) | `feat(ui):` Pantallas de Inicio de Sesión y Registro de Vecino | **Aguayo Santana Carlos Samael** (`1223100396`) | ✅ Completada |
| [#11](https://github.com/utng-sdp/swappia/issues/11) | `feat(auth):` ViewModel de Autenticación y control de flujo de sesión | **Loredo Melendez José de Jesús** (`1223100429`) | ✅ Completada |
| [#12](https://github.com/utng-sdp/swappia/issues/12) | `feat(backend):` Tabla PostgreSQL de ofertas y bucket de Supabase Storage | **Pardo Zamarripa Juan Diego** (`1223100425`) | ✅ Completada |
| [#13](https://github.com/utng-sdp/swappia/issues/13) | `feat(ui):` Formulario interactivo "Publicar Oferta o Necesidad" | **Aguayo Santana Carlos Samael** (`1223100396`) | ✅ Completada |
| [#14](https://github.com/utng-sdp/swappia/issues/14) | `feat(domain):` Caso de uso `PublishOfferUseCase` y ViewModel de publicación | **Loredo Melendez José de Jesús** (`1223100429`) | ✅ Completada |
| [#15](https://github.com/utng-sdp/swappia/issues/15) | `feat(backend):` Filtros espaciales por colonia y categoría en `OffersRepository` | **Pardo Zamarripa Juan Diego** (`1223100425`) | ✅ Completada |
| [#16](https://github.com/utng-sdp/swappia/issues/16) | `feat(ui):` Diseñar Feed Principal y tarjeta de publicación (`OfferCard`) | **Aguayo Santana Carlos Samael** (`1223100396`) | ✅ Completada |
| [#17](https://github.com/utng-sdp/swappia/issues/17) | `feat(ui):` Barra de búsqueda interactiva y vista de detalle (`OfferDetailView`) | **Loredo Melendez José de Jesús** (`1223100429`) | ✅ Completada |
| [#18](https://github.com/utng-sdp/swappia/issues/18) | `feat(backend):` Tabla `exchanges` y patrón Factory para tipos de pago | **Pardo Zamarripa Juan Diego** (`1223100425`) | ✅ Completada |
| [#19](https://github.com/utng-sdp/swappia/issues/19) | `feat(ui):` Pantalla/Modal "Proponer Intercambio" (`ProposeExchangeDialog`) | **Aguayo Santana Carlos Samael** (`1223100396`) | ✅ Completada |
| [#20](https://github.com/utng-sdp/swappia/issues/20) | `feat(domain):` Caso de uso `ProposeExchangeUseCase` y ViewModel de propuestas | **Loredo Melendez José de Jesús** (`1223100429`) | ✅ Completada |
| [#21](https://github.com/utng-sdp/swappia/issues/21) | `feat(backend):` Tabla de calificaciones y trigger de reputación vecinal | **Pardo Zamarripa Juan Diego** (`1223100425`) | ✅ Completada |
| [#22](https://github.com/utng-sdp/swappia/issues/22) | `feat(ui):` Pantallas "Confirmación de Acuerdo" y "Calificar Vecino" | **Aguayo Santana Carlos Samael** (`1223100396`) | ✅ Completada |
| [#23](https://github.com/utng-sdp/swappia/issues/23) | `feat(realtime):` Integración de Supabase Realtime y `RateUserUseCase` | **Loredo Melendez José de Jesús** (`1223100429`) | ✅ Completada |
| [#24](https://github.com/utng-sdp/swappia/issues/24) | `test(unit):` Cobertura de pruebas unitarias para repositorios y casos de uso | **Pardo Zamarripa Juan Diego** (`1223100425`) | ✅ Completada |
| [#25](https://github.com/utng-sdp/swappia/issues/25) | `test(piloto):` Pruebas de campo en colonias piloto y corrección de UI/UX | **Aguayo Santana Carlos Samael** (`1223100396`) | ✅ Completada |
| [#26](https://github.com/utng-sdp/swappia/issues/26) | `chore(release):` Generación de APK de producción y demostración del PMV | **Loredo Melendez José de Jesús** (`1223100429`) | ✅ Completada |

---

## 🏃 SPRINT 1

### Entrega 1.0: Configuración Inicial del Repositorio Git y Proyecto Flutter (Issue [#3](https://github.com/utng-sdp/swappia/issues/3))
* **Responsable:** **Pardo Zamarripa Juan Diego** (`1223100425`)
* **Descripción de la tarea:** Creación del proyecto Flutter `swappia_app`, inicialización de Git con ramas `main` / `develop`, estructura de arquitectura MVVM por capas (`core/`, `data/`, `domain/`, `presentation/`) y configuración de dependencias base en `pubspec.yaml`.
* **Tareas Realizadas:**
  - [x] Inicialización del proyecto Flutter compatible con Dart SDK `^3.0.0`.
  - [x] Configuración de ramas principales `main` y `develop` en GitHub.
  - [x] Creación de estructura de carpetas por capas MVVM.

### Entrega 1.1: Documentación Formal y Arquitectura del Proyecto (Issue [#4](https://github.com/utng-sdp/swappia/issues/4))
* **Responsable:** **Aguayo Santana Carlos Samael** (`1223100396`)
* **Descripción de la tarea:** Documentación formal del planteamiento del problema en colonias de Dolores Hidalgo, propuesta de valor, stack tecnológico, estrategias de Git/Commits y diagramas de arquitectura en Mermaid.
* **Tareas Realizadas:**
  - [x] Redacción de datos institucionales y de integrantes.
  - [x] Planteamiento del problema y definición de funcionalidades del MVP.
  - [x] Inclusión de diagrama de flujo y arquitectura MVVM con sintaxis Mermaid.
* **Criterios de Aceptación Verificados:**
  - [x] `README.md` estructurado y renderizando visualmente de forma correcta en GitHub.

### Entrega 1.2: Definición Metodológica Scrum y Configuración del Backlog (Issue [#5](https://github.com/utng-sdp/swappia/issues/5))
* **Responsable:** **Loredo Melendez José de Jesús** (`1223100429`)
* **Descripción de la tarea:** Configuración del proyecto en GitHub Projects con tablero Kanban (`Backlog`, `In Progress`, `In Review`, `Done`) y reparto de las 24 issues técnicas a lo largo de los sprints del cuatrimestre.
* **Tareas Realizadas:**
  - [x] Tablero en GitHub Projects V2 ligado al repositorio `utng-sdp/swappia`.
  - [x] Configuración de columnas del workflow ágil.
  - [x] Definición de entregables semanales y criterios de aceptación por integrante.

### Entrega 1.3: Dominio y Contratos de Repositorio del Perfil Vecinal (Issue [#8](https://github.com/utng-sdp/swappia/issues/8))
* **Responsable:** **Loredo Melendez José de Jesús** (`1223100429`)
* **Objetivo:** Definir las entidades puras de negocio y los contratos de repositorio para los datos del perfil del vecino (`nombre`, `colonia/comunidad`, `teléfono`, `calificación acumulada`), asegurando que la capa de dominio permanezca 100% independiente de librerías externas y de la infraestructura de persistencia (Supabase).
* **Tareas Realizadas:**
  1. **Entidad de Negocio (`UserEntity`)** en `lib/domain/models/user_entity.dart`:
     - Modela la información del vecino: identificador (`id`), nombre (`nombre`), colonia o comunidad (`coloniaComunidad`), teléfono (`telefono`), reputación (`calificacionAcumulada`), cantidad de evaluaciones (`totalCalificaciones`), fotografía (`fotoUrl`) y fecha de registro (`fechaRegistro`).
     - Reglas de negocio puras: validación de nombre, formato de teléfono mexicano (10 dígitos), verificación de perfil completo, determinación de confiabilidad vecinal y formateo de reputación comunitaria.
     - Inmutabilidad y métodos de valor (`copyWith`, `operator ==`, `hashCode`).
  2. **Contrato de Repositorio (`UserRepository`)** en `lib/domain/repositories/user_repository.dart`:
     - Interfaz abstracta que define las operaciones del ciclo de vida del perfil del vecino (`getUserById`, `getCurrentUser`, `createUser`, `updateUser`, `getUsersByColonia` y `updateRating`) sin acoplamiento a servicios externos.
  3. **Mappers y Modelo de Datos (`UserModel`)** en `lib/data/models/user_model.dart`:
     - Representación de datos para la capa de persistencia compatible con PostgreSQL y Supabase (convención `snake_case`).
     - Mappers bidireccionales `toEntity()` y `UserModel.fromEntity(...)` para desacoplar el dominio del esquema de datos.
  4. **Pruebas Unitarias** en `test/user_test.dart`:
     - Cobertura de validaciones de negocio en `UserEntity`, verificación del contrato `UserRepository` y testeo de mappers/serialización JSON.

---

## 🏃 SPRINT 2

### Entrega 2.1: Cliente Singleton de Supabase y Configuración de `.env` (Issue [#6](https://github.com/utng-sdp/swappia/issues/6))
* **Responsable:** **Pardo Zamarripa Juan Diego** (`1223100425`)
* **Objetivo:** Implementar el cliente Singleton para gestionar la conexión global con Supabase mediante variables de entorno seguras (`SUPABASE_URL` y `SUPABASE_ANON_KEY`).
* **Tareas Realizadas:**
  1. **Soporte para variables de entorno (`flutter_dotenv`)**:
     - Integración de `flutter_dotenv` en `pubspec.yaml` y declaración en la sección `assets: - .env`.
     - Protección de credenciales sensibles agregando `.env` al `.gitignore`.
     - Archivo plantilla `.env.example` con variables de referencia (`SUPABASE_URL`, `SUPABASE_ANON_KEY`).
  2. **Cliente Singleton de Supabase (`SupabaseService`)** en `lib/core/services/supabase_service.dart`:
     - Implementación del patrón **Singleton** (constructor privado `_internal`, constructor `factory` y getter estático `instance`).
     - Getters utilitarios para cliente (`client`), autenticación (`auth`) y usuario (`currentUser`).
     - Normalización y validación defensiva de `SUPABASE_URL` y `SUPABASE_ANON_KEY`.
  3. **Inicialización asíncrona en el arranque** en `lib/main.dart`:
     - Carga segura de variables de entorno con `dotenv.load()` e inicialización de la conexión de Supabase antes de ejecutar `runApp()`.
  4. **Pruebas Unitarias** en `test/supabase_service_test.dart`:
     - Pruebas del patrón Singleton y verificación de conexión con cliente simulado.

### Entrega 2.2: Sistema de Diseño, Tema Global y UI Kit Responsivo (Issue [#7](https://github.com/utng-sdp/swappia/issues/7))
* **Responsable:** **Aguayo Santana Carlos Samael** (`1223100396`)
* **Objetivo:** Diseñar el tema visual de Swappia definiendo colores institucionales (arcilla/terracota de Dolores Hidalgo y verde intercambio comunitario), fuentes, bordes redondeados y componentes atómicos reutilizables (`CustomButton`, `CustomTextField`) en `lib/core/theme/` y `lib/presentation/widgets/`.
* **Tareas Realizadas:**
  1. **Tokens de Color (`AppColors`)** en `lib/core/theme/app_colors.dart`:
     - Paleta identitaria: Primario terracota (`#C84B31`), secundario verde trueque (`#2E7D32`), terciario ámbar (`#D97706`).
     - Tokens adaptativos para superficies, textos, bordes y fondos en tema claro y oscuro.
  2. **Configuración Centralizada del Tema (`AppTheme`)** en `lib/core/theme/app_theme.dart`:
     - Implementación completa de **Material 3** (`useMaterial3: true`) para `lightTheme` y `darkTheme`.
     - Estilización central de botones, inputs, `AppBar`, tarjetas y divisores.
  3. **Componente Reutilizable `CustomButton`** en `lib/presentation/widgets/custom_button.dart`:
     - Variantes `primary`, `secondary`, `outlined`, `tonal` y `text`.
     - Tamaños `small`, `medium` y `large`.
     - Estado de carga `isLoading` con spinner integrado accesible sin alterar dimensiones.
  4. **Componente Reutilizable `CustomTextField`** en `lib/presentation/widgets/custom_text_field.dart`:
     - Modo contraseña interactivo con toggle de visibilidad (`isPassword: true`).
     - Soporte para etiquetas, sugerencias, iconos, textos de error y multilínea.
  5. **Pruebas de UI Kit**:
     - 9 pruebas automatizadas en `test/ui_kit_test.dart` aprobadas al 100%.

#### Criterios de Aceptación Verificados:
- [x] **Todos los componentes responden al tema oscuro/claro y mantienen consistencia visual.**
- [x] **100% de pruebas unitarias y de widgets aprobadas (`flutter test`).**
- [x] **Validación de linter superada con cero errores (`flutter analyze = No issues found`).**

### Entrega 2.3: Gestión de Estado, Reactividad y Flujo de Autenticación (Issue [#11](https://github.com/utng-sdp/swappia/issues/11))
* **Responsable:** **Loredo Melendez José de Jesús** (`1223100429`)
* **Objetivo:** Desarrollar el flujo interactivo de autenticación conectando `AuthViewModel` con la interfaz visual, gestionando estados asíncronos y persistiendo la sesión de forma reactiva hacia el Feed principal.
* **Tareas Realizadas:**
  1. **Casos de Uso de Autenticación** en `lib/domain/usecases/`:
     - Implementación de `LoginUseCase`, `RegisterUseCase` y `GetSessionUseCase`.
  2. **ViewModel y Manejo de Estado (`AuthViewModel`)** en `lib/presentation/viewmodels/auth_viewmodel.dart`:
     - Estados `initial`, `loading`, `authenticated`, `unauthenticated` y `error`.
     - Métodos reactivos para `login`, `register`, `logout` y `checkSession`.
  3. **Vistas de Autenticación y Navegación**:
     - `LoginView` y `RegisterView` con validaciones de formulario completas y persistencia en `SharedPreferences`.
     - Redirección automática y fluida al `FeedView` al autenticarse.

### Entrega 2.4: Pantallas de Inicio de Sesión y Registro de Vecino (Issue [#10](https://github.com/utng-sdp/swappia/issues/10))
* **Responsable:** **Aguayo Santana Carlos Samael** (1223100396)
* **Objetivo:** Construir las vistas de usuario para el inicio de sesión (LoginView) y registro (RegisterView), incluyendo selección de colonia/comunidad dentro de Dolores Hidalgo, validadores de formulario y manejo visual de estados (loading spinner, banners de error).
* **Tareas Realizadas:**
  - [x] **Constantes de Dolores Hidalgo (DoloresHidalgoConstants)** en `lib/core/constants/dolores_hidalgo_constants.dart`:
    - Catálogo centralizado de colonias urbanas y comunidades rurales de Dolores Hidalgo, C.I.N.
  - [x] **Banner de Estado Reutilizable (StatusBanner)** en `lib/presentation/widgets/status_banner.dart`:
    - Componente adaptable para alertas de error, éxito, advertencia e información con cierre interactivo y adaptación a modo oscuro/claro.
  - [x] **Pantalla de Inicio de Sesión (LoginView)** en `lib/presentation/views/auth/login_view.dart`:
    - Formulario con validación de correo electrónico y contraseña.
    - Manejo de estados: indicador de carga en CustomButton, banner de error y enlace a recuperación.
    - Enlace responsivo hacia la pantalla de registro de vecino.
  - [x] **Pantalla de Registro de Vecino (RegisterView)** en `lib/presentation/views/auth/register_view.dart`:
    - Formulario con nombre completo, teléfono mexicano (10 dígitos sincronizado con reglas de UserEntity), correo electrónico y campo opcional de oficio/bien.
    - Dropdown interactivo para selección obligatoria de colonia o comunidad de Dolores Hidalgo.
    - Validación de contraseña con confirmación coincidente.
    - Manejo de estados de carga y errores mediante StatusBanner.
  - [x] **Integración y Flujo de Navegación** en `lib/main.dart`:
    - AuthNavigationWrapper con animación suave (AnimatedSwitcher) y alternancia de tema claro/oscuro.
  - [x] **Suite de Pruebas de Vistas de Autenticación** en `test/auth_views_test.dart`:
    - 8 pruebas de widgets verificando renderizado, validación de formularios, dropdown y callbacks de navegación.

### Entrega 2.5: Data Source Remoto con Supabase Auth y Persistencia en PostgreSQL (Issue [#9](https://github.com/utng-sdp/swappia/issues/9))
* **Responsable:** **Pardo Zamarripa Juan Diego** (1223100425)
* **Objetivo:** Desarrollar la fuente de datos remota y la implementación del repositorio de autenticación para interactuar con la API de Supabase Auth, persistiendo los datos complementarios del vecino en PostgreSQL.
* **Tareas Realizadas:**
  1. **Migración DDL para la tabla `profiles` en PostgreSQL** en `supabase/migrations/20261020_create_profiles.sql`:
     - Definición de la tabla `profiles` vinculada a `auth.users(id)` con clave foránea en cascada (`ON DELETE CASCADE`).
     - Campos para `nombre`, `colonia_comunidad`, `telefono`, reputación (`calificacion_acumulada`, `total_calificaciones`), `foto_url` y `fecha_registro`.
     - Habilitación de **Row Level Security (RLS)** con políticas específicas para lectura comunitaria autenticada, inserción de perfil propio y actualización restringida al propietario.
     - Disparador (`trigger`) y función `handle_new_user()` para auto-población de perfiles a partir de metadatos de registro.
  2. **Data Source Remoto (`SupabaseAuthRemoteDataSource`)** en `lib/data/datasources/remote/supabase_auth_remote_datasource.dart`:
     - Implementación del contrato `AuthRemoteDataSource`.
     - Implementación de métodos específicos `signUpWithEmail` y `signInWithEmail`.
     - Persistencia y sincronización automática de datos del perfil vecinal mediante `.from('profiles').upsert(...)`.
     - Mapeo y traducción amigable de excepciones de Supabase Auth (`AuthException`) al español.
     - Métodos auxiliares `fetchCurrentUser` y `signOut`.
  3. **Ampliación del Contrato `AuthRemoteDataSource`** en `lib/data/datasources/remote/auth_remote_datasource.dart`:
     - Exposición de métodos `signInWithEmail`, `signUpWithEmail` y `signOut` en la interfaz base y en `MockAuthRemoteDataSource`.
  4. **Conexión en el arranque de la aplicación** en `lib/main.dart`:
     - Detección reactiva de inicialización de Supabase con inyección dinámica de `SupabaseAuthRemoteDataSource` o fallback seguro para pruebas locales.
  5. **Pruebas Unitarias Automatizadas** en `test/supabase_auth_remote_datasource_test.dart`:
     - Verificación de cumplimiento del contrato `AuthRemoteDataSource`.
     - Pruebas de deserialización e integridad con `UserModel` y `UserEntity`.
     - Validación del 100% de la suite de pruebas del proyecto (40 tests aprobados).

#### Criterios de Aceptación Verificados (Issue #9):
- [x] **Un usuario puede registrarse e iniciar sesión de forma remota persistiendo en PostgreSQL.**
- [x] **Tabla `profiles` definida con restricciones de integridad, RLS y triggers de sincronización.**
- [x] **Cero errores de análisis estático (`flutter analyze = No issues found`).**
- [x] **Total de pruebas unitarias y de widgets aprobadas al 100% (`flutter test`).**

### Entrega 2.6: Formulario interactivo "Publicar Oferta o Necesidad" (Issue [#13](https://github.com/utng-sdp/swappia/issues/13))
* **Responsable:** **Aguayo Santana Carlos Samael** (1223100396)
* **Objetivo:** Diseñar la pantalla `CreateOfferView` que permite al vecino seleccionar si ofrece o busca un servicio/bien, adjuntar fotos de la cámara/galería con previsualización en tiempo real y clasificarlo en categorías de Dolores Hidalgo.

#### Tareas Realizadas:
- [x] **Selector Toggle Interactivo (Ofrezco / Busco)** en `lib/presentation/views/exchange/create_offer_view.dart`:
  - Alternancia dinámica entre modalidad de ofrecer servicio/bien (`AppColors.secondary` verde trueque) y buscar necesidad (`AppColors.primary` terracota), sincronizando los textos de acción y botones.
- [x] **Selector de Categorías Especializadas**:
  - Dropdown interactivo con iconos temáticos para las categorías clave de Dolores Hidalgo: `Electricidad`, `Costura`, `Mandados`, `Artesanía` y `Bienes` (junto con el catálogo comunitario), con validación obligatoria.
- [x] **Integración de Plugin `image_picker` y Previsualización Multimedia**:
  - Captura y selección de fotografía desde cámara (`ImageSource.camera`) o galería (`ImageSource.gallery`).
  - Tarjeta de previsualización con thumbnail adaptativo (`Image.file` / `kIsWeb`) y acción para eliminar o reemplazar la foto antes de publicar.
- [x] **Conexión con la Capa de Presentación y Dominio**:
  - Integración reactiva con `CreateOfferViewModel` para el envío asíncrono, persistencia de foto y limpieza automática del formulario tras confirmación.
- [x] **Suite de Pruebas de Widgets Aprobada al 100%** en `test/create_offer_view_test.dart`:
  - 5 pruebas exhaustivas verificando renderizado, toggle reactivo, previsualización/eliminación de foto con `image_picker`, validaciones y publicación exitosa.

#### Criterios de Aceptación Verificados (Issue #13):
- [x] **Formulario permite previsualizar la foto tomada y seleccionar la categoría antes de enviar.**
- [x] **Vistas adaptables y responsivas con manejo visual de estados (loading spinner, banners de error y éxito).**
- [x] **100% de la suite de pruebas del proyecto aprobada (62 pruebas pasando en `flutter test`).**
- [x] **Cero errores ni advertencias de análisis estático (`dart analyze = No issues found!`).**

### Entrega 2.7: Tabla PostgreSQL de Ofertas y Bucket de Supabase Storage (Issue [#12](https://github.com/utng-sdp/swappia/issues/12))
* **Responsable:** **Pardo Zamarripa Juan Diego** (1223100425)
* **Objetivo:** Configurar la estructura de la base de datos en PostgreSQL para almacenar publicaciones de trueque (servicios u oficios y bienes) y habilitar el bucket de Supabase Storage para almacenamiento multimedia con políticas RLS de lectura pública.
* **Tareas Realizadas:**
  1. **Migración DDL de tabla `offers` y bucket en PostgreSQL** en `supabase/migrations/20261021_create_offers_and_storage.sql`:
     - Creación de tabla `offers` con campos: `id`, `usuario_id` (FK a `auth.users`), `titulo`, `descripcion`, `categoria`, `colonia_comunidad`, `foto_url`, `modalidad` (`trueque`, `dinero`, `mixto`), `lo_que_busca`, `precio_estimado`, `fecha_publicacion` y `activa`.
     - Índices de rendimiento hiperlocal en `colonia_comunidad`, `usuario_id`, `categoria` y `activa, fecha_publicacion`.
     - Habilitación de **Row Level Security (RLS)** con políticas para lectura pública de ofertas activas e inserción/actualización restringida a propietarios autenticados.
     - Creación del bucket `offer_images` en `storage.buckets` con políticas RLS de acceso público (`SELECT`) y subida para usuarios autenticados (`INSERT`).
  2. **Data Source Remoto (`OffersRemoteDataSource`)** en `lib/data/datasources/remote/offers_remote_datasource.dart`:
     - Implementación de `uploadOfferImage` con subida binaria al bucket `offer_images` y generación de URL pública persistible.
     - Implementación de `createOffer`, `getOffers`, `getOffersByColonia`, `getOfferById` y `deleteOffer`.
     - Implementación en memoria `MockOffersRemoteDataSource` para pruebas unitarias y modo offline.
  3. **Integración con la Capa de Datos y Main**:
     - Conexión e inyección en `OfferRepositoryImpl` para persistencia remota con fallback local.
     - Inyección reactiva en `lib/main.dart` según el estado de inicialización de Supabase.
  4. **Suite de Pruebas Automatizadas** en `test/offers_remote_datasource_test.dart`:
     - Verificación del contrato `OffersRemoteDataSource`.
     - Comprobación del criterio de aceptación: subida de imagen y guardado de URL pública en la fila de la oferta.
     - Mapeo y serialización con `OfferModel` y `OfferEntity`.
     - 66 pruebas automatizadas aprobadas al 100%.

#### Criterios de Aceptación Verificados (Issue #12):
- [x] **Las imágenes se suben al Storage y la URL generada se guarda correctamente en la fila de la oferta.**
- [x] **Estructura relacional de `offers` e índices para búsqueda hiperlocal creados.**
- [x] **Bucket `offer_images` configurado con acceso público de lectura y protección para escritura.**
- [x] **100% de pruebas aprobadas en el proyecto (`flutter test = 66 passed`).**
- [x] **Análisis estático sin errores (`flutter analyze = No issues found`).**

### Entrega 2.8: Filtros Espaciales por Colonia y Categoría en OffersRepository (Issue [#15](https://github.com/utng-sdp/swappia/issues/15))
* **Responsable:** **Pardo Zamarripa Juan Diego** (1223100425)
* **Objetivo:** Desarrollar las funciones de consulta en PostgreSQL y la capa de datos para recuperar publicaciones ordenadas por fecha reciente y filtradas por la colonia o categoría seleccionada por el usuario, implementando paginación simple y optimización de índices compuestos.
* **Tareas Realizadas:**
  1. **Optimización de Índices en PostgreSQL** en `supabase/migrations/20261022_optimize_offer_filters_and_indexes.sql`:
     - Creación de índices compuestos condicionales: `idx_offers_activa_colonia_fecha`, `idx_offers_activa_categoria_fecha` e `idx_offers_activa_colonia_categoria_fecha`.
     - Soporte dual de índices para tablas `offers` y `publicaciones`.
     - Definición de función SQL RPC `get_filtered_offers` con filtros opcionales y paginación `LIMIT/OFFSET`.
  2. **Query con Filtros y Paginación en OffersRepository e Implementaciones**:
     - Contrato `getFilteredOffers({String? colonia, String? categoria, int page = 0, int limit = 20})` en `OfferRepository` y `OffersRemoteDataSource`.
     - Implementación en `SupabaseOffersRemoteDataSource` utilizando filtros dinámicos `.ilike()` y `.range()` para paginación eficiente a nivel de base de datos.
     - Implementación en `OfferRepositoryImpl` con fallback reactivo en memoria para funcionamiento offline y pruebas.
  3. **Suite de Pruebas Automatizadas** en `test/offers_filter_pagination_test.dart`:
     - Verificación del criterio de aceptación: la API devuelve únicamente las publicaciones asociadas a los filtros solicitados (por colonia, por categoría o combinación).
     - Validación de ordenamiento cronológico descendente (ofertas más recientes primero).
     - Validación de paginación por lotes (page 0, 1, 2...).
     - 84 pruebas automatizadas aprobadas al 100% (`flutter test`).

#### Criterios de Aceptación Verificados (Issue #15):
- [x] **La API devuelve únicamente las publicaciones asociadas a los filtros solicitados.**
- [x] **Query con filtros de colonia y categoría implementado en `OffersRepositoryImpl`.**
- [x] **Paginación simple implementada (`page`, `limit`).**
- [x] **Índices en PostgreSQL optimizados para búsquedas rápidas.**
- [x] **100% de pruebas aprobadas en el proyecto (`84 passed`).**
- [x] **Análisis estático sin errores (`flutter analyze = No issues found`).**

### Entrega 2.9: Diseño de Feed Principal y Tarjeta de Publicación (OfferCard) (Issue [#16](https://github.com/utng-sdp/swappia/issues/16))
* **Responsable:** **Aguayo Santana Carlos Samael** (1223100396) / **Colaboración:** **Pardo Zamarripa Juan Diego** (1223100425)
* **Objetivo:** Construir la pantalla principal (`FeedView`) con listado de tarjetas (`OfferCard`) que destacan el distintivo visual entre bienes y servicios vecinales.
* **Tareas Realizadas:**
  1. **Componente Reutilizable `OfferCard`** en `lib/presentation/widgets/offer_card.dart`:
     - Renderizado de fotografía multimedia (soporte para URLs de Supabase Storage, archivos locales y placeholders según la naturaleza de la publicación).
     - Badges distintivos interactivos: distintivo "OFREZCO" vs "BUSCO", distinción visual entre "Bien" y "Servicio", y modalidad ("Trueque", "Efectivo", "Mixto").
     - Visualización integral: título descriptivo, usuario vecinal, colonia de Dolores Hidalgo y propuesta de intercambio o precio de referencia.
     - Navegación al pulsar la tarjeta para abrir el detalle completo (`OfferDetailView`).
  2. **Estados en `FeedView` e Interacción de Usuario** en `lib/presentation/views/feed/feed_view.dart`:
     - Indicador de carga inicial (`CircularProgressIndicator`) durante la recuperación de datos.
     - Vista de "Sin resultados" (`_buildEmptyState`) con mensaje contextual y botón de reinicio de búsqueda.
     - Gesto interactivo Pull-to-Refresh (`RefreshIndicator`) para recargar ofertas y validar sesión vecinal.
  3. **Suite de Pruebas Automatizadas** en `test/offer_card_widget_test.dart` y `test/feed_navigation_test.dart`:
     - Verificación del criterio de aceptación: renderizado adecuado de la información e imágenes recibidas.
     - Validación de distintivos visuales, respuesta a pulsación (`onTap`) y soporte de modo oscuro.
     - 89 pruebas automatizadas aprobadas al 100% (`flutter test`).

#### Criterios de Aceptación Verificados (Issue #16):
- [x] **Las tarjetas renderizan adecuadamente la información e imágenes recibidas desde la base de datos.**
- [x] **Widget `OfferCard` diseñado mostrando foto, título, badge (Ofrezco/Busco), usuario y colonia.**
- [x] **Indicador de carga inicial y vista de "Sin resultados" implementados.**
- [x] **Gesto Pull-to-Refresh integrado en `FeedView`.**
- [x] **100% de pruebas aprobadas en el proyecto (`90 passed`).**
- [x] **Análisis estático sin errores (`flutter analyze = No issues found`).**

---

### Entrega 2.10: Caso de Uso `PublishOfferUseCase` y `CreateOfferViewModel` (Issue [#14](https://github.com/utng-sdp/swappia/issues/14))
* **Responsable:** **Loredo Melendez José de Jesús** (`1223100429`)
* **Objetivo:** Implementar el caso de uso `PublishOfferUseCase` con validaciones de reglas de negocio (campos obligatorios, formato de foto y consistencia de precio) y su ViewModel correspondiente.
* **Tareas Realizadas:**
  - [x] Creación de `PublishOfferUseCase` en `lib/domain/usecases/publish_offer_usecase.dart`.
  - [x] Creación de `CreateOfferViewModel` en `lib/presentation/viewmodels/create_offer_viewmodel.dart` para el proceso asíncrono y limpieza reactiva del formulario.
  - [x] Cobertura de pruebas unitarias en `test/publish_offer_usecase_test.dart` y `test/create_offer_viewmodel_test.dart`.

### Entrega 2.11: Barra de Búsqueda Interactiva y Vista de Detalle (`OfferDetailView`) (Issue [#17](https://github.com/utng-sdp/swappia/issues/17))
* **Responsable:** **Loredo Melendez José de Jesús** (`1223100429`)
* **Objetivo:** Conectar la lógica de búsqueda activa con debounce en `FeedViewModel` con la barra de búsqueda del Feed y maquetar la pantalla de detalle de publicación (`OfferDetailView`).
* **Tareas Realizadas:**
  - [x] Búsqueda reactiva con debounce en `FeedViewModel` (`lib/presentation/viewmodels/feed_viewmodel.dart`) y barra interactiva en `FeedView`.
  - [x] Maquetación completa de `OfferDetailView` (`lib/presentation/views/exchange/offer_detail_view.dart`) con navegación por argumentos y botón "Proponer Intercambio".
  - [x] Pruebas de navegación y widget en `test/feed_navigation_test.dart` y `test/offer_detail_view_test.dart`.

### Entrega 2.12: Compatibilidad Bidireccional de Esquema Supabase (`publicaciones` / `offers`) y Fix de Persistencia
* **Responsable:** **Pardo Zamarripa Juan Diego** (`1223100425`)
* **Objetivo:** Resolver incompatibilidades de esquema entre `offers` y `publicaciones`, validar la sesión activa y subir fotografías locales a Supabase Storage.
* **Componentes adaptados:**
  1. `lib/data/datasources/remote/offers_remote_datasource.dart`:
     - Normalización del payload mapeando columnas de PostgreSQL (`id`, `usuario_id`, `titulo`, `descripcion`, `categoria`, `colonia_comunidad`, `activa`, `foto_url`, `modalidad`, `fecha_publicacion`) con respaldo a `publicaciones` únicamente ante tabla ausente.
     - Subida automática de imágenes locales al bucket `offer_images` y validación de sesión activa (`_client.auth.currentUser?.id`).
  2. `lib/data/models/offer_model.dart`:
     - Soporte híbrido en `OfferModel.fromJson` para interpretar columnas en ambos esquemas (`activa`/`activo`, `foto_url`/`fotos`, `colonia_comunidad`/`colonia`, `fecha_publicacion`/`created_at`).
  3. `test/offers_remote_datasource_test.dart`:
     - Suite de pruebas unitarias validando el mapeo e integridad de datos provenientes de Supabase.

---

## 🏃 SPRINT 3 & CIERRE MVP

### Entrega 3.1: Tabla `exchanges` y Patrón Factory para Tipos de Pago (Issue [#18](https://github.com/utng-sdp/swappia/issues/18))
* **Responsable:** **Pardo Zamarripa Juan Diego** (`1223100425`)
* **Tareas Realizadas:**
  - [x] Migración SQL `supabase/migrations/20261023_create_exchanges.sql` creando la tabla `exchanges` con llaves foráneas a `offers` y `auth.users`, políticas RLS y publicación en `supabase_realtime`.
  - [x] Implementación de `ExchangeFactory` en `lib/domain/factories/exchange_factory.dart` junto con las clases derivadas `CashExchange`, `BarterExchange` y `MixedExchange`.
  - [x] Actualización de `ExchangeEntity`, `ExchangeModel` y `SupabaseExchangeRemoteDataSource`.

### Entrega 3.2: Pantalla/Modal "Proponer Intercambio" (`ProposeExchangeDialog`) (Issue [#19](https://github.com/utng-sdp/swappia/issues/19))
* **Responsable:** **Aguayo Santana Carlos Samael** (`1223100396`)
* **Tareas Realizadas:**
  - [x] Diseño del modal `ProposeExchangeDialog` en `lib/presentation/views/exchange/propose_exchange_dialog.dart` con `ChoiceChip`s para modalidad (`Trueque`, `Efectivo`, `Mixto`).
  - [x] Selector opcional de publicación propia para ofrecer a cambio y campo de compensación monetaria en MXN.
  - [x] Validación de propuesta e integración directa en `OfferDetailView`.

### Entrega 3.3: Caso de Uso `ProposeExchangeUseCase` y `ExchangeViewModel` (Issue [#20](https://github.com/utng-sdp/swappia/issues/20))
* **Responsable:** **Loredo Melendez José de Jesús** (`1223100429`)
* **Tareas Realizadas:**
  - [x] Implementación de `ProposeExchangeUseCase` en `lib/domain/usecases/propose_exchange_usecase.dart` instanciando acuerdos mediante `ExchangeFactory`.
  - [x] Implementación de `ExchangeViewModel` en `lib/presentation/viewmodels/exchange_viewmodel.dart` controlando envío, aceptación/rechazo y estado `"En propuesta"` / `"Pendiente de Aceptación"`.
  - [x] Pruebas de flujo en `test/propose_exchange_usecase_test.dart`, `test/exchange_viewmodel_test.dart` y `test/exchange_ui_flow_test.dart`.

### Entrega 3.4: Tabla de Calificaciones y Trigger de Reputación Vecinal (Issue [#21](https://github.com/utng-sdp/swappia/issues/21))
* **Responsable:** **Pardo Zamarripa Juan Diego** (`1223100425`)
* **Tareas Realizadas:**
  - [x] Migración SQL `supabase/migrations/20261024_create_ratings_and_reputation_trigger.sql` con tabla `ratings` y trigger `trg_ratings_recalculate_reputation` que recalcula automáticamente `rating_avg`, `calificacion_acumulada` y `total_calificaciones` en `profiles`.
  - [x] Implementación de `RatingEntity`, `RatingModel`, `RatingsRemoteDataSource` y `RatingsRepositoryImpl` (`lib/data/repositories/ratings_repository_impl.dart`).

### Entrega 3.5: Pantallas "Confirmación de Acuerdo" y "Calificar Vecino" (Issue [#22](https://github.com/utng-sdp/swappia/issues/22))
* **Responsable:** **Aguayo Santana Carlos Samael** (`1223100396`)
* **Tareas Realizadas:**
  - [x] Vista `ExchangeConfirmationView` (`lib/presentation/views/exchange/exchange_confirmation_view.dart`) con resumen del trueque/pago y acciones para confirmar o rechazar el acuerdo.
  - [x] Vista `RateUserView` (`lib/presentation/views/exchange/rate_user_view.dart`) con selector interactivo de 1 a 5 estrellas, comentario opcional y pantalla de agradecimiento.

### Entrega 3.6: Integración de Supabase Realtime y `RateUserUseCase` (Issue [#23](https://github.com/utng-sdp/swappia/issues/23))
* **Responsable:** **Loredo Melendez José de Jesús** (`1223100429`)
* **Tareas Realizadas:**
  - [x] Suscripción a WebSockets con Supabase Realtime (`listenToExchangeUpdates`) en `SupabaseExchangeRemoteDataSource` y `ExchangeViewModel`.
  - [x] Implementación de `RateUserUseCase` (`lib/domain/usecases/rate_user_usecase.dart`) conectado a `UserRepository` y `RatingsRepository`.
  - [x] Pruebas de actualización en vivo y calificación en `test/realtime_exchange_test.dart` y `test/rate_user_usecase_test.dart`.

### Entrega 3.7: Cobertura de Pruebas Unitarias para Repositorios y Casos de Uso (Issue [#24](https://github.com/utng-sdp/swappia/issues/24))
* **Responsable:** **Pardo Zamarripa Juan Diego** (`1223100425`)
* **Tareas Realizadas:**
  - [x] Pruebas unitarias de `ExchangeFactory` (`test/exchange_factory_test.dart`), `RatingsRepositoryImpl` (`test/ratings_repository_test.dart`) y `PostalCodeService` (`test/postal_code_service_test.dart`).
  - [x] Suite completa de 26 archivos de prueba (`125` casos totales) pasando al 100% en `flutter test`.

### Entrega 3.8: Pruebas de Campo en Colonias Piloto, APIs de Códigos Postales y Corrección UI/UX (Issue [#25](https://github.com/utng-sdp/swappia/issues/25))
* **Responsable:** **Aguayo Santana Carlos Samael** (`1223100396`)
* **Tareas Realizadas:**
  - [x] Servicio `PostalCodeService` (`lib/core/services/postal_code_service.dart`) consultando en paralelo OpenDataSoft Geonames MX y Zippopotam.us MX con selector en cascada `PostalCodeLocationSelector` (`Código Postal -> Municipio -> Colonia`) integrado en `RegisterView`, `CreateOfferView` y filtros de `FeedView`.
  - [x] Barra de navegación inferior de 4 pestañas (`Explorar`, `Mis Ofertas`, `Acuerdos`, `Perfil`), prevención de *RenderFlex overflow* en `CustomButton` / `FeedView` y transiciones suaves entre rutas en `lib/main.dart`.
  - [x] Validación en emulador Android y pruebas responsivas en pantallas de `360px` (`test/pilot_responsive_ui_test.dart` y `test/exchange_views_and_dialog_test.dart`).

### Entrega 3.9: Generación de APK de Producción y Demostración del PMV (Issue [#26](https://github.com/utng-sdp/swappia/issues/26))
* **Responsable:** **Loredo Melendez José de Jesús** (`1223100429`)
* **Tareas Realizadas:**
  - [x] Configuración de permiso `INTERNET` en `android/app/src/main/AndroidManifest.xml`, validación de `.env` productivo y limpieza de caché con `flutter clean`.
  - [x] Compilación exitosa de APK de producción mediante `flutter build apk --release` (`build/app/outputs/flutter-apk/app-release.apk`).
  - [x] Instalación limpia y verificación de extremo a extremo (registro, inicio de sesión, publicación con foto en Supabase Storage y listado en Feed).

---

## Arquitectura de Software

El proyecto implementa una arquitectura **MVVM (Model - View - ViewModel) estructurada por capas**, garantizando separación de responsabilidades, reactividad en tiempo real y facilidad de pruebas.

```mermaid
graph TD
    A["Presentación (Flutter UI)
    Vistas: Feed, Búsqueda, Perfil, Confirmación
    ViewModels: FeedViewModel, IntercambioViewModel
    (Observer / State con Provider/Riverpod)"] -->|Casos de Uso| B["Dominio (Reglas de Negocio Puras)
    Casos de uso: PublicarOferta, BuscarCoincidencias, ProponerIntercambio, CalificarUsuario
    (Factory para tipos de Intercambio)"]
    
    B -->|Abstracciones| C["Datos (Repositorios)
    OfertasRepository, UsuariosRepository
    (Patrón Repository)"]
    
    C -->|Acceso a Servicios| D["Infraestructura (Servicios Externos)
    Supabase Auth, PostgreSQL (Database), Supabase Storage,
    Supabase Realtime, Geolocation API, Sensores (Cámara y GPS)
    (Singleton para clientes y sesión)"]
```

### Capas del Sistema
1. **Presentación (`lib/presentation/`):** Vistas (`screens`/`views`), componentes reutilizables (`widgets`) y `viewmodels` que gestionan el estado y reaccionan ante cambios.
2. **Dominio (`lib/domain/`):** Entidades de negocio, contratos/interfaces de repositorios y casos de uso (`usecases`) independientes de librerías externas.
3. **Datos (`lib/data/`):** Implementación de los repositorios y fuentes de datos remotas (`SupabaseDataSource`) y locales (`HiveDataSource`).
4. **Infraestructura / Core (`lib/core/`):** Configuración del cliente Supabase, manejo de errores, utilidades de geolocalización/sensores y constantes.

---

## Patrones de Diseño Implementados

* **Repository:** Desacopla la lógica de negocio de Supabase y PostgreSQL, permitiendo cambiar o complementar la persistencia (ej. caché offline con Hive) sin tocar la interfaz ni el dominio.
* **Observer / State:** Mantiene la UI sincronizada reactivamente con el ViewModel mediante listeners o streams en tiempo real (Supabase Realtime).
* **Factory:** Centraliza la creación flexible de instancias de `Intercambio` según su tipo (`Dinero`, `Trueque` o `Mixto`).
* **Singleton:** Gestiona una única instancia global del cliente de Supabase (`Supabase.instance.client`) y la sesión del usuario autenticado.

---

## Stack Tecnológico

| Área | Tecnologías |
| :--- | :--- |
| **Frontend Móvil** | [Flutter](https://flutter.dev/) + [Dart](https://dart.dev/) |
| **Backend & Base de Datos** | [Supabase](https://supabase.com/) ([PostgreSQL](https://www.postgresql.org/) relacional + soporte geoespacial) |
| **Autenticación** | Supabase Auth (Email / Teléfono / Contraseña) |
| **Almacenamiento Multimedia** | Supabase Storage (Fotos de artículos, oficios y avatares) |
| **Sincronización en Tiempo Real** | Supabase Realtime (WebSockets para cambios en acuerdos y feed) |
| **Persistencia Local / Offline** | [Hive](https://pub.dev/packages/hive) (Caché local rápido) |
| **Geolocalización & Sensores**| Geolocator / Google Maps API, Image Picker (Cámara), GPS |
| **Gestión de Estado** | Provider / Riverpod |
| **Diseño & Prototipado** | Figma |
| **Metodología y Gestión** | Scrum (Sprints de 1-2 semanas), GitHub Projects, Kanban |

---

## Flujo de Trabajo y Versionamiento (Git)

Se utiliza una estrategia de ramificación basada en Gitflow simplificado:
* `main`: Código estable y listo para entrega/producción.
* `develop`: Rama principal de integración y desarrollo activo.
* `feature/<nombre-funcionalidad>`: Ramas de características específicas creadas a partir de `develop`.

### Convención de Commits (Conventional Commits)
Los mensajes de commit deben ser descriptivos y seguir el formato:
* `feat:` Nueva funcionalidad para el usuario.
* `fix:` Corrección de algún error o bug.
* `docs:` Cambios exclusivamente en documentación (ej. `README.md`).
* `refactor:` Reestructuración de código sin alterar su comportamiento externo.
* `test:` Adición o corrección de pruebas unitarias o de widgets.
* `chore:` Tareas de mantenimiento, dependencias o configuración del proyecto.

---

## Estrategia de Pruebas

* **Unitarias:** Validación aislada de los casos de uso, lógica de emparejamiento, cálculo de reputación y ViewModels mediante mocks.
* **Widgets / UI:** Verificación del comportamiento visual de formularios, validaciones de campos y vistas de listas/búsqueda.
* **Integración:** Comprobación del flujo completo: `Publicar oferta -> Buscar en colonia -> Proponer intercambio -> Confirmar -> Calificar`.
* **Pruebas de Usuario (Piloto):** Validación con vecinos reales en 2 o 3 colonias piloto de Dolores Hidalgo.

---

## 💻 Instalación y Configuración Local

### Prerrequisitos
* [Flutter SDK](https://docs.flutter.dev/get-started/install) (versión compatible con Dart SDK `^3.0.0`).
* Dispositivo físico Android (con depuración USB habilitada) o emulador de Android Studio.
* Proyecto en [Supabase](https://supabase.com/) con credenciales de API (`SUPABASE_URL` y `SUPABASE_ANON_KEY`).

### Pasos para ejecutar
1. **Clonar el repositorio:**
   ```bash
   git clone https://github.com/utng-sdp/swappia.git
   cd swappia
   ```

2. **Instalar dependencias:**
   ```bash
   flutter pub get
   ```

3. **Configurar variables de entorno:**
   Copiar la plantilla `.env.example` y crear el archivo `.env` en la raíz con las credenciales de Supabase:
   ```env
   SUPABASE_URL=https://tu-proyecto.supabase.co
   SUPABASE_ANON_KEY=tu-anon-key-de-supabase
   ```

4. **Ejecutar pruebas unitarias:**
   ```bash
   flutter test
   ```

5. **Ejecutar en modo de desarrollo:**
   ```bash
   flutter run
   ```

