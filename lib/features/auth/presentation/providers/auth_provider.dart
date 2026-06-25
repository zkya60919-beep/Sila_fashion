import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../services/mock_data_service.dart';
import '../../../../services/firebase_service.dart';
import '../../../../shared/models/user_model.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('Override in main.dart');
});

final mockDataProvider = Provider<MockDataService>((ref) {
  return MockDataService.instance;
});

final firebaseServiceProvider = Provider<AppFirebaseService>((ref) {
  return AppFirebaseService.instance;
});

class AuthState {
  final bool isLoading;
  final String? error;
  final UserModel? user;
  final bool isSuccess;

  const AuthState({this.isLoading = false, this.error, this.user, this.isSuccess = false});

  AuthState copyWith({bool? isLoading, String? error, UserModel? user, bool? isSuccess}) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      error: error,
      user: user ?? this.user,
      isSuccess: isSuccess ?? this.isSuccess,
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  final MockDataService _mock;
  final AppFirebaseService _firebase;
  final SharedPreferences _prefs;

  AuthNotifier(this._mock, this._firebase, this._prefs)
      : super(AuthState(user: _firebase.currentUser ?? _mock.currentUser, isSuccess: (_firebase.currentUser ?? _mock.currentUser) != null));

  Future<void> login(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final user = await _firebase.signIn(email, password);
      _mock.restoreSession(email);
      _prefs.setString('saved_email', email);
      state = state.copyWith(isLoading: false, user: user, isSuccess: true);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> register(String email, String password, String fullName) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final user = await _firebase.signUp(email, password, fullName);
      _mock.restoreSession(email);
      _prefs.setString('saved_email', email);
      state = state.copyWith(isLoading: false, user: user, isSuccess: true);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> logout() async {
    await _firebase.signOut();
    _prefs.remove('saved_email');
    _mock.logout();
    state = const AuthState();
  }

  void forgotPassword(String email) {
    state = state.copyWith(isSuccess: true);
  }

  Future<void> updateUser({String? fullName, String? phoneNumber, String? address}) async {
    await _firebase.updateUser(fullName: fullName, phoneNumber: phoneNumber, address: address);
    _mock.updateUser(fullName: fullName, phoneNumber: phoneNumber, address: address);
    state = state.copyWith(user: _firebase.currentUser);
  }

  void resetState() {
    state = const AuthState();
  }
}

final authNotifierProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(
    ref.read(mockDataProvider),
    ref.read(firebaseServiceProvider),
    ref.read(sharedPreferencesProvider),
  );
});

final currentUserProvider = Provider<UserModel?>((ref) {
  return ref.watch(mockDataProvider).currentUser;
});
