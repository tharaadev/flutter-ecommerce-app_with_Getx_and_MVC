import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:http_task/core/route/app_route.dart';
import 'package:http_task/core/class/status_class.dart';
import 'package:http_task/core/services/acount_local_data_source.dart';
import 'package:http_task/core/services/auth_services.dart';

import 'package:flutter/material.dart';
import 'package:http_task/core/services/connectivety_servicses.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'dart:async';

import 'package:http_task/core/helper_function/check_internet.dart';

class RegisterController extends GetxController {
  RegisterController(
    this._authService,
    this._localDataSource,
    this._connectivityService,
  );

  final AuthService _authService;
  final AccountLocalDataSource _localDataSource;
  final ConnectivityService _connectivityService;
  Timer? _draftDebounce;

  bool _isRestoringDraft = false;
  bool _saveAgain = false;
  // Form Key
  final formKey = GlobalKey<FormState>();

  // Text Controllers
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final commercialNameController = TextEditingController();
  final commercialAccountController = TextEditingController();

  // State
  StatusClasses status = StatusClasses.intial;

  String? errorMessage;
  String? storeLicensePath;

  bool isDraftLoading = false;
  bool isSavingDraft = false;

  int? draftId;
  final ImagePicker _imagePicker = ImagePicker();

  bool isPickingImage = false;
  Worker? _connectivityWorker;
  @override
  void onInit() {
    super.onInit();
    _initializeController();
  }

  Future<void> _initializeController() async {
    await loadDraft();

    _attachDraftListeners();

    _connectivityWorker = ever(_connectivityService.hasNetworkConnection, (
      connected,
    ) {
      if (!connected) {
        saveDraft();
      }
    });
  }

  @override
  void onClose() {
    _draftDebounce?.cancel();

    _connectivityWorker?.dispose();

    nameController.removeListener(_onFormChanged);
    emailController.removeListener(_onFormChanged);
    commercialNameController.removeListener(_onFormChanged);
    commercialAccountController.removeListener(_onFormChanged);

    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    commercialNameController.dispose();
    commercialAccountController.dispose();

    super.onClose();
  }

  void _attachDraftListeners() {
    nameController.addListener(_onFormChanged);
    emailController.addListener(_onFormChanged);
    commercialNameController.addListener(_onFormChanged);
    commercialAccountController.addListener(_onFormChanged);
  }

  void _onFormChanged() {
    if (_isRestoringDraft) return;

    _draftDebounce?.cancel();

    _draftDebounce = Timer(
      const Duration(milliseconds: 700),
      _saveDraftIfOffline,
    );
  }

  Future<void> _saveDraftIfOffline() async {
    try {
      final hasInternet =
          _connectivityService.hasNetworkConnection.value &&
          await checkInternet() == true;

      if (!hasInternet) {
        await saveDraft();
      }
    } catch (e) {
      debugPrint('Auto save error: $e');
    }
  }

  // Load saved account data from SQLite
  Future<void> loadDraft() async {
    if (isDraftLoading) return;

    isDraftLoading = true;
    _isRestoringDraft = true;
    update();

    try {
      final draft = await _localDataSource.getDraft();

      if (draft == null) return;

      draftId = draft['id'] as int?;

      nameController.text = draft['name'] as String? ?? '';
      emailController.text = draft['email'] as String? ?? '';

      commercialNameController.text = draft['commercial_name'] as String? ?? '';

      commercialAccountController.text =
          draft['commercial_account'] as String? ?? '';

      storeLicensePath = draft['store_license_path'] as String?;
    } catch (e) {
      debugPrint('Load draft error: $e');
    } finally {
      _isRestoringDraft = false;
      isDraftLoading = false;
      update();
    }
  }

  // Save or update account data locally
  Future<void> saveDraft({bool showMessage = false}) async {
    if (_isRestoringDraft) return;

    final hasData =
        nameController.text.trim().isNotEmpty ||
        emailController.text.trim().isNotEmpty ||
        commercialNameController.text.trim().isNotEmpty ||
        commercialAccountController.text.trim().isNotEmpty ||
        storeLicensePath != null;

    if (!hasData) return;

    if (isSavingDraft) {
      _saveAgain = true;
      return;
    }

    isSavingDraft = true;
    update();

    try {
      do {
        _saveAgain = false;

        draftId = await _localDataSource.saveDraft(
          name: nameController.text,
          email: emailController.text,
          commercialName: commercialNameController.text,
          commercialAccount: commercialAccountController.text,
          storeLicensePath: storeLicensePath,
        );
      } while (_saveAgain);

      if (showMessage) {
        Get.snackbar('تم الحفظ', 'تم حفظ بياناتك على الجهاز');
      }
    } catch (e) {
      debugPrint('Save draft error: $e');

      if (showMessage) {
        Get.snackbar('خطأ', 'تعذر حفظ البيانات محلياً');
      }
    } finally {
      isSavingDraft = false;
      update();
    }
  }

