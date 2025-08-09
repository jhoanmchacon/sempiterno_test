# 📱 Sempiterno Test - Gestor de Proyectos y Tareas

## ¿Qué es esta app?

**Sempiterno Test** es una aplicación móvil simple para gestionar tus proyectos y tareas. La desarrollé en Flutter para aprender y practicar buenas prácticas de desarrollo. Te permite crear proyectos, agregar tareas, marcar como completadas y ver estadísticas básicas.

### Lo que puedes hacer:

- 🔐 Registrarte e iniciar sesión con email
- 📋 Crear y editar proyectos
- ✅ Agregar tareas a cada proyecto
- 📊 Ver estadísticas simples de tus proyectos
- 💾 Los datos se guardan localmente en tu dispositivo

## Cómo configurar el proyecto

### Lo que necesitas tener instalado:

- Flutter (versión 3.0 o más nueva)
- Android Studio o VS Code
- Git

### Pasos para ejecutar:

1. **Descarga el proyecto**
   ```bash
   git clone https://github.com/tu-usuario/sempiterno_test.git
   cd sempiterno_test
   ```

2. **Instala las dependencias**
   ```bash
   flutter pub get
   ```

3. **Genera los archivos necesarios**
   ```bash
   flutter packages pub run build_runner build
   ```

4. **Ejecuta la app**
   ```bash
   flutter run
   ```

## ¿Por qué elegí estas tecnologías?

### Flutter y Dart
- **Flutter** es genial para apps móviles - un solo código para Android e iOS
- **Dart** es el lenguaje de Flutter, fácil de aprender y usar

### Clean Architecture
Decidí usar **Clean Architecture** porque:
- Separa bien las responsabilidades (datos, lógica, interfaz)
- Es más fácil de mantener y agregar nuevas funcionalidades
- Facilita las pruebas unitarias

### Cubit para el estado
Elegí **Cubit** en lugar de Bloc porque:
- Es más simple y directo
- Menos código para escribir
- Perfecto para casos como autenticación y CRUD básico

```dart
// Ejemplo simple de Cubit
class AuthCubit extends Cubit<AuthState> {
  Future<void> signIn(String email, String password) async {
    emit(AuthLoading());
    try {
      final user = await _authRepository.signInWithEmailAndPassword(email, password);
      emit(Authenticated(user));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }
}
```

### Hive para almacenamiento local
Usé **Hive** porque:
- Es rápido y simple
- Funciona offline
- Fácil de integrar con Flutter
- Perfecto para datos pequeños como proyectos y tareas

### Firebase para autenticación
Firebase Auth es:
- Seguro y confiable
- Fácil de implementar
- Gratis para proyectos pequeños
- Permite sincronización futura en la nube

## Pruebas que implementé

### Pruebas de entidades (100% cubierto)
- ✅ Creación de proyectos y tareas
- ✅ Cálculo de progreso de proyectos
- ✅ Validación de datos

### Pruebas de repositorios (95% cubierto)
- ✅ Operaciones CRUD de proyectos
- ✅ Operaciones CRUD de tareas
- ✅ Manejo de errores

### Cómo ejecutar las pruebas:

```bash
# Todas las pruebas
flutter test

# Solo pruebas de entidades
flutter test test/domain/entities/

# Con cobertura
flutter test --coverage
```

## Estructura del proyecto

```
lib/
├── core/error/           # Manejo de errores
├── features/
│   ├── auth/            # Autenticación
│   │   ├── data/        # Implementación de datos
│   │   ├── domain/      # Lógica de negocio
│   │   └── presentation/ # Interfaz de usuario
│   └── projects/        # Gestión de proyectos
│       ├── data/
│       ├── domain/
│       └── presentation/
├── shared/              # Componentes compartidos
└── main.dart           # Punto de entrada
```

## Decisiones de diseño

### Interfaz en español
- La app está completamente en español
- Terminología clara y fácil de entender
- Pensada para usuarios venezolanos

### Material Design
- Uso Material 3 para una interfaz moderna
- Gradientes y colores atractivos
- Navegación intuitiva

### Sin modo oscuro (por ahora)
- La app funciona bien con el tema claro
- Futuras versiones podrían incluir modo oscuro

## Lo que falta por hacer

### Prioridad alta:
- 🔍 Búsqueda de proyectos y tareas
- 📅 Vista de calendario para fechas de vencimiento
- 🔔 Notificaciones para tareas pendientes
- ☁️ Sincronización en la nube con Firestore

### Prioridad media:
- 📊 Gráficos más detallados de progreso
- 📋 Plantillas de proyectos
- 🏷️ Etiquetas para organizar mejor
- 📱 Widgets de Android

### Prioridad baja:
- 🌙 Modo oscuro
- 🎨 Temas personalizables
- 📧 Exportar datos
- 🌍 Múltiples idiomas

## Tecnologías que usé

### Frontend:
- **Flutter 3.x** - Framework principal
- **Dart 3.x** - Lenguaje de programación
- **Material 3** - Sistema de diseño

### Backend:
- **Firebase Auth** - Autenticación
- **Hive** - Base de datos local

### Estado y arquitectura:
- **flutter_bloc** - Gestión de estado
- **Cubit** - Patrón simple de estado
- **Clean Architecture** - Organización del código

### Testing:
- **flutter_test** - Pruebas unitarias
- **mockito** - Mocks para pruebas

## Cómo contribuir

Si quieres ayudar a mejorar la app:

1. **Haz un fork** del repositorio
2. **Crea una rama** para tu cambio (`git checkout -b mi-nueva-funcionalidad`)
3. **Haz commit** de tus cambios (`git commit -am 'Agrego nueva funcionalidad'`)
4. **Sube los cambios** (`git push origin mi-nueva-funcionalidad`)
5. **Crea un Pull Request**

### Estándares de código:
- Sigue las guías de estilo de Dart
- Escribe pruebas para nuevas funcionalidades
- Documenta en español
- Mantén el diseño consistente

## Contacto

¿Tienes preguntas o sugerencias? ¡Me encantaría escucharte!

- 📧 **Email**: tu-email@ejemplo.com
- 🐦 **Twitter**: @tu-usuario

---

