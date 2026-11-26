import 'dart:async';
import 'package:flutter/material.dart';
import '../widgets/liquid_glass_ui.dart';

/// Default lockout duration enforced when a student switches away to another
/// app during an unfinished Unit Test.
const Duration kDefaultAppSwitchLockoutDuration = Duration(minutes: 5);

/// Settings JSON key used to persist the app-switch lockout deadline (epoch ms).
const String kAppSwitchLockoutUntilMsKey = 'appSwitchLockoutUntilMs';

DateTime _defaultNowProvider() => DateTime.now();

/// Formats remaining lockout time in `MM:SS` (rounding partial seconds up while
/// positive so `05:00` doesn't flicker straight to `04:59` on millisecond 1).
String formatLockoutMmSs(int remainingMs) {
  if (remainingMs <= 0) return '00:00';
  final totalSeconds = (remainingMs + 999) ~/ 1000;
  final minutes = (totalSeconds ~/ 60).toString().padLeft(2, '0');
  final seconds = (totalSeconds % 60).toString().padLeft(2, '0');
  return '$minutes:$seconds';
}

/// Controller that notifies [EarlyExitPenaltyGuard] once an activity completes
/// so leaving afterward incurs no early-exit penalty.
class EarlyExitCompletionController extends ValueNotifier<bool> {
  EarlyExitCompletionController([super.value = false]);

  void markCompleted() {
    if (!value) {
      value = true;
    }
  }
}

/// Shared Yes/No confirmation dialog warning the student of a 5-point
/// deduction for leaving an unfinished game or Unit Test.
Future<bool> showEarlyExitPenaltyDialog(
  BuildContext context, {
  required String title,
  required String message,
  bool hasPenalty = true,
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      constraints: const BoxConstraints(maxWidth: 420),
      scrollable: true,
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: const Text('No, Stay'),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: hasPenalty ? Colors.red.shade700 : const Color(0xFF4F46E5),
          ),
          onPressed: () => Navigator.pop(ctx, true),
          child: Text(
            hasPenalty ? 'Yes, Leave (-5 pts, -2 ⭐)' : 'Yes, Leave',
          ),
        ),
      ],
    ),
  );
  return result == true;
}

/// Reusable [PopScope] guard that intercepts Back navigation when an activity
/// is unfinished, shows [showEarlyExitPenaltyDialog], and calls
/// [onAbandonedWithPenalty] before popping if the student confirms.
class EarlyExitPenaltyGuard extends StatefulWidget {
  final Widget child;
  final String dialogTitle;
  final String dialogMessage;
  final EarlyExitCompletionController? controller;
  final bool disposeController;
  final bool isCompleted;
  final VoidCallback? onAbandonedWithPenalty;

  const EarlyExitPenaltyGuard({
    super.key,
    required this.child,
    required this.dialogTitle,
    required this.dialogMessage,
    this.controller,
    this.disposeController = true,
    this.isCompleted = false,
    this.onAbandonedWithPenalty,
  });

  @override
  State<EarlyExitPenaltyGuard> createState() => _EarlyExitPenaltyGuardState();
}

class _EarlyExitPenaltyGuardState extends State<EarlyExitPenaltyGuard> {
  bool _confirmingExit = false;

  bool get _completed => widget.controller?.value ?? widget.isCompleted;

  void _onControllerChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void initState() {
    super.initState();
    widget.controller?.addListener(_onControllerChanged);
  }

  @override
  void didUpdateWidget(covariant EarlyExitPenaltyGuard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller?.removeListener(_onControllerChanged);
      widget.controller?.addListener(_onControllerChanged);
    }
  }

  @override
  void dispose() {
    widget.controller?.removeListener(_onControllerChanged);
    if (widget.disposeController) {
      widget.controller?.dispose();
    }
    super.dispose();
  }

  Future<void> _confirmAndExit() async {
    if (_completed || _confirmingExit) return;
    _confirmingExit = true;
    try {
      final shouldLeave = await showEarlyExitPenaltyDialog(
        context,
        title: widget.dialogTitle,
        message: widget.dialogMessage,
        hasPenalty: widget.onAbandonedWithPenalty != null,
      );
      if (shouldLeave && mounted) {
        widget.onAbandonedWithPenalty?.call();
        Navigator.of(context).pop();
      }
    } finally {
      if (mounted) {
        _confirmingExit = false;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _completed,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && !_completed) {
          _confirmAndExit();
        }
      },
      child: widget.child,
    );
  }
}

/// Non-dismissible full-screen blocking overlay with a live `MM:SS` countdown
/// enforced when a student switches apps during an unfinished Unit Test.
class AppSwitchLockoutOverlay extends StatefulWidget {
  final Widget child;
  final int lockoutUntilMs;
  final DateTime Function() nowProvider;
  final VoidCallback? onLockoutExpired;

  const AppSwitchLockoutOverlay({
    super.key,
    required this.child,
    required this.lockoutUntilMs,
    this.nowProvider = _defaultNowProvider,
    this.onLockoutExpired,
  });

  @override
  State<AppSwitchLockoutOverlay> createState() =>
      _AppSwitchLockoutOverlayState();
}

class _AppSwitchLockoutOverlayState extends State<AppSwitchLockoutOverlay> {
  Timer? _countdownTimer;

  int get _remainingMs =>
      widget.lockoutUntilMs - widget.nowProvider().millisecondsSinceEpoch;

