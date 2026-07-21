import 'dart:async';
import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:record/record.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import '../../../app/app.locator.dart';
import '../../../app/app.router.dart';
import '../../../models/product.dart';
import '../../../models/sale_draft.dart';
import '../../../repositories/payment_repository.dart';
import '../../../repositories/product_repository.dart';
import '../../../repositories/sale_repository.dart';
import '../../../services/sale_parsing_service.dart';
import '../../../services/voice_transcription_service.dart';

class HomeViewModel extends BaseViewModel {
  final NavigationService _navigationService = locator<NavigationService>();
  final VoiceTranscriptionService _transcriptionService =
      locator<VoiceTranscriptionService>();
  final SaleParsingService _saleParsingService = locator<SaleParsingService>();
  final PaymentRepository _paymentRepository = locator<PaymentRepository>();
  final ProductRepository _productRepository = locator<ProductRepository>();
  final SaleRepository _saleRepository = locator<SaleRepository>();

  final AudioRecorder _audioRecorder = AudioRecorder();
  Timer? _recordingTimer;

  StreamSubscription<List<Product>>? _productsSubscription;
  StreamSubscription? _salesSubscription;

  static const int _maxRecordingSeconds = 20;

  int _currentIndex = 0;
  int get currentIndex => _currentIndex;

  bool _isRecording = false;
  bool get isRecording => _isRecording;

  bool _isProcessing = false;
  bool get isProcessing => _isProcessing;

  String _loadingLabel = 'Tap to Log Sale';
  String get loadingLabel => _loadingLabel;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  bool _showSettingsButton = false;
  bool get showSettingsButton => _showSettingsButton;

  String? _recordingPath;

  String _accountNumber = '4195 4769 21';
  String get accountNumber => _accountNumber;

  double _todaySales = 0.0;
  double get todaySales => _todaySales;

  double _totalDebt = 0.0;
  double get totalDebt => _totalDebt;

  int _lowStockCount = 0;
  int get lowStockCount => _lowStockCount;

  bool _filterLowStockOnInventory = false;
  bool get filterLowStockOnInventory => _filterLowStockOnInventory;

  void init() {
    _loadAccountDetails();
    _subscribeToStreams();
  }

  Future<void> refreshDashboard() async {
    await _loadAccountDetails();
    _subscribeToStreams();
    await Future.delayed(const Duration(milliseconds: 500));
  }

  void _subscribeToStreams() {
    _productsSubscription?.cancel();
    _productsSubscription = _productRepository.productsStream().listen((products) {
      _lowStockCount = products.where((p) => p.stockQuantity <= p.lowStockThreshold).length;
      notifyListeners();
    });

    _salesSubscription?.cancel();
    _salesSubscription = _saleRepository.salesStream().listen((sales) {
      final now = DateTime.now();
      final todaySalesList = sales.where((s) =>
          s.createdAt.year == now.year &&
          s.createdAt.month == now.month &&
          s.createdAt.day == now.day).toList();
      _todaySales = todaySalesList.fold(0.0, (sum, s) => sum + s.totalAmount);
      _totalDebt = todaySalesList
          .where((s) => !s.isPaid)
          .fold(0.0, (sum, s) => sum + s.totalAmount);
      notifyListeners();
    });
  }

  Future<void> _loadAccountDetails() async {
    try {
      final details = await _paymentRepository.getShopAccountDetails();
      final raw = details.accountNumber;
      if (raw.length == 10) {
        _accountNumber =
            '${raw.substring(0, 4)} ${raw.substring(4, 7)} ${raw.substring(7)}';
      } else {
        _accountNumber = raw;
      }

      final payments = await _paymentRepository.getIncomingPayments();
      final paymentsTotal = payments.fold(0.0, (sum, p) => sum + p.amount);
      if (_todaySales < paymentsTotal) {
        _todaySales = paymentsTotal;
      }

      notifyListeners();
    } catch (e) {
      print('[HomeViewModel] _loadAccountDetails error: $e');
    }
  }

  void setIndex(int index) {
    _currentIndex = index;
    notifyListeners();
  }

  void navigateToLowStockInventory() {
    _filterLowStockOnInventory = true;
    _currentIndex = 1;
    notifyListeners();
  }

  Future<void> toggleRecording() async {
    if (_isRecording) {
      await _stopRecordingAndProcess();
    } else {
      _clearError();
      await _startRecording();
    }
  }

  void retryRecording() {
    _clearError();
    notifyListeners();
  }

  Future<void> openMicSettings() async {
    await openAppSettings();
  }

