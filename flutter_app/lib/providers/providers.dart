import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';
import '../models/models.dart';

// API configuration
const String apiBaseUrl = 'http://localhost:5000/api';

// Shared Preferences Keys
const String tokenKey = 'auth_token';
const String userKey = 'user_data';
const String selectedCompanyKey = 'selected_company';
const String selectedFinancialYearKey = 'selected_financial_year';
const String demoModeKey = 'demo_mode';

// Shared preferences provider
final sharedPreferencesProvider = FutureProvider<SharedPreferences>((ref) async {
  return await SharedPreferences.getInstance();
});

// Dio instance provider
final dioProvider = Provider((ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: apiBaseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );
  return dio;
});

// Demo Mode Provider (defaults to true for zero-config runnability)
final demoModeProvider = StateProvider<bool>((ref) {
  final prefsAsync = ref.watch(sharedPreferencesProvider);
  return prefsAsync.when(
    data: (prefs) => prefs.getBool(demoModeKey) ?? true,
    loading: () => true,
    error: (_, __) => true,
  );
});

// Authentication State
class AuthState {
  final bool isAuthenticated;
  final User? user;
  final String? token;
  final List<UserCompany>? companies;
  final bool isLoading;
  final String? error;

  AuthState({
    this.isAuthenticated = false,
    this.user,
    this.token,
    this.companies,
    this.isLoading = false,
    this.error,
  });

