import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hatimcleany/services/index.dart';

// Events
abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object> get props => [];
}

class AuthSignUpEvent extends AuthEvent {
  final String email;
  final String password;
  final String name;

  const AuthSignUpEvent({
    required this.email,
    required this.password,
    required this.name,
  });

  @override
  List<Object> get props => [email, password, name];
}

class AuthSignInEvent extends AuthEvent {
  final String email;
  final String password;

  const AuthSignInEvent({required this.email, required this.password});

  @override
  List<Object> get props => [email, password];
}

class AuthSignOutEvent extends AuthEvent {
  const AuthSignOutEvent();
}

class AuthCheckStatusEvent extends AuthEvent {
  const AuthCheckStatusEvent();
}

// States
abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object> get props => [];
}

class AuthInitial extends AuthState {
  const AuthInitial();
}

class AuthLoading extends AuthState {
  const AuthLoading();
}

class AuthAuthenticated extends AuthState {
  final String userId;
  final String email;

  const AuthAuthenticated({required this.userId, required this.email});

  @override
  List<Object> get props => [userId, email];
}

class AuthUnauthenticated extends AuthState {
  const AuthUnauthenticated();
}

class AuthError extends AuthState {
  final String message;

  const AuthError({required this.message});

  @override
  List<Object> get props => [message];
}

// BLoC
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final SupabaseService supabaseService;

  AuthBloc({required this.supabaseService}) : super(const AuthInitial()) {
    on<AuthSignUpEvent>(_onSignUp);
    on<AuthSignInEvent>(_onSignIn);
    on<AuthSignOutEvent>(_onSignOut);
    on<AuthCheckStatusEvent>(_onCheckStatus);
  }

  Future<void> _onSignUp(AuthSignUpEvent event, Emitter<AuthState> emit) async {
    emit(const AuthLoading());
    try {
      final response = await supabaseService.signUp(event.email, event.password);
      if (response.user != null) {
        // Create user profile with name and email
        try {
          await supabaseService.createUserProfile(
            userId: response.user!.id,
            name: event.name,
            email: event.email,
          );
        } catch (e) {
          // Profile creation failed but user is signed up, continue anyway
          print('Profile creation error: $e');
        }
        emit(AuthAuthenticated(
          userId: response.user!.id,
          email: response.user!.email ?? '',
        ));
      } else {
        emit(const AuthError(message: 'Sign up failed'));
      }
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }

  Future<void> _onSignIn(AuthSignInEvent event, Emitter<AuthState> emit) async {
    emit(const AuthLoading());
    try {
      final response = await supabaseService.signIn(event.email, event.password);
      if (response.user != null) {
        emit(AuthAuthenticated(
          userId: response.user!.id,
          email: response.user!.email ?? '',
        ));
      } else {
        emit(const AuthError(message: 'Sign in failed'));
      }
    } catch (e) {
      final errorMsg = e.toString().toLowerCase();
      if (errorMsg.contains('invalid login credentials') ||
          errorMsg.contains('invalid email or password') ||
          errorMsg.contains('invalid credentials')) {
        emit(const AuthError(message: 'Incorrect email or password.'));
      } else {
        emit(const AuthError(message: 'Sign in failed. Please try again.'));
      }
    }
  }

  Future<void> _onSignOut(AuthSignOutEvent event, Emitter<AuthState> emit) async {
    emit(const AuthLoading());
    try {
      await supabaseService.signOut();
      emit(const AuthUnauthenticated());
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }

  Future<void> _onCheckStatus(AuthCheckStatusEvent event, Emitter<AuthState> emit) async {
    try {
      if (supabaseService.isLoggedIn()) {
        final user = supabaseService.getCurrentUser();
        if (user != null) {
          emit(AuthAuthenticated(
            userId: user.id,
            email: user.email ?? '',
          ));
        }
      } else {
        emit(const AuthUnauthenticated());
      }
    } catch (e) {
      emit(const AuthUnauthenticated());
    }
  }
}
