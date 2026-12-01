import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../utils/app_logic_helpers.dart';

const String kTeacherTelegramUsername = 'David_Phakdiy';
const String kAbaPayWayPaymentLinkUrl =
    'https://link-sandbox.payway.com.kh/hF92196t';
const int kStarsPerUnitUnlock = 50;
const int kDiamondsPerUnitUnlock = 3;

/// Bakan High School 50% Off Promo Code (`DavidEG11`, case-insensitive).
/// Flip [kEnableBakanPromoCode] to `false` anytime to disable the promo cleanly.
const bool kEnableBakanPromoCode = true;
const String kBakanPromoCode = 'DavidEG11';

bool isValidBakanPromoCode(String raw) =>
    kEnableBakanPromoCode &&
    raw.trim().toLowerCase() == kBakanPromoCode.toLowerCase();

/// Comprehensive Unit Unlock Dialog offering 3 distinct unlock mechanisms:
/// 1. One-time payment ($1.00 USD) via ABA KHQR / Request ID -> Unlocks the WHOLE BOOK (all units & lessons)
/// 2. Unlock with Stars (50 Stars = 1 Unit)
/// 3. Unlock with Diamonds (3 Diamonds = 1 Unit, earned from 1st-attempt full scores)
class UnitUnlockDialog extends StatefulWidget {
  final int unitNumber;
  final String unitTitle;
  final int currentStars;
  final int currentDiamonds;
  final String deviceRequestId;
  final bool isTeacher;
  final Future<bool> Function(String activationKey) onUnlockWithKey;
  final Future<bool> Function() onUnlockWithStars;
  final Future<bool> Function() onUnlockWithDiamonds;
  final VoidCallback? onTeacherBypass;
  final Future<bool> Function(String url)? onOpenExternalUrl;

  const UnitUnlockDialog({
    super.key,
    required this.unitNumber,
    required this.unitTitle,
    required this.currentStars,
    required this.currentDiamonds,
    required this.deviceRequestId,
    this.isTeacher = false,
    required this.onUnlockWithKey,
    required this.onUnlockWithStars,
    required this.onUnlockWithDiamonds,
    this.onTeacherBypass,
    this.onOpenExternalUrl,
  });

  @override
  State<UnitUnlockDialog> createState() => _UnitUnlockDialogState();
}

