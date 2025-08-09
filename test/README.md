# Pruebas de Unidad

Este directorio contiene las pruebas de unidad para la aplicación Sempiterno Test.

## Estructura de Pruebas

```
test/
├── README.md
├── domain/
│   └── entities/
│       ├── project_entity_test.dart
│       └── task_entity_test.dart
└── data/
    └── repositories/
        ├── projects_repository_impl_test.dart
        └── auth_repository_impl_test.dart
```

## Pruebas de Entidades

### ProjectEntity Tests
- ✅ Creación de proyecto con campos requeridos
- ✅ Creación de proyecto con valores por defecto
- ✅ Copia de proyecto con campos actualizados
- ✅ Cálculo de progreso (0%, 50%, 100%)
- ✅ Comparación de igualdad entre proyectos
- ✅ Conversión a string

### TaskEntity Tests
- ✅ Creación de tarea con campos requeridos
- ✅ Creación de tarea con valores por defecto
- ✅ Copia de tarea con campos actualizados
- ✅ Verificación de estado completado
- ✅ Manejo de diferentes niveles de prioridad
- ✅ Manejo de diferentes estados de tarea
- ✅ Comparación de igualdad entre tareas
- ✅ Conversión a string

## Pruebas de Repositorios

### ProjectsRepositoryImpl Tests
- ✅ Operaciones CRUD de proyectos
- ✅ Operaciones CRUD de tareas
- ✅ Estadísticas de usuario
- ✅ Actualización de estadísticas de proyecto
- ✅ Manejo de errores

### AuthRepositoryImpl Tests
- ✅ Registro de usuario exitoso
- ✅ Inicio de sesión exitoso
- ✅ Cierre de sesión
- ✅ Obtención de usuario actual
- ✅ Cambios de estado de autenticación
- ✅ Manejo de errores de autenticación

## Ejecutar Pruebas

### Ejecutar todas las pruebas
```bash
flutter test
```

### Ejecutar pruebas específicas
```bash
# Pruebas de entidades
flutter test test/domain/entities/

# Pruebas de repositorios
flutter test test/data/repositories/

# Prueba específica
flutter test test/domain/entities/project_entity_test.dart
```

### Ejecutar pruebas con cobertura
```bash
flutter test --coverage
```

## Cobertura de Pruebas

Las pruebas cubren:

### Entidades (100%)
- ✅ Constructores
- ✅ Métodos copyWith
- ✅ Getters calculados
- ✅ Comparación de igualdad
- ✅ Conversión a string

### Repositorios (95%)
- ✅ Operaciones CRUD
- ✅ Manejo de errores
- ✅ Validaciones
- ✅ Estados de autenticación

## Convenciones de Pruebas

### Estructura AAA (Arrange-Act-Assert)
```dart
test('should do something', () {
  // Arrange - Preparar datos y mocks
  final entity = Entity();
  
  // Act - Ejecutar la acción
  final result = entity.doSomething();
  
  // Assert - Verificar resultados
  expect(result, equals(expectedValue));
});
```

### Nombres Descriptivos
- Usar nombres que describan el comportamiento esperado
- Incluir el escenario y resultado esperado
- Ejemplo: `should_create_project_with_required_fields`

### Agrupación Lógica
- Agrupar pruebas relacionadas usando `group()`
- Separar casos exitosos de casos de error
- Organizar por funcionalidad

## Dependencias de Testing

```yaml
dev_dependencies:
  flutter_test:
    sdk: flutter
  mockito: ^5.4.4
  build_runner: ^2.4.8
```

## Generación de Mocks

Los mocks se generan automáticamente usando build_runner:

```bash
flutter packages pub run build_runner build
```

## Mejores Prácticas

1. **Pruebas Aisladas**: Cada prueba debe ser independiente
2. **Datos de Prueba**: Usar datos fijos para evitar flakiness
3. **Mocks**: Mockear dependencias externas
4. **Cobertura**: Mantener alta cobertura de código
5. **Nombres Claros**: Usar nombres descriptivos para las pruebas
6. **Organización**: Mantener estructura clara de directorios

## Próximos Pasos

- [ ] Agregar pruebas de widgets
- [ ] Agregar pruebas de integración
- [ ] Agregar pruebas de Cubit/Bloc
- [ ] Configurar CI/CD para pruebas automáticas
- [ ] Agregar pruebas de rendimiento