  AuthState copyWith({
    bool? isAuthenticated,
    User? user,
    String? token,
    List<UserCompany>? companies,
    bool? isLoading,
    String? error,
  }) {
    return AuthState(
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      user: user ?? this.user,
      token: token ?? this.token,
      companies: companies ?? this.companies,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

// Auth State Notifier
class AuthNotifier extends StateNotifier<AuthState> {
  final Dio dio;
  final SharedPreferences? prefs;
  final Ref ref;

  AuthNotifier(this.dio, this.prefs, this.ref) : super(AuthState()) {
    _checkAuthStatus();
  }

  Future<void> _checkAuthStatus() async {
    if (prefs == null) return;
    final token = prefs!.getString(tokenKey);
    if (token != null) {
      final userId = prefs!.getInt('user_id');
      final userName = prefs!.getString('user_name');
      final userEmail = prefs!.getString('user_email');
      if (userId != null && userName != null && userEmail != null) {
        final user = User(
          id: userId,
          name: userName,
          email: userEmail,
          createdAt: DateTime.now(),
        );
        state = state.copyWith(
          isAuthenticated: true,
          token: token,
          user: user,
        );
      }
    }
  }

  Future<void> register(String name, String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    final isDemo = ref.read(demoModeProvider);

    if (isDemo) {
      await Future.delayed(const Duration(milliseconds: 500));
      final mockUser = User(
        id: 1,
        name: name,
        email: email,
        createdAt: DateTime.now(),
      );
      final mockCompanies = [
        UserCompany(userCompanyId: 1, companyId: 1, companyName: 'SOFT ACCOUNT SERVICES', division: 'TRADERS', financialYear: '2025-2026'),
        UserCompany(userCompanyId: 2, companyId: 2, companyName: 'SOFT ACCOUNT SYSTEM', division: 'TRADERS', financialYear: '2025-2026'),
        UserCompany(userCompanyId: 3, companyId: 3, companyName: 'THOMAS SOFTWARE SOLUTIONS PVT LTD', division: 'TRADERS', financialYear: '2025-2026'),
      ];

      if (prefs != null) {
        await prefs!.setString(tokenKey, 'demo_token_123');
        await prefs!.setInt('user_id', mockUser.id);
        await prefs!.setString('user_name', mockUser.name);
        await prefs!.setString('user_email', mockUser.email);
      }

      state = state.copyWith(
        isAuthenticated: true,
        token: 'demo_token_123',
        user: mockUser,
        companies: mockCompanies,
        isLoading: false,
      );
      return;
    }

    try {
      final response = await dio.post(
        '/auth/register',
        data: {
          'name': name,
          'email': email,
          'password': password,
        },
      );

      final authResponse = AuthResponse.fromJson(response.data);
      
      if (prefs != null) {
        await prefs!.setString(tokenKey, authResponse.token);
        await prefs!.setInt('user_id', authResponse.user.id);
        await prefs!.setString('user_name', authResponse.user.name);
        await prefs!.setString('user_email', authResponse.user.email);
      }

      dio.options.headers['Authorization'] = 'Bearer ${authResponse.token}';

      state = state.copyWith(
        isAuthenticated: true,
        token: authResponse.token,
        user: authResponse.user,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<void> login(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    final isDemo = ref.read(demoModeProvider);

    if (isDemo) {
      await Future.delayed(const Duration(milliseconds: 500));
      final mockUser = User(
        id: 1,
        name: 'John Doe',
        email: email.isEmpty ? 'john@example.com' : email,
        createdAt: DateTime.now(),
      );
      final mockCompanies = [
        UserCompany(userCompanyId: 1, companyId: 1, companyName: 'SOFT ACCOUNT SERVICES', division: 'TRADERS', financialYear: '2025-2026'),
        UserCompany(userCompanyId: 2, companyId: 2, companyName: 'SOFT ACCOUNT SYSTEM', division: 'TRADERS', financialYear: '2025-2026'),
        UserCompany(userCompanyId: 3, companyId: 3, companyName: 'THOMAS SOFTWARE SOLUTIONS PVT LTD', division: 'TRADERS', financialYear: '2025-2026'),
      ];

      if (prefs != null) {
        await prefs!.setString(tokenKey, 'demo_token_123');
        await prefs!.setInt('user_id', mockUser.id);
        await prefs!.setString('user_name', mockUser.name);
        await prefs!.setString('user_email', mockUser.email);
      }

      state = state.copyWith(
        isAuthenticated: true,
        token: 'demo_token_123',
        user: mockUser,
        companies: mockCompanies,
        isLoading: false,
      );
      return;
    }

    try {
      final response = await dio.post(
        '/auth/login',
        data: {
          'email': email,
          'password': password,
        },
      );

      final authResponse = AuthResponse.fromJson(response.data);
      
      if (prefs != null) {
        await prefs!.setString(tokenKey, authResponse.token);
        await prefs!.setInt('user_id', authResponse.user.id);
        await prefs!.setString('user_name', authResponse.user.name);
        await prefs!.setString('user_email', authResponse.user.email);
      }

      dio.options.headers['Authorization'] = 'Bearer ${authResponse.token}';

      state = state.copyWith(
        isAuthenticated: true,
        token: authResponse.token,
        user: authResponse.user,
        companies: authResponse.companies ?? [],
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<void> logout() async {
    if (prefs != null) {
      await prefs!.remove(tokenKey);
      await prefs!.remove('user_id');
      await prefs!.remove('user_name');
      await prefs!.remove('user_email');
      await prefs!.remove(selectedCompanyKey);
      await prefs!.remove(selectedFinancialYearKey);
    }
    
    dio.options.headers.remove('Authorization');
    state = AuthState();
  }
}

// Auth provider factory
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final dio = ref.watch(dioProvider);
  final prefsAsync = ref.watch(sharedPreferencesProvider);
  
  return prefsAsync.when(
    data: (prefs) => AuthNotifier(dio, prefs, ref),
    loading: () => AuthNotifier(dio, null, ref),
    error: (_, __) => AuthNotifier(dio, null, ref),
  );
});

// Company selection state
class CompanySelectionState {
  final List<Company> allCompanies;
  final Company? selectedCompany;
  final String selectedFinancialYear;
  final bool isLoading;
  final String? error;

  CompanySelectionState({
    this.allCompanies = const [],
    this.selectedCompany,
    this.selectedFinancialYear = '2025-2026',
    this.isLoading = false,
    this.error,
  });

  CompanySelectionState copyWith({
    List<Company>? allCompanies,
    Company? selectedCompany,
    String? selectedFinancialYear,
    bool? isLoading,
    String? error,
  }) {
    return CompanySelectionState(
      allCompanies: allCompanies ?? this.allCompanies,
      selectedCompany: selectedCompany ?? this.selectedCompany,
      selectedFinancialYear: selectedFinancialYear ?? this.selectedFinancialYear,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

// Company Selection Notifier
class CompanySelectionNotifier extends StateNotifier<CompanySelectionState> {
  final Dio dio;
  final SharedPreferences? prefs;
  final Ref ref;

  CompanySelectionNotifier(this.dio, this.prefs, this.ref) : super(CompanySelectionState()) {
    _loadCompanies();
  }

  Future<void> _loadCompanies() async {
    state = state.copyWith(isLoading: true, error: null);
    final isDemo = ref.read(demoModeProvider);

    if (isDemo) {
      await Future.delayed(const Duration(milliseconds: 300));
      final companies = [
        Company(id: 1, name: 'SOFT ACCOUNT SERVICES', division: 'TRADERS'),
        Company(id: 2, name: 'SOFT ACCOUNT SYSTEM', division: 'TRADERS'),
        Company(id: 3, name: 'THOMAS SOFTWARE SOLUTIONS PVT LTD', division: 'TRADERS'),
      ];
      state = state.copyWith(
        allCompanies: companies,
        isLoading: false,
      );
      return;
    }

    try {
      final response = await dio.get('/companies');
      final companies = (response.data as List)
          .map((c) => Company.fromJson(c))
          .toList();
      
      state = state.copyWith(
        allCompanies: companies,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  void selectCompany(Company company) {
    state = state.copyWith(selectedCompany: company);
  }

  void selectFinancialYear(String year) {
    state = state.copyWith(selectedFinancialYear: year);
  }

  Future<bool> confirmSelection(int userId) async {
    if (state.selectedCompany == null || prefs == null) return false;
    final isDemo = ref.read(demoModeProvider);

    if (isDemo) {
      await prefs!.setInt(selectedCompanyKey, state.selectedCompany!.id);
      await prefs!.setString(selectedFinancialYearKey, state.selectedFinancialYear);
      return true;
    }
    
    try {
      await dio.post(
        '/companies/select',
        data: {
          'userId': userId,
          'companyId': state.selectedCompany!.id,
          'financialYear': state.selectedFinancialYear,
        },
      );

      // Save selection
      await prefs!.setInt(
        selectedCompanyKey,
        state.selectedCompany!.id,
      );
      await prefs!.setString(
        selectedFinancialYearKey,
        state.selectedFinancialYear,
      );

      return true;
    } catch (e) {
      state = state.copyWith(error: e.toString());
      return false;
    }
  }
}

// Company selection provider
final companySelectionProvider = StateNotifierProvider<CompanySelectionNotifier, CompanySelectionState>((ref) {
  final dio = ref.watch(dioProvider);
  final prefsAsync = ref.watch(sharedPreferencesProvider);
  
  return prefsAsync.when(
    data: (prefs) => CompanySelectionNotifier(dio, prefs, ref),
    loading: () => CompanySelectionNotifier(dio, null, ref),
    error: (_, __) => CompanySelectionNotifier(dio, null, ref),
  );
});

// Dashboard Stats State
class DashboardState {
  final Stats? stats;
  final bool isLoading;
  final String? error;

  DashboardState({
    this.stats,
    this.isLoading = false,
    this.error,
  });

  DashboardState copyWith({
    Stats? stats,
    bool? isLoading,
    String? error,
  }) {
    return DashboardState(
      stats: stats ?? this.stats,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

// Dashboard Stats Notifier
class DashboardNotifier extends StateNotifier<DashboardState> {
  final Dio dio;
  final SharedPreferences? prefs;
  final Ref ref;

  DashboardNotifier(this.dio, this.prefs, this.ref) : super(DashboardState()) {
    _loadStats();
  }

  Future<void> _loadStats() async {
    state = state.copyWith(isLoading: true, error: null);
    final isDemo = ref.read(demoModeProvider);

    try {
      if (prefs == null) throw Exception('SharedPreferences not initialized');
      
      final userId = prefs!.getInt('user_id') ?? 1;
      final companyId = prefs!.getInt(selectedCompanyKey) ?? 1;
      final financialYear = prefs!.getString(selectedFinancialYearKey) ?? '2025-2026';

      if (isDemo) {
        await Future.delayed(const Duration(milliseconds: 400));
        final stats = Stats(
          id: 1,
          userId: userId,
          companyId: companyId,
          financialYear: financialYear,
          totalSales: 450000.0,
          totalPurchase: 250000.0,
          totalExpenses: 80000.0,
          profit: 120000.0,
        );
        state = state.copyWith(
          stats: stats,
          isLoading: false,
        );
        return;
      }

      final response = await dio.get(
        '/companies/$companyId/stats/$userId/$financialYear',
      );
      
      final stats = Stats.fromJson(response.data);
      
      state = state.copyWith(
        stats: stats,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<void> refresh() => _loadStats();
}

// Dashboard provider
final dashboardProvider = StateNotifierProvider<DashboardNotifier, DashboardState>((ref) {
  final dio = ref.watch(dioProvider);
  final prefsAsync = ref.watch(sharedPreferencesProvider);
  
  return prefsAsync.when(
    data: (prefs) => DashboardNotifier(dio, prefs, ref),
    loading: () => DashboardNotifier(dio, null, ref),
    error: (_, __) => DashboardNotifier(dio, null, ref),
  );
});