  // Register account using Firebase Authentication

  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    if (status == StatusClasses.isLoading) return;

    status = StatusClasses.isLoading;
    errorMessage = null;
    update();

    try {
      final hasInternet =
          _connectivityService.hasNetworkConnection.value &&
          await checkInternet() == true;

      // Offline registration: save a local draft.
      if (!hasInternet) {
        await saveDraft();

        status = StatusClasses.intial;
        update();

        Get.snackbar(
          'لا يوجد اتصال بالإنترنت',
          'تم حفظ بيانات التسجيل على جهازك. أدخلي كلمة المرور عند استكمال التسجيل.',
        );

        return;
      }

      // Online registration: Firebase.
      await _authService.register(
        name: name.trim(),
        email: email.trim(),
        password: password,
      );

      status = StatusClasses.success;
      update();

      await _clearDraftSafely();

      Get.snackbar('تم إنشاء الحساب', 'تم إنشاء حسابك بنجاح');

      Get.offAllNamed(AppRoute.home);
    } on FirebaseAuthException catch (e) {
      if (e.code == 'network-request-failed') {
        await saveDraft();

        status = StatusClasses.intial;
        update();

        Get.snackbar('انقطع الاتصال', 'تم حفظ بيانات التسجيل محلياً');

        return;
      }

      errorMessage = _mapFirebaseError(e.code);

      status = StatusClasses.getAnotherError(message: errorMessage);

      update();

      Get.snackbar('فشل التسجيل', errorMessage!);
    } catch (e) {
      debugPrint('Register error: $e');

      errorMessage = 'حدث خطأ غير متوقع، حاولي مرة أخرى';

      status = StatusClasses.getAnotherError(message: errorMessage);

      update();

      Get.snackbar('فشل التسجيل', errorMessage!);
    }
  }

  Future<void> _clearDraftSafely() async {
    if (draftId == null) return;

    try {
      await _localDataSource.deleteDraft(draftId!);
      draftId = null;
    } catch (e) {
      // Registration already succeeded.
      // A local cleanup failure must not mark registration as failed.
      debugPrint('Delete draft error: $e');
    }
  }

  String _mapFirebaseError(String code) {
    switch (code) {
      case 'email-already-in-use':
        return 'هذا البريد الإلكتروني مسجل مسبقاً';

      case 'invalid-email':
        return 'البريد الإلكتروني غير صالح';

      case 'weak-password':
        return 'كلمة المرور ضعيفة';

      case 'operation-not-allowed':
        return 'طريقة التسجيل غير مفعّلة في Firebase';

      case 'network-request-failed':
        return 'تحققي من اتصال الإنترنت';

      case 'too-many-requests':
        return 'محاولات كثيرة، حاولي لاحقاً';

      default:
        return 'تعذر إنشاء الحساب، حاولي مرة أخرى';
    }
  }

  Future<void> pickStoreLicense(ImageSource source) async {
    if (isPickingImage) return;

    isPickingImage = true;
    update();

    try {
      final XFile? image = await _imagePicker.pickImage(
        source: source,
        imageQuality: 85,
      );

      if (image == null) return;

      // Get permanent application directory
      final directory = await getApplicationDocumentsDirectory();

      final licenseDirectory = Directory(
        path.join(directory.path, 'store_licenses'),
      );

      if (!await licenseDirectory.exists()) {
        await licenseDirectory.create(recursive: true);
      }

      // Copy image to permanent storage
      final extension = path.extension(image.path);

      final fileName =
          'license_${DateTime.now().microsecondsSinceEpoch}$extension';

      final savedImage = await File(
        image.path,
      ).copy(path.join(licenseDirectory.path, fileName));

      // Update controller state
      storeLicensePath = savedImage.path;
      _onFormChanged();
      update();
    } catch (e) {
      debugPrint('Pick license error: $e');

      Get.snackbar('Error', 'Could not select the license image');
    } finally {
      isPickingImage = false;
      update();
    }
  }
}
