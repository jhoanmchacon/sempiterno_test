import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:sempiterno_test/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:sempiterno_test/features/auth/domain/entities/user_entity.dart';

// Generate mocks
@GenerateMocks([FirebaseAuth, User, UserCredential])
import 'auth_repository_impl_test.mocks.dart';

void main() {
  group('AuthRepositoryImpl', () {
    late AuthRepositoryImpl repository;
    late MockFirebaseAuth mockFirebaseAuth;
    late MockUser mockUser;
    late MockUserCredential mockUserCredential;

    setUp(() {
      mockFirebaseAuth = MockFirebaseAuth();
      mockUser = MockUser();
      mockUserCredential = MockUserCredential();
      repository = AuthRepositoryImpl(mockFirebaseAuth);
    });

    group('Sign Up', () {
      test('should sign up successfully with valid credentials', () async {
        // Arrange
        const email = 'test@example.com';
        const password = 'password123';

        when(mockFirebaseAuth.createUserWithEmailAndPassword(
          email: email,
          password: password,
        )).thenAnswer((_) async => mockUserCredential);

        when(mockUserCredential.user).thenReturn(mockUser);
        when(mockUser.uid).thenReturn('user-123');
        when(mockUser.email).thenReturn(email);
        when(mockUser.displayName).thenReturn('Test User');

        // Act
        final result = await repository.signUp(email, password);

        // Assert
        expect(result, isA<UserEntity>());
        expect(result.id, equals('user-123'));
        expect(result.email, equals(email));
        expect(result.displayName, equals('Test User'));

        verify(mockFirebaseAuth.createUserWithEmailAndPassword(
          email: email,
          password: password,
        )).called(1);
      });

      test('should throw AuthFailure when email is already in use', () async {
        // Arrange
        const email = 'existing@example.com';
        const password = 'password123';

        when(mockFirebaseAuth.createUserWithEmailAndPassword(
          email: email,
          password: password,
        )).thenThrow(FirebaseAuthException(
          code: 'email-already-in-use',
          message: 'Email already in use',
        ));

        // Act & Assert
        expect(
          () => repository.signUp(email, password),
          throwsA(isA<AuthFailure>()),
        );
      });

      test('should throw AuthFailure when password is weak', () async {
        // Arrange
        const email = 'test@example.com';
        const password = '123';

        when(mockFirebaseAuth.createUserWithEmailAndPassword(
          email: email,
          password: password,
        )).thenThrow(FirebaseAuthException(
          code: 'weak-password',
          message: 'Password is too weak',
        ));

        // Act & Assert
        expect(
          () => repository.signUp(email, password),
          throwsA(isA<AuthFailure>()),
        );
      });
    });

    group('Sign In', () {
      test('should sign in successfully with valid credentials', () async {
        // Arrange
        const email = 'test@example.com';
        const password = 'password123';

        when(mockFirebaseAuth.signInWithEmailAndPassword(
          email: email,
          password: password,
        )).thenAnswer((_) async => mockUserCredential);

        when(mockUserCredential.user).thenReturn(mockUser);
        when(mockUser.uid).thenReturn('user-123');
        when(mockUser.email).thenReturn(email);
        when(mockUser.displayName).thenReturn('Test User');

        // Act
        final result = await repository.signIn(email, password);

        // Assert
        expect(result, isA<UserEntity>());
        expect(result.id, equals('user-123'));
        expect(result.email, equals(email));
        expect(result.displayName, equals('Test User'));

        verify(mockFirebaseAuth.signInWithEmailAndPassword(
          email: email,
          password: password,
        )).called(1);
      });

      test('should throw AuthFailure when user not found', () async {
        // Arrange
        const email = 'nonexistent@example.com';
        const password = 'password123';

        when(mockFirebaseAuth.signInWithEmailAndPassword(
          email: email,
          password: password,
        )).thenThrow(FirebaseAuthException(
          code: 'user-not-found',
          message: 'User not found',
        ));

        // Act & Assert
        expect(
          () => repository.signIn(email, password),
          throwsA(isA<AuthFailure>()),
        );
      });

      test('should throw AuthFailure when password is wrong', () async {
        // Arrange
        const email = 'test@example.com';
        const password = 'wrongpassword';

        when(mockFirebaseAuth.signInWithEmailAndPassword(
          email: email,
          password: password,
        )).thenThrow(FirebaseAuthException(
          code: 'wrong-password',
          message: 'Wrong password',
        ));

        // Act & Assert
        expect(
          () => repository.signIn(email, password),
          throwsA(isA<AuthFailure>()),
        );
      });
    });

    group('Sign Out', () {
      test('should sign out successfully', () async {
        // Arrange
        when(mockFirebaseAuth.signOut()).thenAnswer((_) async => null);

        // Act
        await repository.signOut();

        // Assert
        verify(mockFirebaseAuth.signOut()).called(1);
      });

      test('should handle sign out errors', () async {
        // Arrange
        when(mockFirebaseAuth.signOut()).thenThrow(Exception('Sign out failed'));

        // Act & Assert
        expect(
          () => repository.signOut(),
          throwsA(isA<Exception>()),
        );
      });
    });

    group('Get Current User', () {
      test('should return current user when signed in', () async {
        // Arrange
        when(mockFirebaseAuth.currentUser).thenReturn(mockUser);
        when(mockUser.uid).thenReturn('user-123');
        when(mockUser.email).thenReturn('test@example.com');
        when(mockUser.displayName).thenReturn('Test User');

        // Act
        final result = await repository.getCurrentUser();

        // Assert
        expect(result, isA<UserEntity>());
        expect(result!.id, equals('user-123'));
        expect(result.email, equals('test@example.com'));
        expect(result.displayName, equals('Test User'));
      });

      test('should return null when no user is signed in', () async {
        // Arrange
        when(mockFirebaseAuth.currentUser).thenReturn(null);

        // Act
        final result = await repository.getCurrentUser();

        // Assert
        expect(result, isNull);
      });
    });

    group('Auth State Changes', () {
      test('should emit user when signed in', () async {
        // Arrange
        when(mockFirebaseAuth.authStateChanges()).thenAnswer(
          (_) => Stream.value(mockUser),
        );
        when(mockUser.uid).thenReturn('user-123');
        when(mockUser.email).thenReturn('test@example.com');
        when(mockUser.displayName).thenReturn('Test User');

        // Act
        final stream = repository.authStateChanges();

        // Assert
        await expectLater(
          stream,
          emits(isA<UserEntity>()),
        );
      });

      test('should emit null when signed out', () async {
        // Arrange
        when(mockFirebaseAuth.authStateChanges()).thenAnswer(
          (_) => Stream.value(null),
        );

        // Act
        final stream = repository.authStateChanges();

        // Assert
        await expectLater(
          stream,
          emits(null),
        );
      });
    });

    group('Error Handling', () {
      test('should handle network errors during sign up', () async {
        // Arrange
        const email = 'test@example.com';
        const password = 'password123';

        when(mockFirebaseAuth.createUserWithEmailAndPassword(
          email: email,
          password: password,
        )).thenThrow(FirebaseAuthException(
          code: 'network-request-failed',
          message: 'Network error',
        ));

        // Act & Assert
        expect(
          () => repository.signUp(email, password),
          throwsA(isA<AuthFailure>()),
        );
      });

      test('should handle invalid email format', () async {
        // Arrange
        const email = 'invalid-email';
        const password = 'password123';

        when(mockFirebaseAuth.createUserWithEmailAndPassword(
          email: email,
          password: password,
        )).thenThrow(FirebaseAuthException(
          code: 'invalid-email',
          message: 'Invalid email format',
        ));

        // Act & Assert
        expect(
          () => repository.signUp(email, password),
          throwsA(isA<AuthFailure>()),
        );
      });

      test('should handle too many requests', () async {
        // Arrange
        const email = 'test@example.com';
        const password = 'password123';

        when(mockFirebaseAuth.createUserWithEmailAndPassword(
          email: email,
          password: password,
        )).thenThrow(FirebaseAuthException(
          code: 'too-many-requests',
          message: 'Too many requests',
        ));

        // Act & Assert
        expect(
          () => repository.signUp(email, password),
          throwsA(isA<AuthFailure>()),
        );
      });
    });
  });
}
