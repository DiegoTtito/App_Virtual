import 'package:app_vcr/features/dashboard/domain/entities/preference_entity.dart';
import 'package:app_vcr/features/dashboard/infrastructure/repositories/preference_repository_impl.dart';
import 'package:app_vcr/features/shared/infrastructure/errors/custom_error.dart';
import 'package:app_vcr/features/shared/infrastructure/services/key_value_storage_service.dart';
import 'package:app_vcr/features/shared/infrastructure/services/key_value_storage_service_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final preferencesProvider =
    StateNotifierProvider<PreferencesNotifier, PreferencesState>(
  (ref) {
    final keyValueStorageService = KeyValueStorageServiceImpl();
    final preferenceRepository = PreferenceRepositoryImpl();
    return PreferencesNotifier(
        keyValueStorageService: keyValueStorageService,
        preferenceRepository: preferenceRepository);
  },
);

class PreferencesNotifier extends StateNotifier<PreferencesState> {
  final KeyValueStorageService keyValueStorageService;
  final PreferenceRepositoryImpl preferenceRepository;
  PreferencesNotifier({
    required this.keyValueStorageService,
    required this.preferenceRepository,
  }) : super(PreferencesState());

  Future<void> getCategoryList() async {
    try {
      // Obtiene el token del almacenamiento
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) return logout("Token no encontrado.");

      state = state.copyWith(isLoadingCategories: true);
      final categories = await preferenceRepository.getCategories(token);

      state = state.copyWith(
        categoryList: categories,
        isLoadingCategories: false,
        errorMessage: "",
      );
    } on CustomError catch (e) {
      logout(e.message);
    } catch (e) {
      logout("Error no controlado");
    }
  }

  Future<void> getPreferences() async {
    try {
      // Obtiene el token del almacenamiento
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) return logout("Token no encontrado.");

      state = state.copyWith(isLoadingPreferences: true);
      final preferences = await preferenceRepository.getPreferences(token);

      state = state.copyWith(
        myPreferences: preferences,
        isLoadingPreferences: false,
        errorMessage: "",
      );
    } on CustomError catch (e) {
      logout(e.message);
    } catch (e) {
      logout("Error no controlado");
    }
  }

  //category is in preferences

  bool isCategoryInPreferences(int categoryId) {
    return state.myPreferences
        .any((element) => element.categoriesId == categoryId);
  }

  Future<void> logout([String? errorMessage]) async {
    try {
      state = PreferencesState(
        categoryList: [],
        myPreferences: [],
        isLoadingCategories: false,
        isLoadingPreferences: false,
        errorMessage: errorMessage ?? "",
      );
    } catch (e) {
      throw Exception();
    }
  }
}

class PreferencesState {
  final List<PreferenceEntity> categoryList;
  final List<PreferenceEntity> myPreferences;
  final bool isLoadingCategories;
  final bool isLoadingPreferences;
  final String errorMessage;

  PreferencesState({
    this.categoryList = const [],
    this.myPreferences = const [],
    this.isLoadingCategories = false,
    this.isLoadingPreferences = false,
    this.errorMessage = "",
  });

  PreferencesState copyWith({
    List<PreferenceEntity>? categoryList,
    List<PreferenceEntity>? myPreferences,
    bool? isLoadingCategories,
    bool? isLoadingPreferences,
    String? errorMessage,
  }) {
    return PreferencesState(
      categoryList: categoryList ?? this.categoryList,
      myPreferences: myPreferences ?? this.myPreferences,
      isLoadingCategories: isLoadingCategories ?? this.isLoadingCategories,
      isLoadingPreferences: isLoadingPreferences ?? this.isLoadingPreferences,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