  bool get _isLockedOut => widget.lockoutUntilMs > 0 && _remainingMs > 0;

  @override
  void initState() {
    super.initState();
    _syncTimer();
  }

  @override
  void didUpdateWidget(covariant AppSwitchLockoutOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.lockoutUntilMs != widget.lockoutUntilMs) {
      _syncTimer();
    }
  }

  void _syncTimer() {
    _countdownTimer?.cancel();
    _countdownTimer = null;
    if (widget.lockoutUntilMs > 0) {
      if (_remainingMs <= 0) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            widget.onLockoutExpired?.call();
          }
        });
        return;
      }
      _countdownTimer = Timer.periodic(
        const Duration(seconds: 1),
        (_) => _handleTick(),
      );
    }
  }

  void _handleTick() {
    if (!mounted) return;
    if (_remainingMs <= 0) {
      _countdownTimer?.cancel();
      _countdownTimer = null;
      setState(() {});
      widget.onLockoutExpired?.call();
    } else {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_isLockedOut) {
      return widget.child;
    }
    final mmSs = formatLockoutMmSs(_remainingMs);
    final viewportHeight = MediaQuery.sizeOf(context).height;
    final isShortViewport = viewportHeight < 480;
    final cardPadding = isShortViewport ? 18.0 : 24.0;
    return Stack(
      children: [
        widget.child,
        const Positioned.fill(
          child: ModalBarrier(
            dismissible: false,
            color: Colors.black87,
          ),
        ),
        Positioned.fill(
          child: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(isShortViewport ? 12 : 24),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Material(
                    elevation: 16,
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.white,
                    child: Padding(
                      padding: EdgeInsets.all(cardPadding),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: EdgeInsets.all(isShortViewport ? 10 : 14),
                            decoration: BoxDecoration(
                              color: Colors.red.shade50,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.timer_off_rounded,
                              size: isShortViewport ? 34 : 44,
                              color: Colors.red.shade700,
                            ),
                          ),
                          SizedBox(height: isShortViewport ? 10 : 16),
                          const Text(
                            'App Switch Penalty',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w900,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                          SizedBox(height: isShortViewport ? 8 : 12),
                          Text(
                            'App Switch Penalty — You left the Unit Test screen to go to another app. Please wait $mmSs before using the app again.',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 15,
                              height: 1.4,
                              color: Color(0xFF334155),
                            ),
                          ),
                          SizedBox(height: isShortViewport ? 12 : 18),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.red.shade50,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.red.shade200),
                            ),
                            child: Text(
                              mmSs,
                              style: TextStyle(
                                fontSize: isShortViewport ? 28 : 32,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 2,
                                color: Colors.red.shade800,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Shows a temporary 2-second popup screen with a sad emoji after deducting
/// 5 points for leaving an activity early, then dismisses automatically.
Future<void> showEarlyExitMinusFivePopup(
  BuildContext context, {
  String? activityTitle,
  Duration autoDismissDuration = const Duration(seconds: 2),
}) async {
  await showDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierColor: Colors.black54,
    builder: (ctx) => _EarlyExitMinusFivePopupDialog(
      activityTitle: activityTitle,
      autoDismissDuration: autoDismissDuration,
    ),
  );
}

class _EarlyExitMinusFivePopupDialog extends StatefulWidget {
  final String? activityTitle;
  final Duration autoDismissDuration;

  const _EarlyExitMinusFivePopupDialog({
    required this.activityTitle,
    required this.autoDismissDuration,
  });

  @override
  State<_EarlyExitMinusFivePopupDialog> createState() =>
      _EarlyExitMinusFivePopupDialogState();
}

class _EarlyExitMinusFivePopupDialogState
    extends State<_EarlyExitMinusFivePopupDialog> {
  Timer? _dismissTimer;

  @override
  void initState() {
    super.initState();
    _dismissTimer = Timer(widget.autoDismissDuration, () {
      if (mounted) {
        final nav = Navigator.of(context);
        if (nav.canPop()) {
          nav.pop();
        }
      }
    });
  }

  @override
  void dispose() {
    _dismissTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cleanActivity = widget.activityTitle?.trim() ?? '';
    final isShortViewport = MediaQuery.sizeOf(context).height < 480;
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 360),
        child: LiquidGlassContainer(
          borderRadius: 28,
          blurSigma: 20,
          opacity: 0.84,
          tintColor: const Color(0xFFFEF2F2),
          borderColor: Colors.white.withValues(alpha: 0.92),
          borderWidth: 1.8,
          boxShadow: [
            BoxShadow(
              color: Colors.red.shade900.withValues(alpha: 0.20),
              blurRadius: 26,
              offset: const Offset(0, 12),
            ),
          ],
          padding: EdgeInsets.symmetric(
            horizontal: 24,
            vertical: isShortViewport ? 18 : 26,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '😢',
                  style: TextStyle(fontSize: isShortViewport ? 48 : 64),
                ),
                SizedBox(height: isShortViewport ? 8 : 10),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.red.shade700,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Text(
                    '-5 Points • -2 ⭐',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                      letterSpacing: 0.4,
                    ),
                  ),
                ),
                SizedBox(height: isShortViewport ? 8 : 12),
                const Text(
                  'You lost 5 points & 2 stars!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF991B1B),
                  ),
                ),
                if (cleanActivity.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(
                    'Left "$cleanActivity" early',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF475569),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