class _UnitUnlockDialogState extends State<UnitUnlockDialog>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final TextEditingController _activationKeyController = TextEditingController();
  final TextEditingController _promoCodeController = TextEditingController();
  bool _isVerifying = false;
  String? _keyError;
  bool _promoApplied = false;
  String? _promoError;
  bool _copied = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _activationKeyController.dispose();
    _promoCodeController.dispose();
    super.dispose();
  }

  void _applyPromoCode() {
    final raw = _promoCodeController.text.trim();
    if (raw.isEmpty) {
      setState(() {
        _promoApplied = false;
        _promoError = null;
      });
      return;
    }
    if (isValidBakanPromoCode(raw)) {
      setState(() {
        _promoApplied = true;
        _promoError = null;
      });
    } else {
      setState(() {
        _promoApplied = false;
        _promoError = 'Invalid promo code. Leave blank to pay regular price.';
      });
    }
  }

  void _copyRequestId() {
    Clipboard.setData(ClipboardData(text: widget.deviceRequestId));
    setState(() => _copied = true);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Device Request ID copied to clipboard!'),
        duration: Duration(seconds: 2),
      ),
    );
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) setState(() => _copied = false);
    });
  }

  Future<void> _pasteKey() async {
    final data = await Clipboard.getData('text/plain');
    if (data?.text != null && data!.text!.trim().isNotEmpty) {
      setState(() {
        _activationKeyController.text = data.text!.trim();
        _keyError = null;
      });
    }
  }

  Future<void> _submitActivationKey() async {
    final key = _activationKeyController.text.trim();
    if (key.isEmpty) {
      setState(() => _keyError = 'Please enter an 8-character activation key.');
      return;
    }
    setState(() {
      _isVerifying = true;
      _keyError = null;
    });

    final success = await widget.onUnlockWithKey(key);
    if (!mounted) return;
    setState(() => _isVerifying = false);

    if (success) {
      Navigator.of(context).pop(true);
    } else {
      setState(() {
        _keyError = 'Invalid activation key for Unit ${widget.unitNumber}. Please verify with teacher.';
      });
    }
  }

  Future<void> _openAbaPayWayLink() async {
    try {
      bool launched = false;
      if (widget.onOpenExternalUrl != null) {
        launched = await widget.onOpenExternalUrl!(kAbaPayWayPaymentLinkUrl);
      } else {
        const channel = MethodChannel('vocab_bank/tts');
        launched = (await channel.invokeMethod<bool>(
              'openBrowserUrl',
              {'url': kAbaPayWayPaymentLinkUrl},
            )) ??
            false;
      }
      if (!launched && mounted) {
        await Clipboard.setData(
          const ClipboardData(text: kAbaPayWayPaymentLinkUrl),
        );
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              _promoApplied
                  ? 'ABA PayWay link copied! Pay \$0.50 USD (50% OFF with $kBakanPromoCode).'
                  : 'ABA PayWay link copied! Open it in your browser to pay \$1.00 USD.',
            ),
          ),
        );
      }
    } catch (_) {
      await Clipboard.setData(
        const ClipboardData(text: kAbaPayWayPaymentLinkUrl),
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              _promoApplied
                  ? 'ABA PayWay link copied! Pay \$0.50 USD (50% OFF with $kBakanPromoCode).'
                  : 'ABA PayWay link copied! Open it in your browser to pay \$1.00 USD.',
            ),
          ),
        );
      }
    }
  }

  Future<void> _sendRequestIdToTeacherTelegram() async {
    final amountStr = _promoApplied
        ? '\$0.50 USD (Bakan High School 50% OFF — Promo Code: $kBakanPromoCode)'
        : '\$1.00 USD';
    final message =
        'Hello Teacher, I paid $amountStr to unlock the whole English Grade 11 book (all units).\nMy Device Request ID: ${widget.deviceRequestId}';
    await Clipboard.setData(ClipboardData(text: widget.deviceRequestId));
    if (mounted) {
      setState(() => _copied = true);
    }
    final encoded = Uri.encodeComponent(message);
    final telegramUrl = 'https://t.me/$kTeacherTelegramUsername?text=$encoded';
    try {
      bool launched = false;
      if (widget.onOpenExternalUrl != null) {
        launched = await widget.onOpenExternalUrl!(telegramUrl);
      } else {
        const channel = MethodChannel('vocab_bank/tts');
        launched = (await channel.invokeMethod<bool>(
              'openBrowserUrl',
              {'url': telegramUrl},
            )) ??
            false;
      }
      if (!launched && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Request ID copied! Open Telegram @David_Phakdiy and paste to send.',
            ),
          ),
        );
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Request ID copied! Open Telegram @David_Phakdiy and paste to send.',
            ),
          ),
        );
      }
    }
  }

  void _openFullScreenQrDialog() {
    showDialog<void>(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.white,
        insetPadding: const EdgeInsets.all(14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'ABA KHQR • \$1.00 USD (Whole Book)',
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 15,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded),
                    onPressed: () => Navigator.of(ctx).pop(),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              InteractiveViewer(
                minScale: 1.0,
                maxScale: 3.5,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.asset(
                    'assets/aba_qr_pal_sophakdiy.jpg',
                    fit: BoxFit.contain,
                    filterQuality: FilterQuality.high,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Pinch to zoom • Scan with ABA Mobile to pay \$1.00 and unlock ALL units in the whole book',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: Colors.black54),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _confirmAndUnlockWithStars() async {
    if (widget.currentStars < kStarsPerUnitUnlock) return;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.star_rounded, color: Colors.amber),
            SizedBox(width: 8),
            Text('Unlock with Stars?'),
          ],
        ),
        content: Text(
          'Deduct $kStarsPerUnitUnlock stars from your balance to permanently unlock Unit ${widget.unitNumber} (${widget.unitTitle})?\n\n'
          'Current Stars: ⭐ ${widget.currentStars}\n'
          'Remaining: ⭐ ${widget.currentStars - kStarsPerUnitUnlock}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton.icon(
            style: FilledButton.styleFrom(backgroundColor: const Color(0xFFD97706)),
            onPressed: () => Navigator.pop(ctx, true),
            icon: const Icon(Icons.lock_open_rounded, size: 18),
            label: const Text('Confirm ($kStarsPerUnitUnlock ⭐)'),
          ),
        ],
      ),
    );

    if (confirm != true || !mounted) return;
    setState(() => _isVerifying = true);
    final ok = await widget.onUnlockWithStars();
    if (!mounted) return;
    setState(() => _isVerifying = false);
    if (ok) {
      Navigator.of(context).pop(true);
    }
  }

  Future<void> _confirmAndUnlockWithDiamonds() async {
    if (widget.currentDiamonds < kDiamondsPerUnitUnlock) return;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.diamond_rounded, color: Colors.cyan),
            SizedBox(width: 8),
            Text('Unlock with Diamonds?'),
          ],
        ),
        content: Text(
          'Deduct $kDiamondsPerUnitUnlock diamonds from your balance to permanently unlock Unit ${widget.unitNumber} (${widget.unitTitle})?\n\n'
          'Current Diamonds: 💎 ${widget.currentDiamonds}\n'
          'Remaining: 💎 ${widget.currentDiamonds - kDiamondsPerUnitUnlock}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton.icon(
            style: FilledButton.styleFrom(backgroundColor: const Color(0xFF0284C7)),
            onPressed: () => Navigator.pop(ctx, true),
            icon: const Icon(Icons.lock_open_rounded, size: 18),
            label: const Text('Confirm ($kDiamondsPerUnitUnlock 💎)'),
          ),
        ],
      ),
    );

    if (confirm != true || !mounted) return;
    setState(() => _isVerifying = true);
    final ok = await widget.onUnlockWithDiamonds();
    if (!mounted) return;
    setState(() => _isVerifying = false);
    if (ok) {
      Navigator.of(context).pop(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 540, maxHeight: 740),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header Banner
            Container(
              padding: const EdgeInsets.fromLTRB(20, 18, 16, 14),
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                gradient: LinearGradient(
                  colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.amber.withValues(alpha: 0.20),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(Icons.lock_rounded, color: Colors.amber, size: 28),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Unlock Unit ${widget.unitNumber}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          widget.unitTitle.isNotEmpty
                              ? widget.unitTitle
                              : 'Grade 11 Curriculum Lesson',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.75),
                            fontSize: 12.5,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded, color: Colors.white70),
                    onPressed: () => Navigator.of(context).pop(false),
                  ),
                ],
              ),
            ),

            // Balances bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              color: const Color(0xFFF1F5F9),
              child: Row(
                children: [
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.star_rounded, color: Colors.amber, size: 18),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            '⭐ ${widget.currentStars} Stars',
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(height: 16, width: 1, color: Colors.blueGrey.shade200),
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.diamond_rounded, color: Colors.cyan, size: 18),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            '💎 ${widget.currentDiamonds} Diamonds',
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Tabs in exact sequence: Stars -> Diamonds -> Payment (right side)
            Material(
              color: Colors.white,
              child: TabBar(
                controller: _tabController,
                labelColor: const Color(0xFF0F172A),
                unselectedLabelColor: Colors.black54,
                indicatorColor: const Color(0xFF4F46E5),
                indicatorWeight: 3,
                tabs: const [
                  Tab(icon: Icon(Icons.star_rounded, size: 20), text: '$kStarsPerUnitUnlock Stars'),
                  Tab(icon: Icon(Icons.diamond_rounded, size: 19), text: '$kDiamondsPerUnitUnlock Diamonds'),
                  Tab(icon: Icon(Icons.payment_rounded, size: 19), text: 'Pay \$1 (All)'),
                ],
              ),
            ),

            // Tab Views
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildStarsTab(),
                  _buildDiamondsTab(),
                  _buildPaymentTab(),
                ],
              ),
            ),

            // Teacher quick bypass action
            if (widget.isTeacher && widget.onTeacherBypass != null)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                color: Colors.amber.shade50,
                child: Row(
                  children: [
                    const Icon(Icons.school, size: 18, color: Colors.amber),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text(
                        'Teacher Mode active: Free bypass available.',
                        style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        widget.onTeacherBypass?.call();
                        Navigator.of(context).pop(true);
                      },
                      child: const Text('Unlock Unit (Free)'),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentTab() {
    final effectivePrice = _promoApplied ? '\$0.50' : '\$1.00';
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: _promoApplied
                    ? const Color(0xFF16A34A)
                    : Colors.green.shade200,
                width: _promoApplied ? 1.8 : 1.0,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.auto_awesome_rounded,
                      color: Color(0xFF15803D),
                      size: 18,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        _promoApplied
                            ? 'ONE-TIME \$0.50 USD (50% OFF!) • UNLOCKS WHOLE BOOK'
                            : 'ONE-TIME \$1.00 USD • UNLOCKS WHOLE BOOK',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF15803D),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  _promoApplied
                      ? 'Bakan High School promo ($kBakanPromoCode) applied! Pay $effectivePrice USD (regular \$1.00) once to unlock ALL Units (Units 1–35) forever.'
                      : 'Pay \$1.00 once to unlock ALL Units (Units 1–35) and every lesson in the whole book forever. (To unlock 1 unit free, use $kStarsPerUnitUnlock Stars or $kDiamondsPerUnitUnlock Diamonds.)',
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: Color(0xFF166534),
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
          if (kEnableBakanPromoCode) ...[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: _promoApplied
                    ? const Color(0xFFECFDF5)
                    : const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _promoApplied
                      ? const Color(0xFF22C55E)
                      : const Color(0xFFCBD5E1),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          key: const Key('unlock_promo_code_field'),
                          controller: _promoCodeController,
                          textCapitalization: TextCapitalization.characters,
                          decoration: InputDecoration(
                            labelText: 'Promo Code (Optional — Bakan High School)',
                            hintText: 'Enter promo code for 50% off',
                            prefixIcon: const Icon(
                              Icons.local_offer_rounded,
                              size: 18,
                            ),
                            isDense: true,
                            errorText: _promoError,
                            border: const OutlineInputBorder(),
                          ),
                          onChanged: (_) {
                            if (_promoError != null) {
                              setState(() => _promoError = null);
                            }
                          },
                          onSubmitted: (_) => _applyPromoCode(),
                        ),
                      ),
                      const SizedBox(width: 8),
                      FilledButton.tonal(
                        key: const Key('unlock_promo_apply_btn'),
                        onPressed: _promoApplied
                            ? () {
                                setState(() {
                                  _promoApplied = false;
                                  _promoError = null;
                                  _promoCodeController.clear();
                                });
                              }
                            : _applyPromoCode,
                        child: Text(_promoApplied ? 'Remove' : 'Apply'),
                      ),
                    ],
                  ),
                  if (_promoApplied) ...[
                    const SizedBox(height: 6),
                    const Row(
                      children: [
                        Icon(
                          Icons.check_circle_rounded,
                          size: 16,
                          color: Color(0xFF15803D),
                        ),
                        SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            '50% OFF applied for Bakan High School! (\$1.00 → \$0.50 USD)',
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF15803D),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
          const SizedBox(height: 12),

          // Direct ABA PayWay Checkout Link Button
          FilledButton.icon(
            key: const Key('open_aba_payway_link_btn'),
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFF005C7A),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 13),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            onPressed: _openAbaPayWayLink,
            icon: const Icon(Icons.payment_rounded, size: 20),
            label: Text(
              _promoApplied
                  ? 'Pay \$0.50 Online with ABA PayWay (50% OFF)'
                  : 'Pay \$1.00 Online with ABA PayWay',
              style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w800),
            ),
          ),
          const SizedBox(height: 12),

          // Large, sharp, tappable ABA KHQR Code Card
          Center(
            child: GestureDetector(
              onTap: _openFullScreenQrDialog,
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: Colors.blueGrey.shade200, width: 1.4),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 270, maxHeight: 300),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          'assets/aba_qr_pal_sophakdiy.jpg',
                          width: 260,
                          fit: BoxFit.contain,
                          filterQuality: FilterQuality.high,
                          errorBuilder: (ctx, err, stack) => Container(
                            width: 240,
                            height: 240,
                            color: const Color(0xFFE2E8F0),
                            child: const Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.qr_code_2_rounded, size: 64, color: Colors.indigo),
                                SizedBox(height: 6),
                                Text(
                                  'Scan ABA KHQR\n\$1.00 USD (Whole Book)',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.zoom_in_rounded, size: 15, color: Color(0xFF4F46E5)),
                        SizedBox(width: 4),
                        Text(
                          'Tap QR code to zoom full screen • Sophakdiy Pal',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF4F46E5),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Request ID Card + Direct Telegram Send Button
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.blueGrey.shade100),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Your Device Request ID:',
                      style: TextStyle(fontSize: 11, color: Colors.black54),
                    ),
                    InkWell(
                      onTap: _copyRequestId,
                      child: Row(
                        children: [
                          Icon(
                            _copied ? Icons.check_circle : Icons.copy_rounded,
                            size: 14,
                            color: _copied ? Colors.green : const Color(0xFF4F46E5),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            _copied ? 'Copied' : 'Copy ID',
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.bold,
                              color: _copied ? Colors.green : const Color(0xFF4F46E5),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Center(
                  child: SelectableText(
                    widget.deviceRequestId,
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 16,
                      letterSpacing: 0.8,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                FilledButton.icon(
                  key: const Key('send_request_id_telegram_btn'),
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF0088CC),
                    padding: const EdgeInsets.symmetric(vertical: 11),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  onPressed: _sendRequestIdToTeacherTelegram,
                  icon: const Icon(Icons.send_rounded, size: 17),
                  label: const Text(
                    'Send ID to Teacher on Telegram (@David_Phakdiy)',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Send your Request ID & \$1 payment screenshot to Teacher on Telegram to receive your 8-character Whole Book Activation Key.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 11, color: Colors.black54),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // Activation Key TextField
          TextField(
            controller: _activationKeyController,
            textCapitalization: TextCapitalization.characters,
            autocorrect: false,
            decoration: InputDecoration(
              labelText: '8-Character Activation Key',
              hintText: 'e.g. A9b2X1kZ',
              errorText: _keyError,
              prefixIcon: const Icon(Icons.key_rounded),
              suffixIcon: TextButton.icon(
                onPressed: _pasteKey,
                icon: const Icon(Icons.paste_rounded, size: 16),
                label: const Text('Paste'),
              ),
            ),
          ),
          const SizedBox(height: 12),

          FilledButton.icon(
            key: const Key('activate_unit_key_btn'),
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFF15803D),
              padding: const EdgeInsets.symmetric(vertical: 13),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            onPressed: _isVerifying ? null : _submitActivationKey,
            icon: _isVerifying
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                  )
                : const Icon(Icons.check_circle_outline_rounded),
            label: Text(
              _isVerifying
                  ? 'Verifying Key...'
                  : 'Activate & Unlock Whole Book (All Units)',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStarsTab() {
    final hasEnoughStars = widget.currentStars >= kStarsPerUnitUnlock;
    final progress = (widget.currentStars / kStarsPerUnitUnlock).clamp(0.0, 1.0);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.amber.shade50,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.amber.shade200),
            ),
            child: Column(
              children: [
                const Icon(Icons.star_rounded, size: 54, color: Colors.amber),
                const SizedBox(height: 6),
                const Text(
                  '$kStarsPerUnitUnlock Stars = 1 Unit Unlock',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 4),
                Text(
                  'Earn stars by completing unit games, quizzes, and homework exercises. (Or pay \$1.00 once in the Pay \$1 tab to unlock the whole book!)',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Star Balance Tracker
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Your Stars Balance:', style: TextStyle(fontWeight: FontWeight.w600)),
              Text(
                '⭐ ${widget.currentStars} / $kStarsPerUnitUnlock',
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 15,
                  color: hasEnoughStars ? const Color(0xFFD97706) : Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 12,
              backgroundColor: Colors.amber.shade100,
              valueColor: AlwaysStoppedAnimation<Color>(
                hasEnoughStars ? const Color(0xFFD97706) : Colors.amber.shade400,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            hasEnoughStars
                ? '✅ You have enough stars to unlock Unit ${widget.unitNumber}!'
                : 'Need ${kStarsPerUnitUnlock - widget.currentStars} more stars to unlock this unit.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: hasEnoughStars ? Colors.green.shade700 : Colors.black54,
            ),
          ),
          const SizedBox(height: 24),

          FilledButton.icon(
            key: const Key('unlock_unit_with_stars_btn'),
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFD97706),
              disabledBackgroundColor: Colors.grey.shade300,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            onPressed: hasEnoughStars && !_isVerifying ? _confirmAndUnlockWithStars : null,
            icon: const Icon(Icons.star_rounded),
            label: Text(
              hasEnoughStars
                  ? 'Unlock Unit ${widget.unitNumber} ($kStarsPerUnitUnlock Stars)'
                  : 'Earn $kStarsPerUnitUnlock Stars to Unlock',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDiamondsTab() {
    final hasEnoughDiamonds = widget.currentDiamonds >= kDiamondsPerUnitUnlock;
    final progress = (widget.currentDiamonds / kDiamondsPerUnitUnlock).clamp(0.0, 1.0);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.cyan.shade50,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.cyan.shade200),
            ),
            child: Column(
              children: [
                const Icon(Icons.diamond_rounded, size: 54, color: Colors.cyan),
                const SizedBox(height: 6),
                const Text(
                  '$kDiamondsPerUnitUnlock Diamonds = 1 Unit Unlock',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Column(
                    children: [
                      Row(
                        children: [
                          Icon(Icons.sports_esports_rounded, size: 16, color: Colors.blue),
                          SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              '+1 💎 for 100% full score on any game on 1st attempt',
                              style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(Icons.quiz_rounded, size: 16, color: Colors.indigo),
                          SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              '+2 💎 for 100% full score on any test on 1st attempt',
                              style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Diamond Balance Tracker
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Your Diamonds Balance:', style: TextStyle(fontWeight: FontWeight.w600)),
              Text(
                '💎 ${widget.currentDiamonds} / $kDiamondsPerUnitUnlock',
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 15,
                  color: hasEnoughDiamonds ? const Color(0xFF0284C7) : Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 12,
              backgroundColor: Colors.cyan.shade100,
              valueColor: AlwaysStoppedAnimation<Color>(
                hasEnoughDiamonds ? const Color(0xFF0284C7) : Colors.cyan.shade400,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            hasEnoughDiamonds
                ? '✅ You have enough diamonds to unlock Unit ${widget.unitNumber}!'
                : 'Need ${kDiamondsPerUnitUnlock - widget.currentDiamonds} more diamonds to unlock this unit.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: hasEnoughDiamonds ? Colors.cyan.shade900 : Colors.black54,
            ),
          ),
          const SizedBox(height: 24),

          FilledButton.icon(
            key: const Key('unlock_unit_with_diamonds_btn'),
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFF0284C7),
              disabledBackgroundColor: Colors.grey.shade300,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            onPressed: hasEnoughDiamonds && !_isVerifying ? _confirmAndUnlockWithDiamonds : null,
            icon: const Icon(Icons.diamond_rounded),
            label: Text(
              hasEnoughDiamonds
                  ? 'Unlock Unit ${widget.unitNumber} ($kDiamondsPerUnitUnlock Diamonds)'
                  : 'Earn $kDiamondsPerUnitUnlock Diamonds to Unlock',
            ),
          ),
        ],
      ),
    );
  }
}
/// Dialog for Teachers to generate the 8-character activation key for any student's Request ID.
class TeacherActivationCodeGeneratorDialog extends StatefulWidget {
  final int initialUnitNumber;

  const TeacherActivationCodeGeneratorDialog({
    super.key,
    this.initialUnitNumber = 4,
  });

  @override
  State<TeacherActivationCodeGeneratorDialog> createState() =>
      _TeacherActivationCodeGeneratorDialogState();
}

class _TeacherActivationCodeGeneratorDialogState
    extends State<TeacherActivationCodeGeneratorDialog> {
  late int _selectedUnit;
  final TextEditingController _requestIdCtrl = TextEditingController();
  String _generatedKey = '';
  bool _copied = false;

  @override
  void initState() {
    super.initState();
    _selectedUnit = widget.initialUnitNumber;
  }

  @override
  void dispose() {
    _requestIdCtrl.dispose();
    super.dispose();
  }

  void _generate() {
    final reqId = _requestIdCtrl.text.trim();
    if (reqId.isEmpty) {
      setState(() => _generatedKey = '');
      return;
    }
    final key = generateUnitActivationCode(
      unitNumber: _selectedUnit,
      requestId: reqId,
    );
    setState(() {
      _generatedKey = key;
      _copied = false;
    });
  }

  void _copyKey() {
    if (_generatedKey.isEmpty) return;
    Clipboard.setData(ClipboardData(text: _generatedKey));
    setState(() => _copied = true);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Activation Key "$_generatedKey" copied to clipboard!'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Row(
        children: [
          Icon(Icons.key_rounded, color: Color(0xFF4F46E5)),
          SizedBox(width: 8),
          Flexible(
            child: Text(
              'Unit Activation Key Generator',
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 440),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Generate an 8-character Activation Key for a student or parent who made the \$1 payment.',
                style: TextStyle(fontSize: 12, color: Colors.black54),
              ),
              const SizedBox(height: 14),

              // Unit Selector
              DropdownButtonFormField<int>(
                value: _selectedUnit,
                decoration: const InputDecoration(
                  labelText: 'Select Unit to Unlock',
                  prefixIcon: Icon(Icons.bookmark_rounded),
                ),
                items: List.generate(32, (i) => i + 4).map((u) {
                  return DropdownMenuItem<int>(
                    value: u,
                    child: Text('Unit $u'),
                  );
                }).toList(),
                onChanged: (val) {
                  if (val != null) {
                    setState(() => _selectedUnit = val);
                    _generate();
                  }
                },
              ),
              const SizedBox(height: 12),

              // Student Request ID Input
              TextField(
                controller: _requestIdCtrl,
                decoration: InputDecoration(
                  labelText: 'Student Device Request ID',
                  hintText: 'e.g. EG11-U4-ABCD or SZ-1234',
                  prefixIcon: const Icon(Icons.perm_device_info_rounded),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.paste_rounded),
                    tooltip: 'Paste from clipboard',
                    onPressed: () async {
                      final data = await Clipboard.getData('text/plain');
                      if (data?.text != null) {
                        _requestIdCtrl.text = data!.text!.trim();
                        _generate();
                      }
                    },
                  ),
                ),
                onChanged: (_) => _generate(),
              ),
              const SizedBox(height: 16),

              if (_generatedKey.isNotEmpty) ...[
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.indigo.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.indigo.shade200),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'Generated 8-Character Activation Key:',
                        style: TextStyle(fontSize: 11, color: Colors.black54),
                      ),
                      const SizedBox(height: 4),
                      SelectableText(
                        _generatedKey,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 2.0,
                          color: Color(0xFF1E1B4B),
                        ),
                      ),
                      const SizedBox(height: 8),
                      OutlinedButton.icon(
                        onPressed: _copyKey,
                        icon: Icon(_copied ? Icons.check : Icons.copy_rounded, size: 16),
                        label: Text(_copied ? 'Copied Key' : 'Copy Key to Send Student'),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Close'),
        ),
      ],
    );
  }
}