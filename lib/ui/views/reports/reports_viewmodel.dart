import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:stacked/stacked.dart';
import '../../../app/app.locator.dart';
import '../../../models/daily_summary.dart';
import '../../../services/report_service.dart';

class ReportsViewModel extends BaseViewModel {
  final ReportService _reportService = locator<ReportService>();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  DateTime _selectedDate = DateTime.now();
  DateTime get selectedDate => _selectedDate;

  DailySummary? _summary;
  DailySummary? get summary => _summary;

  bool _isSending = false;
  bool get isSending => _isSending;

  String? _successMessage;
  String? get successMessage => _successMessage;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  StreamSubscription<DailySummary>? _summarySubscription;

  String get ownerEmail => _auth.currentUser?.email ?? 'merchant@sabistore.ng';

  void init() {
    _subscribeToStream();
  }

  void _subscribeToStream() {
    _summarySubscription?.cancel();
    setBusy(true);
    _summarySubscription =
        _reportService.dailySummaryStream(_selectedDate).listen((summary) {
      _summary = summary;
      setBusy(false);
      notifyListeners();
    }, onError: (e) {
      setBusy(false);
    });
  }

  void updateDate(DateTime date) {
    _selectedDate = date;
    _successMessage = null;
    _errorMessage = null;
    _subscribeToStream();
  }

  Future<void> sendReportEmail() async {
    if (_summary == null) return;

    _isSending = true;
    _successMessage = null;
    _errorMessage = null;
    notifyListeners();

    final success = await _reportService.sendSummaryEmail(_summary!, ownerEmail);
    _isSending = false;

    if (success) {
      _successMessage = 'Report sent to $ownerEmail';
    } else {
      _errorMessage = 'Failed to send email. Please check configuration.';
    }

    notifyListeners();
  }

  @override
  void dispose() {
    _summarySubscription?.cancel();
    super.dispose();
  }
}