  void _clearError() {
    _errorMessage = null;
    _showSettingsButton = false;
  }

  Future<void> _startRecording() async {
    final status = await Permission.microphone.status;

    if (status.isPermanentlyDenied) {
      _errorMessage =
          'Microphone access was permanently denied. Please enable it in Settings.';
      _showSettingsButton = true;
      notifyListeners();
      return;
    }

    if (!status.isGranted) {
      final result = await Permission.microphone.request();

      if (result.isPermanentlyDenied) {
        _errorMessage =
            'Microphone access was permanently denied. Please enable it in Settings.';
        _showSettingsButton = true;
        notifyListeners();
        return;
      }

      if (!result.isGranted) {
        _errorMessage =
            'Microphone access is needed to log sales by voice — please allow it when prompted.';
        _showSettingsButton = false;
        notifyListeners();
        return;
      }
    }

    try {
      final tempDir = Directory.systemTemp;
      _recordingPath =
          '${tempDir.path}/sale_audio_${DateTime.now().millisecondsSinceEpoch}.m4a';

      await _audioRecorder.start(
        const RecordConfig(encoder: AudioEncoder.aacLc),
        path: _recordingPath!,
      );

      _isRecording = true;
      _loadingLabel = 'Listening...';
      notifyListeners();

      _recordingTimer = Timer(
        const Duration(seconds: _maxRecordingSeconds),
        () {
          if (_isRecording) {
            _stopRecordingAndProcess();
          }
        },
      );
    } catch (e) {
      _errorMessage = 'Could not start audio recorder. Please try again.';
      _isRecording = false;
      notifyListeners();
    }
  }

  Future<void> _stopRecordingAndProcess() async {
    _recordingTimer?.cancel();
    _recordingTimer = null;

    _isRecording = false;
    _isProcessing = true;
    _loadingLabel = 'Understanding...';
    notifyListeners();

    try {
      final path = await _audioRecorder.stop();
      final resolvedPath = path ?? _recordingPath ?? '';
      final audioFile = File(resolvedPath);

      if (!audioFile.existsSync() || audioFile.lengthSync() == 0) {
        _setError('No audio captured. Tap the mic and speak clearly.');
        return;
      }

      final transcript = await _transcriptionService.transcribeAudio(audioFile);

      if (transcript.trim().isEmpty) {
        _setError(
          'Could not understand the audio. Please speak more clearly and try again.',
        );
        return;
      }

      final draft = await _saleParsingService.parseSaleFromText(transcript);

      _isProcessing = false;
      _loadingLabel = 'Tap to Log Sale';
      notifyListeners();

      _navigationService.navigateToConfirmSaleView(draft: draft);
    } catch (e) {
      final errStr = e.toString().toLowerCase();
      if (errStr.contains('500') || errStr.contains('internal server error') || errStr.contains('service unavailable')) {
        _setError('Voice service is temporarily busy. Please try again in a moment or log sale manually.');
      } else if (errStr.contains('network') || errStr.contains('socketexception') || errStr.contains('timeout')) {
        _setError('Network connection error. Please check your internet and try again.');
      } else if (errStr.contains('empty') || errStr.contains('no audio')) {
        _setError('Could not hear anything clearly. Please tap the mic and try again.');
      } else {
        _setError('Could not process voice recording. Please try again or log details manually.');
      }
    }
  }

  void _setError(String message) {
    _isProcessing = false;
    _isRecording = false;
    _loadingLabel = 'Tap to Log Sale';
    _errorMessage = message;
    notifyListeners();
  }

  void navigateToPayments() {
    _navigationService.navigateToPaymentsView();
  }

  Future<void> confirmLogout() async {
    await FirebaseAuth.instance.signOut();
    _navigationService.clearStackAndShow(Routes.loginView);
  }

  void navigateToDebts() {
    _navigationService.navigateToDebtsView();
  }

  void navigateToTypeSale() {
    final emptyDraft = SaleDraft(
      itemName: '',
      quantity: 1.0,
      unit: 'Piece (Pcs)',
      totalPrice: 0.0,
      paymentMethod: 'cash',
      rawTranscript: 'Manual Sale Entry',
    );
    _navigationService.navigateToConfirmSaleView(
      draft: emptyDraft,
      customTitle: 'Type Sale',
    );
  }

  void openBarcodeScanner() {
    _navigationService.navigateToLogSaleView();
  }

  @override
  void dispose() {
    _productsSubscription?.cancel();
    _salesSubscription?.cancel();
    _recordingTimer?.cancel();
    _audioRecorder.dispose();
    super.dispose();
  }
}
