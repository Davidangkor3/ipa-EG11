import 'dart:async';
import 'dart:convert';
import '../utils/io_compat.dart';
import 'dart:typed_data';
import 'package:archive/archive_io.dart';
import 'package:extension_google_sign_in_as_googleapis_auth/extension_google_sign_in_as_googleapis_auth.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:googleapis/drive/v3.dart' as drive;
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import '../book_content_seed.dart';
import '../models/unit_seed_bundle.dart';
import '../models/vocab_models.dart';
import 'xlsx_export_service.dart';

const String kDefaultGoogleDesktopClientId = String.fromEnvironment(
  'GOOGLE_DESKTOP_CLIENT_ID',
  defaultValue:
      '',
);
const String kDefaultGoogleDesktopClientSecret = String.fromEnvironment(
  'GOOGLE_DESKTOP_CLIENT_SECRET',
  defaultValue: '',
);

/// Handles local persistence, Local .zip Export/Import, Cross-Account Cloud Relay Sync,
/// Local Wi-Fi Sync, Live Class Leaderboard Sync, Homework Assignment Notifications,
/// Student Submission Notifications for Teacher, and Google Drive Account Sync.
class GoogleDriveSyncService {
  static const String backupFileName = 'unit1_book_backup.zip';
  static const String manifestFileName = 'categories.json';
  static const String leaderboardFileName = 'leaderboard.json';
  static const String settingsFileName = 'settings.json';
  static const String unitsConfigFileName = 'units_config.json';
  static const String unitTestsFileName = 'unit_tests.json';
  static const String homeworksFileName = 'homeworks.json';
  static const String submissionsFileName = 'submissions.json';
  static const String rosterFileName = 'class_roster.json';
  static const String deletedStudentsFileName = 'deleted_students.json';
  static const String readAlongFileName = 'read_along_passages.json';
  static const String gameSpecsFileName = 'game_specs.json';
  static const String customTasksFileName = 'custom_tasks.json';
  static const String unlockedUnitsFileName = 'unlocked_units.json';
  static const String googleAuthTokensFileName = 'google_auth_tokens.json';
  static const String personalStateDriveFileName = 'unit1_personal_state_v1.json';
  static const String _googleIdentityOAuthScopes = 'openid email profile';
  static const String _googleDriveOAuthScopes =
      'openid email profile https://www.googleapis.com/auth/drive.appdata https://www.googleapis.com/auth/drive.file';

  static const int wifiSyncHttpPort = 45454;
  static const int wifiSyncUdpPort = 45455;
  static const String cloudSyncTopic =
      'unit1_book_teacher_master_palsophakdiy_v3';
  static const String cloudLeaderboardTopic =
      'vocab_teacher_app_leaderboard_v2';
  static const String cloudHomeworkTopic =
      'unit1_book_homework_palsophakdiy_v3';
  static const String cloudSubmissionsTopic =
      'unit1_book_submissions_palsophakdiy_v3';
  static const String cloudPresenceTopic =
      'unit1_book_presence_palsophakdiy_v1';

  static HttpServer? _wifiHttpServer;
  static RawDatagramSocket? _wifiUdpSocket;
  static String localWifiIp = '';
  static String _cachedTeacherWifiIp = '';
  static String latestBundleVersion =
      DateTime.now().millisecondsSinceEpoch.toString();

  /// Optional callback invoked on the Teacher .exe whenever a new student submission arrives over Wi-Fi or Cloud.
  static void Function(StudentSubmissionRecord submission)?
      onTeacherReceivedNewSubmission;

  /// Optional callback invoked on the Teacher .exe whenever a student presence heartbeat arrives over Wi-Fi LAN.
  static void Function(StudentPresenceRecord presence)?
      onTeacherReceivedStudentPresence;

  /// Optional callback invoked on the Teacher .exe whenever a student leaderboard
  /// profile or score update arrives over Wi-Fi LAN.
  void Function(List<LeaderboardEntry> updated)?
      onTeacherReceivedLeaderboardUpdate;

  GoogleDriveSyncService({this.debugDocsDirProvider});

  final Directory Function()? debugDocsDirProvider;

  String desktopOAuthClientId = kDefaultGoogleDesktopClientId;
  String desktopOAuthClientSecret = kDefaultGoogleDesktopClientSecret;

  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: <String>[
      drive.DriveApi.driveFileScope,
      drive.DriveApi.driveAppdataScope,
    ],
  );
  final GoogleSignIn _googleIdentitySignIn = GoogleSignIn(
    scopes: <String>['email', 'profile'],
  );

  GoogleSignInAccount? currentAccount;
  Future<Map<String, dynamic>?>? _refreshInFlight;
  String? _lastDriveAuthError;

  /// Most recent OAuth authorization URI constructed by browser loopback sign-in.
  Uri? lastBrowserOAuthUri;

  /// Optional test hook to intercept browser OAuth loopback sign-in without launching a browser.
  Future<({String? email, String? displayName, String? photoUrl, String? error})>
      Function(Uri authUri, {required bool includeDriveScopes})?
      debugBrowserOAuthHandler;

  /// Returns the OAuth scope string for identity-only sign-in vs Drive backup/restore.
  static String oAuthScopesFor({bool includeDriveScopes = false}) =>
      includeDriveScopes
          ? _googleDriveOAuthScopes
          : _googleIdentityOAuthScopes;

  /// Builds the Google Accounts OAuth 2.0 authorization URI for loopback sign-in.
  Uri buildBrowserOAuthUri({
    required String clientId,
    required String redirectUri,
    bool includeDriveScopes = false,
  }) {
    return Uri.https('accounts.google.com', '/o/oauth2/v2/auth', {
      'client_id': clientId,
      'redirect_uri': redirectUri,
      'response_type': 'code',
      'scope': oAuthScopesFor(includeDriveScopes: includeDriveScopes),
      'access_type': 'offline',
      'prompt': 'select_account consent',
    });
  }

  /// Unified cross-platform Google Sign-In result returning verified email, name, photo, or exact error.
  /// Normal sign-in requests only non-sensitive `openid email profile` scopes so unverified apps are
  /// not blocked by Google; pass `includeDriveScopes: true` only for explicit Drive Backup / Restore.
  Future<({String? email, String? displayName, String? photoUrl, String? error})>
      signInWithGoogleAccountInfo({bool includeDriveScopes = false}) async {
    if (debugBrowserOAuthHandler != null ||
        Platform.isWindows ||
        (Platform.isAndroid && desktopOAuthClientId.trim().isNotEmpty)) {
      return _signInWithBrowserOAuthLoopback(
        includeDriveScopes: includeDriveScopes,
      );
    }
    final res = await signInWithGoogleDetailed(
      includeDriveScopes: includeDriveScopes,
    );
    if (res.account != null) {
      return (
        email: res.account!.email,
        displayName: res.account!.displayName,
        photoUrl: res.account!.photoUrl,
        error: null,
      );
    }
    return (email: null, displayName: null, photoUrl: null, error: res.error);
  }

  /// Launches the real Google Accounts OAuth 2.0 screen in the default browser
  /// via loopback HTTP server (`http://127.0.0.1:<port>`), requiring no Google Play Services.
  Future<({String? email, String? displayName, String? photoUrl, String? error})>
      _signInWithBrowserOAuthLoopback({bool includeDriveScopes = false}) async {
    final clientId = desktopOAuthClientId.trim();
    final clientSecret = desktopOAuthClientSecret.trim();
    if (clientId.isEmpty) {
      return (
        email: null,
        displayName: null,
        photoUrl: null,
        error:
            'Google Cloud Desktop OAuth Client ID is not configured yet. Expand "Google Cloud OAuth Setup" to paste your Desktop Client ID & Secret, or continue locally.'
      );
    }

    if (debugBrowserOAuthHandler != null) {
      final testAuthUri = buildBrowserOAuthUri(
        clientId: clientId,
        redirectUri: 'http://127.0.0.1:0',
        includeDriveScopes: includeDriveScopes,
      );
      lastBrowserOAuthUri = testAuthUri;
      return debugBrowserOAuthHandler!(
        testAuthUri,
        includeDriveScopes: includeDriveScopes,
      );
    }

    HttpServer? server;
    try {
      server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      final redirectUri = 'http://127.0.0.1:${server.port}';
      final authUri = buildBrowserOAuthUri(
        clientId: clientId,
        redirectUri: redirectUri,
        includeDriveScopes: includeDriveScopes,
      );
      lastBrowserOAuthUri = authUri;

      if (Platform.isWindows) {
        // Avoid `cmd /c start`, which splits the OAuth URL at `&` and drops
        // `redirect_uri` / `response_type`, causing Google `invalid_request`.
        final safeUrl = authUri.toString().replaceAll("'", "''");
        await Process.start(
          'powershell',
          [
            '-NoProfile',
            '-NonInteractive',
            '-WindowStyle',
            'Hidden',
            '-Command',
            "Start-Process -FilePath '$safeUrl'",
          ],
          runInShell: false,
        );
      } else if (Platform.isAndroid) {
        await const MethodChannel('vocab_bank/tts').invokeMethod(
          'openBrowserUrl',
          {'url': authUri.toString()},
        );
      }

      final deadline = DateTime.now().add(const Duration(minutes: 2));
      final iterator = StreamIterator<HttpRequest>(server);
      HttpRequest? callbackRequest;
      try {
        while (true) {
          final remaining = deadline.difference(DateTime.now());
          if (remaining <= Duration.zero) {
            throw TimeoutException(
              'Google Sign-In timed out waiting for browser callback.',
            );
          }
          final hasNext = await iterator.moveNext().timeout(remaining);
          if (!hasNext) break;
          final req = iterator.current;
          if (req.uri.path == '/favicon.ico') {
            req.response.statusCode = HttpStatus.noContent;
            await req.response.close();
            continue;
          }
          callbackRequest = req;
          break;
        }
      } finally {
        await iterator.cancel();
      }
      if (callbackRequest == null) {
        await server.close();
        server = null;
        return (
          email: null,
          displayName: null,
          photoUrl: null,
          error: 'Google Sign-In server closed before receiving a response.'
        );
      }
      final request = callbackRequest;
      final code = request.uri.queryParameters['code'];
      final oauthErr = request.uri.queryParameters['error'];

      request.response.headers.contentType = ContentType.html;
      if (code != null && code.isNotEmpty) {
        request.response.write(
          '<html><body style="font-family:sans-serif;text-align:center;padding:48px;">'
          '<h2 style="color:#15803d;">Google Sign-In Successful</h2>'
          '<p>You can close this browser tab and return to English Grade 11.</p>'
          '</body></html>',
        );
      } else {
        request.response.write(
          '<html><body style="font-family:sans-serif;text-align:center;padding:48px;">'
          '<h2 style="color:#b91c1c;">Google Sign-In Did Not Complete</h2>'
          '<p>${oauthErr ?? 'Canceled by user'}</p>'
          '</body></html>',
        );
      }
      await request.response.close();
      await server.close();
      server = null;

      if (code == null || code.isEmpty) {
        return (
          email: null,
          displayName: null,
          photoUrl: null,
          error: oauthErr != null
              ? 'Google OAuth error: $oauthErr'
              : 'Google Sign-In was canceled in browser.'
        );
      }

      final httpClient = HttpClient()
        ..connectionTimeout = const Duration(seconds: 10);
      try {
        final tokenResult = await _postOAuthTokenRequest({
          'code': code,
          'client_id': clientId,
          if (clientSecret.isNotEmpty) 'client_secret': clientSecret,
          'redirect_uri': redirectUri,
          'grant_type': 'authorization_code',
        }, client: httpClient);
        if (tokenResult.statusCode != 200) {
          return (
            email: null,
            displayName: null,
            photoUrl: null,
            error:
                'Google token exchange failed (${tokenResult.statusCode}): ${tokenResult.body}'
          );
        }
        final tokenJson = jsonDecode(tokenResult.body) as Map<String, dynamic>;
        final accessToken = tokenJson['access_token']?.toString() ?? '';
        if (accessToken.isEmpty) {
          return (
            email: null,
            displayName: null,
            photoUrl: null,
            error: 'Google OAuth returned an empty access token.'
          );
        }
        final returnedRefreshToken =
            tokenJson['refresh_token']?.toString() ?? '';
        final expiresInSec =
            (tokenJson['expires_in'] as num?)?.toInt() ?? 3600;
        final grantedScope = tokenJson['scope']?.toString().trim() ?? '';

        final userReq = await httpClient.getUrl(
          Uri.https('www.googleapis.com', '/oauth2/v2/userinfo'),
        );
        userReq.headers.set('Authorization', 'Bearer $accessToken');
        final userResp =
            await userReq.close().timeout(const Duration(seconds: 10));
        final userBody = await userResp.transform(utf8.decoder).join();
        if (userResp.statusCode != 200) {
          return (
            email: null,
            displayName: null,
            photoUrl: null,
            error: 'Failed to read Google account profile (${userResp.statusCode}).'
          );
        }
        final userJson = jsonDecode(userBody) as Map<String, dynamic>;
        final email = userJson['email']?.toString();
        final cleanEmail = (email ?? '').trim();
        final prevTokens = await _loadGoogleAuthTokens();
        final prevEmail = (prevTokens?['email']?.toString() ?? '').trim();
        final prevRefresh =
            (prevTokens?['refresh_token']?.toString() ?? '').trim();
        final effectiveRefresh = returnedRefreshToken.isNotEmpty
            ? returnedRefreshToken
            : (cleanEmail.isNotEmpty &&
                    prevEmail.toLowerCase() == cleanEmail.toLowerCase()
                ? prevRefresh
                : '');
        final fallbackScope = includeDriveScopes
            ? _googleDriveOAuthScopes
            : _googleIdentityOAuthScopes;
        await _saveGoogleAuthTokens({
          'email': cleanEmail,
          'access_token': accessToken,
          if (effectiveRefresh.isNotEmpty) 'refresh_token': effectiveRefresh,
          'expires_at_ms':
              DateTime.now().millisecondsSinceEpoch + expiresInSec * 1000,
          'scope': grantedScope.isNotEmpty ? grantedScope : fallbackScope,
          'token_type': tokenJson['token_type']?.toString() ?? 'Bearer',
          'client_id': clientId,
          'updated_at': DateTime.now().toIso8601String(),
        });
        _lastDriveAuthError = null;
        return (
          email: email,
          displayName: userJson['name']?.toString(),
          photoUrl: userJson['picture']?.toString(),
          error: null,
        );
      } finally {
        httpClient.close();
      }
    } catch (e) {
      try {
        await server?.close(force: true);
      } catch (_) {}
      return (email: null, displayName: null, photoUrl: null, error: e.toString());
    }
  }

  Future<({GoogleSignInAccount? account, String? error})>
      signInWithGoogleDetailed({bool includeDriveScopes = false}) async {
    if (Platform.isWindows) {
      return (
        account: null,
        error:
            'Use Desktop browser OAuth (`signInWithGoogleAccountInfo`) on Windows.'
      );
    }
    try {
      final signInClient =
          includeDriveScopes ? _googleSignIn : _googleIdentitySignIn;
      final acc = await signInClient.signIn();
      currentAccount = acc;
      if (acc == null) {
        return (
          account: null,
          error: 'Google Sign-In was canceled before selecting an account.'
        );
      }
      return (account: acc, error: null);
    } catch (e) {
      final raw = e.toString();
      if (raw.contains('ApiException: 10')) {
        return (
          account: null,
          error:
              'Google OAuth is not configured for this APK yet (ApiException: 10 — register com.palsophakdiy.english_grade11_unit1 + SHA-1 in Google Cloud / Firebase).'
        );
      }
      return (account: null, error: raw);
    }
  }

  Future<GoogleSignInAccount?> signInWithGoogle() async {
    final res = await signInWithGoogleDetailed();
    return res.account;
  }

  Future<void> signOutGoogle() async {
    if (Platform.isAndroid || Platform.isIOS) {
      try {
        await _googleIdentitySignIn
            .signOut()
            .timeout(const Duration(seconds: 2));
      } catch (_) {}
      try {
        await _googleSignIn.signOut().timeout(const Duration(seconds: 2));
      } catch (_) {}
    }
    currentAccount = null;
    _lastDriveAuthError = null;
    await _deleteGoogleAuthTokens();
  }

  Future<Map<String, dynamic>?> _loadGoogleAuthTokens() async {
    try {
      final dir = await _appDir;
      final file = File('${dir.path}/$googleAuthTokensFileName');
      if (!await file.exists()) return null;
      final decoded = jsonDecode(await file.readAsString());
      if (decoded is Map<String, dynamic>) return decoded;
      if (decoded is Map) {
        return decoded.map((k, v) => MapEntry(k.toString(), v));
      }
    } catch (_) {}
    return null;
  }

  Future<void> _saveGoogleAuthTokens(Map<String, dynamic> tokens) async {
    try {
      final dir = await _appDir;
      final file = File('${dir.path}/$googleAuthTokensFileName');
      final tmpFile = File('${dir.path}/$googleAuthTokensFileName.tmp');
      final encoded = const JsonEncoder.withIndent('  ').convert(tokens);
      await tmpFile.writeAsString(encoded, flush: true);
      try {
        await tmpFile.rename(file.path);
      } catch (_) {
        await file.writeAsString(encoded, flush: true);
      }
    } catch (_) {}
  }

  Future<void> _deleteGoogleAuthTokens() async {
    try {
      if (debugDocsDirProvider != null) {
        final bankDir = Directory('${debugDocsDirProvider!().path}/unit1_book_bank');
        final file = File('${bankDir.path}/$googleAuthTokensFileName');
        if (file.existsSync()) file.deleteSync();
        final tmpFile = File('${bankDir.path}/$googleAuthTokensFileName.tmp');
        if (tmpFile.existsSync()) tmpFile.deleteSync();
        return;
      }
      final dir = await _appDir;
      final file = File('${dir.path}/$googleAuthTokensFileName');
      if (await file.exists()) {
        await file.delete();
      }
      final tmpFile = File('${dir.path}/$googleAuthTokensFileName.tmp');
      if (await tmpFile.exists()) {
        await tmpFile.delete();
      }
    } catch (_) {}
  }

  bool _tokenHasScope(Map<String, dynamic> tokens, String requiredScope) {
    final rawScope = (tokens['scope']?.toString() ?? '').trim();
    if (rawScope.isEmpty) return false;
    final granted = rawScope.split(RegExp(r'\s+')).toSet();
    return granted.contains(requiredScope) ||
        granted.contains(drive.DriveApi.driveScope);
  }

  /// Returns `true` when usable Google Drive OAuth credentials are stored locally.
  /// When [requireDriveScope] is true (default), tokens that only hold identity scopes
  /// (`openid email profile`) return `false` so personal Drive backup stays optional.
  Future<bool> hasStoredGoogleDriveTokens({bool requireDriveScope = true}) async {
    final tokens = await _loadGoogleAuthTokens();
    if (tokens == null) return false;
    if (requireDriveScope &&
        !_tokenHasScope(tokens, drive.DriveApi.driveAppdataScope) &&
        !_tokenHasScope(tokens, drive.DriveApi.driveFileScope)) {
      return false;
    }
    final access = (tokens['access_token']?.toString() ?? '').trim();
    final refresh = (tokens['refresh_token']?.toString() ?? '').trim();
    final expiresAtMs = (tokens['expires_at_ms'] as num?)?.toInt() ?? 0;
    final hasAccess = access.isNotEmpty &&
        expiresAtMs > DateTime.now().millisecondsSinceEpoch + 60000;
    return hasAccess || refresh.isNotEmpty;
  }

  /// Returns the email of the currently authorized Google Drive account, if any.
  Future<String?> getSignedInGoogleDriveEmail() async {
    final tokens = await _loadGoogleAuthTokens();
    final email = (tokens?['email']?.toString() ?? '').trim();
    if (email.isNotEmpty) return email;
    final nativeEmail = currentAccount?.email.trim() ?? '';
    return nativeEmail.isNotEmpty ? nativeEmail : null;
  }

  Future<Map<String, dynamic>?> _refreshStoredBrowserOAuthToken({
    bool force = false,
  }) {
    final existing = _refreshInFlight;
    if (existing != null) return existing;
    final future = _performTokenRefresh(force: force).whenComplete(() {
      _refreshInFlight = null;
    });
    _refreshInFlight = future;
    return future;
  }

  Future<({int statusCode, String body})> _postOAuthTokenRequest(
    Map<String, String> params, {
    HttpClient? client,
  }) async {
    final httpClient =
        client ?? (HttpClient()..connectionTimeout = const Duration(seconds: 10));
    try {
      final req = await httpClient.postUrl(
        Uri.https('oauth2.googleapis.com', '/token'),
      );
      req.headers.contentType = ContentType(
        'application',
        'x-www-form-urlencoded',
        charset: 'utf-8',
      );
      req.write(Uri(queryParameters: params).query);
      final resp = await req.close().timeout(const Duration(seconds: 10));
      final body = await resp.transform(utf8.decoder).join();
      return (statusCode: resp.statusCode, body: body);
    } finally {
      if (client == null) {
        httpClient.close();
      }
    }
  }

  Future<Map<String, dynamic>?> _performTokenRefresh({
    bool force = false,
  }) async {
    try {
      final tokens = await _loadGoogleAuthTokens();
      if (tokens == null) return null;
      final nowMs = DateTime.now().millisecondsSinceEpoch;
      final existingAccess = tokens['access_token']?.toString() ?? '';
      final expiresAtMs = (tokens['expires_at_ms'] as num?)?.toInt() ?? 0;
      if (!force &&
          existingAccess.isNotEmpty &&
          expiresAtMs > nowMs + 60000) {
        return tokens;
      }
      final refreshToken = tokens['refresh_token']?.toString() ?? '';
      if (refreshToken.isEmpty) return null;

      final storedClientId = tokens['client_id']?.toString().trim() ?? '';
      final clientId = desktopOAuthClientId.trim().isNotEmpty
          ? desktopOAuthClientId.trim()
          : storedClientId;
      final clientSecret = desktopOAuthClientSecret.trim();
      if (clientId.isEmpty) return null;

      final tokenResult = await _postOAuthTokenRequest({
        'client_id': clientId,
        if (clientSecret.isNotEmpty) 'client_secret': clientSecret,
        'refresh_token': refreshToken,
        'grant_type': 'refresh_token',
      });
      if (tokenResult.statusCode == 200) {
        final json = jsonDecode(tokenResult.body) as Map<String, dynamic>;
        final newAccess = json['access_token']?.toString() ?? '';
        if (newAccess.isEmpty) return null;
        final expiresInSec = (json['expires_in'] as num?)?.toInt() ?? 3600;
        final rotatedRefresh = json['refresh_token']?.toString() ?? '';
        final updated = Map<String, dynamic>.from(tokens)
          ..['access_token'] = newAccess
          ..['refresh_token'] =
              rotatedRefresh.isNotEmpty ? rotatedRefresh : refreshToken
          ..['expires_at_ms'] =
              DateTime.now().millisecondsSinceEpoch + expiresInSec * 1000
          ..['updated_at'] = DateTime.now().toIso8601String();
        if (json['scope'] is String &&
            (json['scope'] as String).trim().isNotEmpty) {
          updated['scope'] = (json['scope'] as String).trim();
        }
        await _saveGoogleAuthTokens(updated);
        _lastDriveAuthError = null;
        return updated;
      }
      if (tokenResult.statusCode == 400 || tokenResult.statusCode == 401) {
        try {
          final errJson = jsonDecode(tokenResult.body);
          if (errJson is Map && errJson['error'] == 'invalid_grant') {
            await _deleteGoogleAuthTokens();
          }
        } catch (_) {}
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  _BearerAuthClient _buildBearerClientFromTokens(Map<String, dynamic> tokens) {
    final accessToken = tokens['access_token']?.toString() ?? '';
    final expiresAtMs = (tokens['expires_at_ms'] as num?)?.toInt() ?? 0;
    return _BearerAuthClient(
      accessToken: accessToken,
      expiresAtMs: expiresAtMs,
      refreshToken: ({bool force = false}) async {
        final refreshed = await _refreshStoredBrowserOAuthToken(force: force);
        if (refreshed == null) return null;
        final nextAccess = refreshed['access_token']?.toString() ?? '';
        final nextExpiry = (refreshed['expires_at_ms'] as num?)?.toInt() ?? 0;
        if (nextAccess.isEmpty) return null;
        return (accessToken: nextAccess, expiresAtMs: nextExpiry);
      },
    );
  }

  Future<http.Client?> _getDriveApiClient({
    bool allowInteractive = false,
    String? requiredScope,
  }) async {
    _lastDriveAuthError = null;

    // 1. Stored Browser OAuth tokens (Windows & sideloaded Android APK)
    final stored = await _loadGoogleAuthTokens();
    if (stored != null) {
      final scopeOk =
          requiredScope == null || _tokenHasScope(stored, requiredScope);
      if (scopeOk) {
        final nowMs = DateTime.now().millisecondsSinceEpoch;
        final access = stored['access_token']?.toString() ?? '';
        final expiresAtMs = (stored['expires_at_ms'] as num?)?.toInt() ?? 0;
        if (access.isNotEmpty && expiresAtMs > nowMs + 60000) {
          return _buildBearerClientFromTokens(stored);
        }
        final refreshed = await _refreshStoredBrowserOAuthToken();
        if (refreshed != null &&
            (requiredScope == null ||
                _tokenHasScope(refreshed, requiredScope))) {
          return _buildBearerClientFromTokens(refreshed);
        }
      } else {
        _lastDriveAuthError =
            'Google Drive permission was not granted. Please sign in with Google again.';
      }
    }

    // 2. Non-Windows silent Play Services fallback (only if configured)
    if (!Platform.isWindows) {
      try {
        final account = currentAccount ??
            await _googleSignIn
                .signInSilently()
                .timeout(const Duration(seconds: 3), onTimeout: () => null);
        if (account != null) {
          currentAccount = account;
          final client = await _googleSignIn.authenticatedClient();
          if (client != null) return client;
        }
      } catch (_) {}
    }

    if (!allowInteractive) return null;

    // 3. Interactive sign-in (prefers browser loopback OAuth so Play Console is not needed)
    if (Platform.isWindows ||
        (Platform.isAndroid && desktopOAuthClientId.trim().isNotEmpty)) {
      final res = await _signInWithBrowserOAuthLoopback(
        includeDriveScopes: requiredScope != null,
      );
      if (res.error != null || res.email == null || res.email!.isEmpty) {
        _lastDriveAuthError = res.error ?? 'Google Sign-In was canceled.';
        return null;
      }
      final freshTokens = await _loadGoogleAuthTokens();
      if (freshTokens == null) {
        _lastDriveAuthError = 'Could not save Google OAuth session tokens.';
        return null;
      }
      if (requiredScope != null &&
          !_tokenHasScope(freshTokens, requiredScope)) {
        _lastDriveAuthError =
            'Google Drive permission was not granted during sign-in.';
        return null;
      }
      return _buildBearerClientFromTokens(freshTokens);
    }

    if (!Platform.isWindows) {
      try {
        final account = await _googleSignIn
            .signIn()
            .timeout(const Duration(seconds: 25), onTimeout: () => null);
        if (account != null) {
          currentAccount = account;
          final client = await _googleSignIn.authenticatedClient();
          if (client != null) return client;
        }
      } catch (e) {
        _lastDriveAuthError = e.toString();
      }
    }
    return null;
  }

  Future<Directory> get _appDir async {
    if (Platform.operatingSystem == 'web') {
      return Directory('/unit1_book_bank');
    }
    final dirPath = debugDocsDirProvider != null
        ? debugDocsDirProvider!().path
        : (await getApplicationDocumentsDirectory()).path;
    final bookDir = Directory('$dirPath/unit1_book_bank');
    if (!await bookDir.exists()) {
      await bookDir.create(recursive: true);
    }
    return bookDir;
  }

  Future<String> copyTeacherImageToBank(String sourcePath) async {
    if (sourcePath.isEmpty) return '';
    final sourceFile = File(sourcePath);
    if (!await sourceFile.exists()) return sourcePath;
    final dir = await _appDir;
    final imgDir = Directory('${dir.path}/images');
    if (!await imgDir.exists()) {
      await imgDir.create(recursive: true);
    }
    final ext = sourcePath.split('.').last;
    final fileName = 'img_${DateTime.now().millisecondsSinceEpoch}.$ext';
    final destFile = await sourceFile.copy('${imgDir.path}/$fileName');
    return destFile.path;
  }

  static const String _wikimediaUserAgent =
      'EnglishGrade11App/1.0 (https://github.com/englishgrade11; contact@englishgrade11.edu)';

  bool _isRasterPhotoUrl(String url) {
    final lower = url.trim().toLowerCase();
    if (lower.isEmpty) return false;
    if (lower.contains('.svg') ||
        lower.contains('pictogram') ||
        lower.contains('arasaac')) {
      return false;
    }
    return true;
  }

  /// Generates or fetches an online real photograph for a word or category cover using Wikimedia Commons & Wikipedia first.
  Future<String> generatePictureForWord(String word, {int variation = 0}) async {
    final trimmed = word.trim();
    if (trimmed.isEmpty) return '';
    final dir = await _appDir;
    final imgDir = Directory('${dir.path}/images');
    if (!await imgDir.exists()) {
      await imgDir.create(recursive: true);
    }
    final cleanWord = Uri.encodeComponent(trimmed);
    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 6)
      ..userAgent = _wikimediaUserAgent;

    bool isValidImageBytes(List<int> bytes) {
      if (bytes.length < 400) return false;
      final isPng = bytes[0] == 0x89 && bytes[1] == 0x50 && bytes[2] == 0x4E;
      final isJpg = bytes[0] == 0xFF && bytes[1] == 0xD8;
      final isWebp = bytes[0] == 0x52 && bytes[1] == 0x49 && bytes[2] == 0x46;
      return isPng || isJpg || isWebp;
    }

    Future<List<int>?> downloadBytes(Uri uri) async {
      try {
        final req = await client.getUrl(uri);
        req.headers.set(HttpHeaders.userAgentHeader, _wikimediaUserAgent);
        req.followRedirects = true;
        req.maxRedirects = 5;
        final resp =
            await req.close().timeout(const Duration(seconds: 7));
        if (resp.statusCode == 200) {
          final builder = BytesBuilder(copy: false);
          await for (final chunk in resp) {
            builder.add(chunk);
          }
          final data = builder.takeBytes();
          if (isValidImageBytes(data)) return data;
        }
      } catch (_) {}
      return null;
    }

    Future<String?> saveBytesAsImage(List<int> bytes, String ext) async {
      final fileName =
          'gen_${DateTime.now().millisecondsSinceEpoch}_$variation.$ext';
      final destFile = File('${imgDir.path}/$fileName');
      await destFile.writeAsBytes(bytes, flush: true);
      client.close();
      return destFile.path;
    }

    // Source 1 (Instant < 1–2s): Wikimedia Commons Bitmap Search API (gsrnamespace=6)
    try {
      final commonsUri = Uri.parse(
        'https://commons.wikimedia.org/w/api.php?action=query&generator=search'
        '&gsrnamespace=6&gsrsearch=${Uri.encodeComponent('filetype:bitmap $trimmed')}'
        '&gsrlimit=15&prop=imageinfo&iiprop=url&iiurlwidth=640&format=json',
      );
      final req = await client.getUrl(commonsUri);
      req.headers.set(HttpHeaders.userAgentHeader, _wikimediaUserAgent);
      final resp = await req.close().timeout(const Duration(seconds: 5));
      if (resp.statusCode == 200) {
        final jsonStr = await resp.transform(utf8.decoder).join();
        final decoded = jsonDecode(jsonStr) as Map<String, dynamic>;
        final pages = (decoded['query'] as Map<String, dynamic>?)?['pages']
            as Map<String, dynamic>?;
        if (pages != null && pages.isNotEmpty) {
          final urls = <String>[];
          for (final p in pages.values) {
            final infoList = (p as Map<String, dynamic>)['imageinfo']
                as List<dynamic>?;
            if (infoList != null && infoList.isNotEmpty) {
              final info = infoList.first as Map<String, dynamic>;
              final thumb = (info['thumburl'] ?? info['url']) as String?;
              if (thumb != null && _isRasterPhotoUrl(thumb)) {
                urls.add(thumb);
              }
            }
          }
          if (urls.isNotEmpty) {
            final attempts = urls.length < 4 ? urls.length : 4;
            for (int a = 0; a < attempts; a++) {
              final url = urls[(variation + a) % urls.length];
              final bytes = await downloadBytes(Uri.parse(url));
              if (bytes != null) {
                final ext = url.toLowerCase().endsWith('.png') ? 'png' : 'jpg';
                final saved = await saveBytesAsImage(bytes, ext);
                if (saved != null) return saved;
              }
            }
          }
        }
      }
    } catch (_) {}

    final candidateUrls = <String>[];

    // Source 2: Wikipedia REST Summary Thumbnail Lookup
    try {
      final summaryUri = Uri.parse(
        'https://en.wikipedia.org/api/rest_v1/page/summary/${Uri.encodeComponent(trimmed.replaceAll(' ', '_'))}',
      );
      final req = await client.getUrl(summaryUri);
      req.headers.set(HttpHeaders.userAgentHeader, _wikimediaUserAgent);
      final resp = await req.close().timeout(const Duration(seconds: 5));
      if (resp.statusCode == 200) {
        final jsonStr = await resp.transform(utf8.decoder).join();
        final decoded = jsonDecode(jsonStr) as Map<String, dynamic>;
        final thumb = (decoded['thumbnail'] as Map<String, dynamic>?)?['source']
            as String?;
        final orig =
            (decoded['originalimage'] as Map<String, dynamic>?)?['source']
                as String?;
        if (thumb != null && _isRasterPhotoUrl(thumb)) {
          candidateUrls.add(thumb);
        } else if (orig != null && _isRasterPhotoUrl(orig)) {
          candidateUrls.add(orig);
        }
      }
    } catch (_) {}

    // Source 3: Wikipedia PageImages Search API (real encyclopedic photographs only)
    try {
      final wikiUri = Uri.parse(
        'https://en.wikipedia.org/w/api.php?action=query&generator=search'
        '&gsrsearch=$cleanWord&gsrlimit=15&prop=pageimages&piprop=thumbnail'
        '&pithumbsize=600&format=json',
      );
      final req = await client.getUrl(wikiUri);
      req.headers.set(HttpHeaders.userAgentHeader, _wikimediaUserAgent);
      final resp = await req.close().timeout(const Duration(seconds: 5));
      if (resp.statusCode == 200) {
        final jsonStr = await resp.transform(utf8.decoder).join();
        final decoded = jsonDecode(jsonStr) as Map<String, dynamic>;
        final pages = (decoded['query'] as Map<String, dynamic>?)?['pages']
            as Map<String, dynamic>?;
        if (pages != null) {
          for (final p in pages.values) {
            final thumb = ((p as Map<String, dynamic>)['thumbnail']
                as Map<String, dynamic>?)?['source'] as String?;
            if (thumb != null && _isRasterPhotoUrl(thumb)) {
              candidateUrls.add(thumb);
            }
          }
        }
      }
    } catch (_) {}

    if (candidateUrls.isNotEmpty) {
      final total = candidateUrls.length;
      final maxAttempts = total < 4 ? total : 4;
      for (int attempt = 0; attempt < maxAttempts; attempt++) {
        final idx = (variation + attempt) % total;
        final url = candidateUrls[idx];
        final bytes = await downloadBytes(Uri.parse(url));
        if (bytes != null) {
          final ext = url.toLowerCase().endsWith('.png') ? 'png' : 'jpg';
          final saved = await saveBytesAsImage(bytes, ext);
          if (saved != null) return saved;
        }
      }
    }

    // Fallback: Real educational photograph prompt + Picsum
    final fallbackUrls = [
      'https://image.pollinations.ai/prompt/${Uri.encodeComponent('Real educational photograph of: $trimmed, natural lighting, sharp photography, no text')}?width=512&height=512&nologo=true&seed=${variation + DateTime.now().millisecond}',
      'https://picsum.photos/seed/$cleanWord-$variation/512/512',
    ];
    for (final fb in fallbackUrls) {
      try {
        final bytes = await downloadBytes(Uri.parse(fb));
        if (bytes != null) {
          final saved = await saveBytesAsImage(bytes, 'jpg');
          if (saved != null) return saved;
        }
      } catch (_) {}
    }

    client.close();
    return '';
  }

  // --- Units Config (Bold & Editable Unit Titles & Cover Images) ---
  String _extractUnitTopicFromTitle(String title) {
    final trimmed = title.trim();
    if (RegExp(
      r'^UNIT\s+\d+[A-Z]?\s*(?:[—\-:]\s*)?$',
      caseSensitive: false,
    ).hasMatch(trimmed)) {
      return '';
    }
    final cleaned = trimmed
        .replaceFirst(
          RegExp(r'^UNIT\s+\d+[A-Z]?\s*[—\-:]\s*', caseSensitive: false),
          '',
        )
        .trim();
    return cleaned.isNotEmpty ? cleaned : trimmed;
  }

  Future<List<BookUnitConfig>> loadUnitsConfigLocally() async {
    final dir = await _appDir;
    final file = File('${dir.path}/$unitsConfigFileName');
    if (!await file.exists()) {
      final seeded = BookContentSeed.seedUnits();
      await saveUnitsConfigLocally(seeded);
      return seeded;
    }
    try {
      final decoded = jsonDecode(await file.readAsString()) as List<dynamic>;
      final list = decoded
          .map((e) => BookUnitConfig.fromJson(e as Map<String, dynamic>))
          .toList();
      if (list.isEmpty) {
        final seeded = BookContentSeed.seedUnits();
        await saveUnitsConfigLocally(seeded);
        return seeded;
      }
      bool changed = false;
      for (final u in list) {
        final resolved =
            _resolveCrossPlatformImagePath(u.coverImagePath, dir.path);
        if (resolved != u.coverImagePath) {
          u.coverImagePath = resolved;
          changed = true;
        }
      }

      final seededUnits = BookContentSeed.seedUnits();
      final seededById = <String, BookUnitConfig>{
        for (final su in seededUnits) su.unitId.trim().toUpperCase(): su,
      };

      // Merge any missing built-in seed units (e.g. Units 2A..35 on upgrade)
      final existingUnitIds =
          list.map((u) => u.unitId.trim().toUpperCase()).toSet();
      for (final su in seededUnits) {
        final uid = su.unitId.trim().toUpperCase();
        if (!existingUnitIds.contains(uid)) {
          list.add(su);
          existingUnitIds.add(uid);
          changed = true;
        }
      }

      final byId = <String, BookUnitConfig>{
        for (final u in list) u.unitId.trim().toUpperCase(): u,
      };

      final unit1A = byId['1A'];
      final topic1A = unit1A != null &&
              _extractUnitTopicFromTitle(unit1A.title).isNotEmpty
          ? _extractUnitTopicFromTitle(unit1A.title)
          : 'MEETING NEW FRIENDS';

      for (final u in list) {
        final uid = u.unitId.trim().toUpperCase();
        final su = seededById[uid];
        if (su != null &&
            (u.coverImagePath == 'assets/logo.png' ||
                (u.coverImagePath.startsWith('assets/starter_images/') &&
                    u.coverImagePath.endsWith('.png'))) &&
            su.coverImagePath != u.coverImagePath) {
          u.coverImagePath = su.coverImagePath;
          changed = true;
        }
        if (uid == '1B' &&
            u.title.toUpperCase().contains('DAILY ROUTINES')) {
          final expected1B = 'UNIT 1B — $topic1A';
          if (u.title != expected1B) {
            u.title = expected1B;
            changed = true;
          }
        }
        final bMatch = RegExp(r'^(\d+)B$').firstMatch(uid);
        if (bMatch != null) {
          final numPart = bMatch.group(1)!;
          final siblingA = byId['${numPart}A'];
          if (siblingA != null) {
            final bTopic = _extractUnitTopicFromTitle(u.title).toUpperCase();
            final aTopic = _extractUnitTopicFromTitle(siblingA.title);
            final aTopicUpper = aTopic.toUpperCase();
            if (aTopic.isNotEmpty &&
                (bTopic.isEmpty ||
                    bTopic == 'NEW LESSON TOPIC' ||
                    bTopic.contains('DAILY ROUTINES') ||
                    bTopic != aTopicUpper)) {
              final expectedTitle = 'UNIT $uid — $aTopic';
              if (u.title != expectedTitle) {
                u.title = expectedTitle;
                changed = true;
              }
            }
          }
        }
      }

      if (changed) {
        await saveUnitsConfigLocally(list);
      }
      return list;
    } catch (_) {
      return BookContentSeed.seedUnits();
    }
  }

  Future<void> _unitsWriteChain = Future.value();

  Future<void> saveUnitsConfigLocally(List<BookUnitConfig> units) async {
    final encoded = const JsonEncoder.withIndent('  ')
        .convert(units.map((u) => u.toJson()).toList());
    final op = _unitsWriteChain.then((_) async {
      final dir = await _appDir;
      final file = File('${dir.path}/$unitsConfigFileName');
      final tmpFile = File('${dir.path}/$unitsConfigFileName.tmp');
      try {
        await tmpFile.writeAsString(encoded, flush: true);
        await tmpFile.rename(file.path);
      } catch (_) {
        await file.writeAsString(encoded, flush: true);
        try {
          if (await tmpFile.exists()) {
            await tmpFile.delete();
          }
        } catch (_) {}
      }
    });
    _unitsWriteChain = op.catchError((_) {});
    return op;
  }

  // --- Read-Along Passages (All Units 1A..15B) ---
  Future<List<ReadAlongPassageModel>> loadReadAlongPassagesLocally() async {
    final dir = await _appDir;
    final file = File('${dir.path}/$readAlongFileName');
    if (!await file.exists()) {
      final seeded = BookContentSeed.seedReadAlongPassages();
      await saveReadAlongPassagesLocally(seeded);
      return seeded;
    }
    try {
      final decoded = jsonDecode(await file.readAsString()) as List<dynamic>;
      final list = decoded
          .map((e) =>
              ReadAlongPassageModel.fromJson(e as Map<String, dynamic>))
          .toList();
      if (list.isEmpty) {
        final seeded = BookContentSeed.seedReadAlongPassages();
        await saveReadAlongPassagesLocally(seeded);
        return seeded;
      }
      final seededPassages = BookContentSeed.seedReadAlongPassages();
      final existingIds = list.map((p) => p.id).toSet();
      bool changed = false;
      for (final sp in seededPassages) {
        if (!existingIds.contains(sp.id)) {
          list.add(sp);
          existingIds.add(sp.id);
          changed = true;
        }
      }
      if (changed) {
        await saveReadAlongPassagesLocally(list);
      }
      return list;
    } catch (_) {
      return BookContentSeed.seedReadAlongPassages();
    }
  }

  Future<void> saveReadAlongPassagesLocally(
      List<ReadAlongPassageModel> passages) async {
    final dir = await _appDir;
    final file = File('${dir.path}/$readAlongFileName');
    await file.writeAsString(
      const JsonEncoder.withIndent('  ')
          .convert(passages.map((p) => p.toJson()).toList()),
    );
  }

  // --- Unit Tests (2 Tests for 1A, 2 Tests for 1B; Grammar, Vocabulary, Pronunciation) ---
  Future<List<UnitTestModel>> loadUnitTestsLocally() async {
    final dir = await _appDir;
    final file = File('${dir.path}/$unitTestsFileName');
    if (!await file.exists()) {
      final seeded = BookContentSeed.seedUnitTests();
      await saveUnitTestsLocally(seeded);
      return seeded;
    }
    try {
      final decoded = jsonDecode(await file.readAsString()) as List<dynamic>;
      final tests = decoded
          .map((e) => UnitTestModel.fromJson(e as Map<String, dynamic>))
          .toList();
      if (tests.isEmpty) {
        final seeded = BookContentSeed.seedUnitTests();
        await saveUnitTestsLocally(seeded);
        return seeded;
      }

      final seededTests = BookContentSeed.seedUnitTests();
      bool upgraded = false;

      for (final t in tests) {
        UnitTestModel? seeded;
        for (final s in seededTests) {
          if (s.id == t.id) {
            seeded = s;
            break;
          }
        }
        if (seeded != null) {
          if (seeded.grammarQuestions.length > t.grammarQuestions.length) {
            final existingIds = t.grammarQuestions.map((q) => q.id).toSet();
            for (final sq in seeded.grammarQuestions) {
              if (!existingIds.contains(sq.id)) {
                t.grammarQuestions.add(sq);
                existingIds.add(sq.id);
                upgraded = true;
              }
            }
          }
          if (seeded.vocabularyQuestions.length >
              t.vocabularyQuestions.length) {
            final existingIds = t.vocabularyQuestions.map((q) => q.id).toSet();
            for (final sq in seeded.vocabularyQuestions) {
              if (!existingIds.contains(sq.id)) {
                t.vocabularyQuestions.add(sq);
                existingIds.add(sq.id);
                upgraded = true;
              }
            }
          }
          if (seeded.pronunciationWords.length >
              t.pronunciationWords.length) {
            final existingIds = t.pronunciationWords.map((w) => w.id).toSet();
            final existingWords = t.pronunciationWords
                .map((w) => w.word.trim().toLowerCase())
                .toSet();
            for (final sw in seeded.pronunciationWords) {
              if (!existingIds.contains(sw.id) &&
                  !existingWords.contains(sw.word.trim().toLowerCase())) {
                t.pronunciationWords.add(sw);
                existingIds.add(sw.id);
                existingWords.add(sw.word.trim().toLowerCase());
                upgraded = true;
              }
            }
          }
        }
      }

      for (final seeded in seededTests) {
        if (!tests.any((t) => t.id == seeded.id)) {
          tests.add(seeded);
          upgraded = true;
        }
      }

      for (final t in tests) {
        UnitTestModel? seeded;
        for (final s in seededTests) {
          if (s.id == t.id) {
            seeded = s;
            break;
          }
        }
        for (final w in t.pronunciationWords) {
          for (int i = 0; i < w.imagePaths.length; i++) {
            final resolved =
                _resolveCrossPlatformImagePath(w.imagePaths[i], dir.path);
            if (resolved != w.imagePaths[i]) {
              w.imagePaths[i] = resolved;
              upgraded = true;
            }
            if (w.imagePaths[i].startsWith('assets/starter_images/') &&
                w.imagePaths[i].toLowerCase().endsWith('.png') &&
                seeded != null) {
              for (final sw in seeded.pronunciationWords) {
                if ((sw.id == w.id ||
                        sw.word.trim().toLowerCase() ==
                            w.word.trim().toLowerCase()) &&
                    sw.imagePaths.isNotEmpty) {
                  w.imagePaths[i] = sw.imagePaths.first;
                  upgraded = true;
                  break;
                }
              }
            }
          }
        }
      }

      if (upgraded) {
        await saveUnitTestsLocally(tests);
      }
      return tests;
    } catch (_) {
      return BookContentSeed.seedUnitTests();
    }
  }

  Future<void> saveUnitTestsLocally(List<UnitTestModel> tests) async {
    final dir = await _appDir;
    final file = File('${dir.path}/$unitTestsFileName');
    await file.writeAsString(
      const JsonEncoder.withIndent('  ')
          .convert(tests.map((t) => t.toJson()).toList()),
    );
  }

  // --- Custom Data-Driven Game Specs (Teacher Overrides for Games 1–4) ---
  UnitDataGameSpec _resolveGameSpecImages(
    UnitDataGameSpec spec,
    String appDirPath, {
    required void Function() onChanged,
  }) {
    String? resolveOpt(String? raw) {
      if (raw == null || raw.isEmpty) return raw;
      final resolved = _resolveCrossPlatformImagePath(raw, appDirPath);
      if (resolved != raw) onChanged();
      return resolved;
    }

    return switch (spec) {
      SorterGameSpec() => spec,
      SentenceBuilderGameSpec() => spec,
      QuizDetectiveGameSpec() => QuizDetectiveGameSpec(
          title: spec.title,
          subtitle: spec.subtitle,
          instructions: spec.instructions,
          completionTitle: spec.completionTitle,
          completionSubtitle: spec.completionSubtitle,
          referenceBannerText: spec.referenceBannerText,
          referenceImageAsset: resolveOpt(spec.referenceImageAsset),
          items: [
            for (final item in spec.items)
              QuizDetectiveItem(
                clueText: item.clueText,
                promptImageAsset: resolveOpt(item.promptImageAsset),
                question: item.question,
                choices: item.choices,
                correctIndex: item.correctIndex,
                explanation: item.explanation,
                spokenText: item.spokenText,
                voiceGender: item.voiceGender,
              ),
          ],
        ),
      WordScrambleGameSpec() => WordScrambleGameSpec(
          title: spec.title,
          subtitle: spec.subtitle,
          instructions: spec.instructions,
          completionTitle: spec.completionTitle,
          completionSubtitle: spec.completionSubtitle,
          items: [
            for (final item in spec.items)
              WordScrambleItem(
                targetWord: item.targetWord,
                scrambledLetters: item.scrambledLetters,
                clue: item.clue,
                meaning: item.meaning,
                imageAsset: resolveOpt(item.imageAsset),
                iconName: item.iconName,
                showFirstLetterCue: item.showFirstLetterCue,
                hint: item.hint,
              ),
          ],
        ),
    };
  }

  /// Loads teacher-customized game specs keyed by `gameId` from `game_specs.json`.
  /// Returns an empty map when no overrides file exists yet or on parse error.
  Future<Map<String, UnitDataGameSpec>> loadGameSpecsLocally() async {
    final dir = await _appDir;
    final file = File('${dir.path}/$gameSpecsFileName');
    if (!await file.exists()) {
      return {};
    }
    try {
      final decoded = jsonDecode(await file.readAsString());
      if (decoded is! Map) return {};
      final rawMap = decoded.containsKey('gameSpecs') &&
              decoded['gameSpecs'] is Map &&
              decoded.length == 1
          ? decoded['gameSpecs'] as Map
          : decoded;
      final specs = <String, UnitDataGameSpec>{};
      bool changed = false;
      for (final entry in rawMap.entries) {
        final key = entry.key.toString();
        final value = entry.value;
        if (value is Map) {
          try {
            final parsed =
                UnitDataGameSpec.fromJson(Map<String, dynamic>.from(value));
            specs[key] = _resolveGameSpecImages(
              parsed,
              dir.path,
              onChanged: () => changed = true,
            );
          } catch (_) {}
        }
      }
      if (changed) {
        await saveGameSpecsLocally(specs);
      }
      return specs;
    } catch (_) {
      return {};
    }
  }

  /// Persists teacher-customized game specs keyed by `gameId` to `game_specs.json`.
  Future<void> saveGameSpecsLocally(Map<String, UnitDataGameSpec> specs) async {
    final dir = await _appDir;
    final file = File('${dir.path}/$gameSpecsFileName');
    final payload = <String, dynamic>{
      for (final entry in specs.entries) entry.key: entry.value.toJson(),
    };
    await file.writeAsString(
      const JsonEncoder.withIndent('  ').convert(payload),
    );
  }

  // --- Custom Lesson Tasks ---
  Future<List<CustomLessonTask>> loadCustomTasksLocally() async {
    final dir = await _appDir;
    final file = File('${dir.path}/$customTasksFileName');
    if (!await file.exists()) {
      return [];
    }
    try {
      final decoded = jsonDecode(await file.readAsString()) as List<dynamic>;
      return decoded
          .map((e) => CustomLessonTask.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveCustomTasksLocally(List<CustomLessonTask> tasks) async {
    final dir = await _appDir;
    final file = File('${dir.path}/$customTasksFileName');
    final tmpFile = File('${dir.path}/$customTasksFileName.tmp');
    final payload = tasks.map((t) => t.toJson()).toList();
    final encoded = const JsonEncoder.withIndent('  ').convert(payload);
    try {
      await tmpFile.writeAsString(encoded, flush: true);
      if (await file.exists()) {
        try {
          await tmpFile.rename(file.path);
        } catch (_) {
          await file.writeAsString(encoded, flush: true);
          if (await tmpFile.exists()) {
            try {
              await tmpFile.delete();
            } catch (_) {}
          }
        }
      } else {
        await tmpFile.rename(file.path);
      }
    } catch (_) {
      await file.writeAsString(encoded, flush: true);
    }
  }

  // --- Unlocked Units (Units 1..35, with Units 1..3 unlocked by default) ---
  Future<List<int>> loadUnlockedUnitsLocally() async {
    final dir = await _appDir;
    final file = File('${dir.path}/$unlockedUnitsFileName');
    if (!await file.exists()) {
      return [1, 2, 3];
    }
    try {
      final decoded = jsonDecode(await file.readAsString()) as List<dynamic>;
      final list = decoded
          .map((e) => (e as num).toInt())
          .where((n) => n >= 1 && n <= 35)
          .toSet();
      list.addAll([1, 2, 3]);
      final res = list.toList()..sort();
      return res;
    } catch (_) {
      return [1, 2, 3];
    }
  }

  Future<void> saveUnlockedUnitsLocally(List<int> units) async {
    final set = units.toSet()..addAll([1, 2, 3]);
    final sorted = set.toList()..sort();
    final dir = await _appDir;
    final file = File('${dir.path}/$unlockedUnitsFileName');
    final tmpFile = File('${dir.path}/$unlockedUnitsFileName.tmp');
    final encoded = jsonEncode(sorted);
    try {
      await tmpFile.writeAsString(encoded, flush: true);
      if (await file.exists()) {
        try {
          await tmpFile.rename(file.path);
        } catch (_) {
          await file.writeAsString(encoded, flush: true);
          if (await tmpFile.exists()) {
            try {
              await tmpFile.delete();
            } catch (_) {}
          }
        }
      } else {
        await tmpFile.rename(file.path);
      }
    } catch (_) {
      await file.writeAsString(encoded, flush: true);
    }
  }

  // --- Class Student Roster ---
  Future<List<String>> loadClassRosterLocally() async {
    final dir = await _appDir;
    final file = File('${dir.path}/$rosterFileName');
    if (!await file.exists()) {
      return [];
    }
    try {
      final decoded = jsonDecode(await file.readAsString()) as List<dynamic>;
      final list = decoded
          .map((e) => e.toString().trim())
          .where((s) => s.isNotEmpty)
          .toSet()
          .toList();
      return list;
    } catch (_) {
      return [];
    }
  }

  Future<void> saveClassRosterLocally(List<String> roster) async {
    final dir = await _appDir;
    final file = File('${dir.path}/$rosterFileName');
    await file.writeAsString(
      const JsonEncoder.withIndent('  ').convert(roster.toSet().toList()),
    );
  }

  // --- Homework Assignments & Student Notifications ---
  Future<List<HomeworkAssignment>> loadHomeworksLocally() async {
    final dir = await _appDir;
    final file = File('${dir.path}/$homeworksFileName');
    if (!await file.exists()) return [];
    try {
      final decoded = jsonDecode(await file.readAsString()) as List<dynamic>;
      final list = decoded
          .map((e) => HomeworkAssignment.fromJson(e as Map<String, dynamic>))
          .toList();
      list.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return list;
    } catch (_) {
      return [];
    }
  }

  List<HomeworkAssignment> mergeHomeworks(
    List<HomeworkAssignment> a,
    List<HomeworkAssignment> b,
  ) {
    final map = <String, HomeworkAssignment>{};
    for (final hw in [...a, ...b]) {
      map[hw.id] = hw;
    }
    final list = map.values.toList()
      ..sort((x, y) => y.createdAt.compareTo(x.createdAt));
    return list;
  }

  Future<void> saveHomeworksLocally(
    List<HomeworkAssignment> homeworks, {
    bool publishToCloud = true,
  }) async {
    homeworks.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    final dir = await _appDir;
    final file = File('${dir.path}/$homeworksFileName');
    await file.writeAsString(
      const JsonEncoder.withIndent('  ')
          .convert(homeworks.map((h) => h.toJson()).toList()),
    );
    if (publishToCloud) {
      publishHomeworksToCloud(homeworks);
    }
  }

  Future<void> publishHomeworksToCloud(
      List<HomeworkAssignment> homeworks) async {
    try {
      final client = HttpClient()
        ..connectionTimeout = const Duration(seconds: 6);
      final uri = Uri.parse('https://ntfy.sh/$cloudHomeworkTopic');
      final req = await client.postUrl(uri);
      req.headers.contentType = ContentType.json;
      final payload = jsonEncode({
        'type': 'unit1_homeworks_v3',
        'updatedAt': DateTime.now().toIso8601String(),
        'homeworks': homeworks.map((h) => h.toJson()).toList(),
      });
      req.write(payload);
      final resp = await req.close();
      await resp.drain<void>();
      client.close();
    } catch (_) {}
  }

  Future<List<HomeworkAssignment>> syncHomeworksFromCloud({
    String? teacherIpHint,
  }) async {
    var local = await loadHomeworksLocally();

    // 1. Try Teacher Wi-Fi Server (hint -> cached -> UDP discovery)
    final candidateIps = <String>[
      if (_cachedTeacherWifiIp.isNotEmpty) _cachedTeacherWifiIp,
      if (teacherIpHint != null && teacherIpHint.trim().isNotEmpty)
        teacherIpHint.trim(),
    ];
    if (candidateIps.isEmpty && !Platform.isWindows) {
      candidateIps.addAll(await _discoverTeacherWifiIpsUdp());
    }
    var syncedFromLan = false;
    for (final ip in candidateIps.toSet()) {
      try {
        final client = HttpClient()
          ..connectionTimeout = const Duration(seconds: 2);
        final req = await client.getUrl(
          Uri.parse('http://$ip:$wifiSyncHttpPort/homeworks.json'),
        );
        final resp = await req.close().timeout(const Duration(seconds: 3));
        if (resp.statusCode == 200) {
          final body = await resp.transform(utf8.decoder).join();
          final rawList = jsonDecode(body) as List<dynamic>;
          final remote = rawList
              .map((e) =>
                  HomeworkAssignment.fromJson(e as Map<String, dynamic>))
              .toList()
            ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
          _cachedTeacherWifiIp = ip;
          local = remote;
          await saveHomeworksLocally(local, publishToCloud: false);
          syncedFromLan = true;
          client.close();
          break;
        }
        client.close();
      } catch (_) {}
    }
    if (syncedFromLan) {
      return local;
    }

    // 2. Poll Cloud Relay topic (latest snapshot reflects additions & deletions)
    try {
      final client = HttpClient()
        ..connectionTimeout = const Duration(seconds: 6);
      final uri = Uri.parse(
        'https://ntfy.sh/$cloudHomeworkTopic/json?poll=1&since=72h',
      );
      final req = await client.getUrl(uri);
      final resp = await req.close().timeout(const Duration(seconds: 6));
      if (resp.statusCode == 200) {
        final body = await resp.transform(utf8.decoder).join();
        final lines = body
            .split('\n')
            .map((l) => l.trim())
            .where((l) => l.isNotEmpty)
            .toList();
        for (final line in lines.reversed) {
          try {
            final msgObj = jsonDecode(line) as Map<String, dynamic>;
            final msgStr = msgObj['message'] as String?;
            if (msgStr != null && msgStr.startsWith('{')) {
              final data = jsonDecode(msgStr) as Map<String, dynamic>;
              final rawList = data['homeworks'] as List<dynamic>?;
              if (rawList != null) {
                final remote = rawList
                    .map((e) =>
                        HomeworkAssignment.fromJson(e as Map<String, dynamic>))
                    .toList()
                  ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
                local = remote;
                await saveHomeworksLocally(local, publishToCloud: false);
                break;
              }
            }
          } catch (_) {}
        }
      }
      client.close();
    } catch (_) {}
    return local;
  }

  // --- Student Submissions & Live Teacher Notifications ---
  Future<List<StudentSubmissionRecord>> loadSubmissionsLocally() async {
    final dir = await _appDir;
    final file = File('${dir.path}/$submissionsFileName');
    if (!await file.exists()) return [];
    try {
      final decoded = jsonDecode(await file.readAsString()) as List<dynamic>;
      final list = decoded
          .map((e) =>
              StudentSubmissionRecord.fromJson(e as Map<String, dynamic>))
          .toList();
      list.sort((a, b) => b.submittedAt.compareTo(a.submittedAt));
      return list;
    } catch (_) {
      return [];
    }
  }

  List<StudentSubmissionRecord> mergeSubmissions(
    List<StudentSubmissionRecord> existing,
    List<StudentSubmissionRecord> incoming, {
    List<StudentSubmissionRecord>? newlyDiscoveredOut,
  }) {
    final map = <String, StudentSubmissionRecord>{};
    for (final s in existing) {
      map[s.id] = s;
    }
    for (final s in incoming) {
      if (!map.containsKey(s.id)) {
        newlyDiscoveredOut?.add(s);
        map[s.id] = s;
      } else {
        // Preserve seenByTeacher if already seen locally
        if (map[s.id]!.seenByTeacher) {
          s.seenByTeacher = true;
        }
        map[s.id] = s;
      }
    }
    final list = map.values.toList()
      ..sort((a, b) => b.submittedAt.compareTo(a.submittedAt));
    return list;
  }

  Future<void> saveSubmissionsLocally(
      List<StudentSubmissionRecord> submissions) async {
    submissions.sort((a, b) => b.submittedAt.compareTo(a.submittedAt));
    final dir = await _appDir;
    final file = File('${dir.path}/$submissionsFileName');
    await file.writeAsString(
      const JsonEncoder.withIndent('  ')
          .convert(submissions.map((s) => s.toJson()).toList()),
    );
  }

  /// Called when a student finishes a Test, Homework, Game, or Exercise.
  /// Saves locally and immediately notifies the Teacher .exe via Local Wi-Fi + Cloud Relay!
  Future<void> recordAndPublishStudentSubmission(
    StudentSubmissionRecord record, {
    String? teacherIpHint,
  }) async {
    final current = await loadSubmissionsLocally();
    final updated = mergeSubmissions(current, [record]);
    await saveSubmissionsLocally(updated);

    // 1. Send directly to Teacher Wi-Fi Server if on same network (native mobile/desktop).
    // Uses hint -> cached LAN IP -> UDP auto-discovery so phones on school/home Wi-Fi
    // deliver homework straight to the Teacher PC even if ntfy.sh is rate-limited.
    if (!kIsWeb) {
      final candidateIps = <String>[
        if (teacherIpHint != null && teacherIpHint.trim().isNotEmpty)
          teacherIpHint.trim(),
        if (_cachedTeacherWifiIp.isNotEmpty) _cachedTeacherWifiIp,
      ];
      if (candidateIps.isEmpty && !Platform.isWindows) {
        try {
          candidateIps.addAll(await _discoverTeacherWifiIpsUdp());
        } catch (_) {}
      }
      for (final ip in candidateIps.toSet()) {
        try {
          final uri = Uri.parse('http://$ip:$wifiSyncHttpPort/submit_homework');
          final resp = await http
              .post(
                uri,
                headers: {'Content-Type': 'application/json; charset=utf-8'},
                body: jsonEncode(record.toJson()),
              )
              .timeout(const Duration(seconds: 3));
          if (resp.statusCode >= 200 && resp.statusCode < 300) {
            _cachedTeacherWifiIp = ip;
            break;
          }
        } catch (_) {}
      }
    }

    // 2. Publish to Cloud Submissions Relay so Teacher .exe receives notification anywhere!
    // Uses text/plain JSON body to avoid unnecessary Web CORS preflight on ntfy.sh.
    try {
      final uri = Uri.parse('https://ntfy.sh/$cloudSubmissionsTopic');
      final payload = jsonEncode({
        'type': 'unit1_submission_v3',
        'submission': record.toJson(),
      });
      await http
          .post(
            uri,
            headers: {'Content-Type': 'text/plain; charset=utf-8'},
            body: payload,
          )
          .timeout(const Duration(seconds: 8));
    } catch (_) {}
  }

  /// Sends a lightweight online presence heartbeat from a student device to both
  /// the Teacher PC Wi-Fi server (if configured) and the free Internet Cloud Relay.
  Future<void> sendStudentPresenceHeartbeat({
    required String studentName,
    required String studentClass,
    required String deviceId,
    required String platform,
    required String activity,
    String? teacherIpHint,
  }) async {
    final trimmedName = studentName.trim();
    if (trimmedName.isEmpty) return;
    final record = StudentPresenceRecord(
      studentName: trimmedName,
      studentClass: studentClass.trim(),
      deviceId: deviceId.trim(),
      platform: platform.trim(),
      activity: activity.trim().isEmpty ? 'Home' : activity.trim(),
      lastSeenMs: DateTime.now().millisecondsSinceEpoch,
    );

    // 1. Send directly to Teacher PC Local Wi-Fi Server if on school LAN (native only)
    bool sentOverLan = false;
    if (!kIsWeb) {
      final lanIp = (teacherIpHint != null && teacherIpHint.trim().isNotEmpty)
          ? teacherIpHint.trim()
          : _cachedTeacherWifiIp.trim();
      if (lanIp.isNotEmpty) {
        try {
          final uri = Uri.parse(
            'http://$lanIp:$wifiSyncHttpPort/student_presence',
          );
          final resp = await http
              .post(
                uri,
                headers: {'Content-Type': 'application/json'},
                body: jsonEncode(record.toJson()),
              )
              .timeout(const Duration(seconds: 2));
          if (resp.statusCode >= 200 && resp.statusCode < 300) {
            sentOverLan = true;
          }
        } catch (_) {}
      }
    }

    // 2. Skip cloud presence POST when already connected over local Wi-Fi so we
    // never burn through ntfy.sh's daily free publish quota needed for homework submissions.
    if (sentOverLan) return;
    try {
      final uri = Uri.parse('https://ntfy.sh/$cloudPresenceTopic');
      await http
          .post(
            uri,
            headers: {'Content-Type': 'text/plain; charset=utf-8'},
            body: jsonEncode({
              'type': 'unit1_presence_v1',
              'presence': record.toJson(),
            }),
          )
          .timeout(const Duration(seconds: 5));
    } catch (_) {}
  }

  /// Fetches recent student heartbeats from the Cloud Presence Relay so the
  /// Teacher Windows .exe can see who is currently online in real time.
  Future<List<StudentPresenceRecord>> fetchOnlineStudentsFromCloud({
    int windowMinutes = 10,
  }) async {
    final byKey = <String, StudentPresenceRecord>{};
    try {
      final uri = Uri.parse(
        'https://ntfy.sh/$cloudPresenceTopic/json?poll=1&since=${windowMinutes}m',
      );
      final resp = await http.get(uri).timeout(const Duration(seconds: 6));
      if (resp.statusCode == 200 && resp.body.isNotEmpty) {
        final lines = resp.body
            .split('\n')
            .map((l) => l.trim())
            .where((l) => l.isNotEmpty);
        for (final line in lines) {
          try {
            final msgObj = jsonDecode(line) as Map<String, dynamic>;
            final msgStr = msgObj['message'] as String?;
            if (msgStr != null && msgStr.startsWith('{')) {
              final data = jsonDecode(msgStr) as Map<String, dynamic>;
              final raw = data['presence'];
              if (raw is Map<String, dynamic>) {
                final rec = StudentPresenceRecord.fromJson(raw);
                if (rec.studentName.trim().isNotEmpty) {
                  final key = rec.studentName.trim().toLowerCase();
                  final existing = byKey[key];
                  if (existing == null || rec.lastSeenMs >= existing.lastSeenMs) {
                    byKey[key] = rec;
                  }
                }
              }
            }
          } catch (_) {}
        }
      }
    } catch (_) {}
    final list = byKey.values.toList()
      ..sort((a, b) => b.lastSeenMs.compareTo(a.lastSeenMs));
    return list;
  }

  /// Polls the Cloud Submissions Relay and merges any new student submissions,
  /// returning newly arrived submissions so the Teacher .exe can pop up live alerts!
  Future<List<StudentSubmissionRecord>> syncSubmissionsFromCloud({
    List<StudentSubmissionRecord>? newSubmissionsOut,
  }) async {
    var local = await loadSubmissionsLocally();
    try {
      final client = HttpClient()
        ..connectionTimeout = const Duration(seconds: 6);
      final uri = Uri.parse(
        'https://ntfy.sh/$cloudSubmissionsTopic/json?poll=1&since=72h',
      );
      final req = await client.getUrl(uri);
      final resp = await req.close().timeout(const Duration(seconds: 6));
      if (resp.statusCode == 200) {
        final body = await resp.transform(utf8.decoder).join();
        final lines = body
            .split('\n')
            .map((l) => l.trim())
            .where((l) => l.isNotEmpty);
        final incoming = <StudentSubmissionRecord>[];
        for (final line in lines) {
          try {
            final msgObj = jsonDecode(line) as Map<String, dynamic>;
            final msgStr = msgObj['message'] as String?;
            if (msgStr != null && msgStr.startsWith('{')) {
              final data = jsonDecode(msgStr) as Map<String, dynamic>;
              if (data['submission'] is Map<String, dynamic>) {
                incoming.add(
                  StudentSubmissionRecord.fromJson(
                      data['submission'] as Map<String, dynamic>),
                );
              } else if (data['submissions'] is List) {
                for (final item in data['submissions'] as List) {
                  incoming.add(
                    StudentSubmissionRecord.fromJson(
                        item as Map<String, dynamic>),
                  );
                }
              }
            }
          } catch (_) {}
        }
        if (incoming.isNotEmpty) {
          local = mergeSubmissions(
            local,
            incoming,
            newlyDiscoveredOut: newSubmissionsOut,
          );
          await saveSubmissionsLocally(local);
        }
      }
      client.close();
    } catch (_) {}
    return local;
  }

  // --- Categories & Leaderboard ---
  Future<void> saveCategoriesLocally(List<VocabCategory> categories) async {
    final dir = await _appDir;
    final file = File('${dir.path}/$manifestFileName');
    final jsonString = const JsonEncoder.withIndent('  ')
        .convert(categories.map((c) => c.toJson()).toList());
    await file.writeAsString(jsonString);
  }

  Future<Map<String, String>> loadDeletedStudentsMap() async {
    final dir = await _appDir;
    final file = File('${dir.path}/$deletedStudentsFileName');
    if (!await file.exists()) return {};
    try {
      final decoded = jsonDecode(await file.readAsString());
      if (decoded is Map) {
        return decoded.map(
          (k, v) => MapEntry(k.toString().toLowerCase(), v?.toString() ?? ''),
        );
      }
      return {};
    } catch (_) {
      return {};
    }
  }

  Future<void> saveDeletedStudentsMap(Map<String, String> map) async {
    final dir = await _appDir;
    final file = File('${dir.path}/$deletedStudentsFileName');
    await file.writeAsString(const JsonEncoder.withIndent('  ').convert(map));
  }

  Future<void> recordDeletedStudent(String name) async {
    final key = name.trim().toLowerCase();
    if (key.isEmpty) return;
    final map = await loadDeletedStudentsMap();
    map[key] = DateTime.now().toIso8601String();
    await saveDeletedStudentsMap(map);
  }

  Future<void> recordClearAllStudents() async {
    final map = await loadDeletedStudentsMap();
    map['__cleared_all_before__'] = DateTime.now().toIso8601String();
    await saveDeletedStudentsMap(map);
  }

  List<LeaderboardEntry> purgeDeletedEntries(
    List<LeaderboardEntry> list,
    Map<String, String> deletedMap,
  ) {
    if (deletedMap.isEmpty) return list;
    final clearedAllStr = deletedMap['__cleared_all_before__'];
    final clearedAllAt =
        clearedAllStr != null ? DateTime.tryParse(clearedAllStr) : null;
    return list.where((entry) {
      final key = entry.studentName.trim().toLowerCase();
      if (key.isEmpty) return false;
      if (clearedAllAt != null && !entry.updatedAt.isAfter(clearedAllAt)) {
        return false;
      }
      final delStr = deletedMap[key];
      if (delStr != null) {
        final delAt = DateTime.tryParse(delStr);
        if (delAt != null && !entry.updatedAt.isAfter(delAt)) {
          return false;
        }
      }
      return true;
    }).toList();
  }

  List<LeaderboardEntry> mergeLeaderboards(
    List<LeaderboardEntry> a,
    List<LeaderboardEntry> b, {
    Map<String, String>? deletedMap,
  }) {
    final map = <String, LeaderboardEntry>{};
    for (final entry in [...a, ...b]) {
      final key = entry.studentName.trim().toLowerCase();
      if (key.isEmpty) continue;
      final existing = map[key];
      if (existing == null) {
        map[key] = LeaderboardEntry(
          studentName: entry.studentName,
          studentClass: entry.studentClass,
          academicYear: entry.academicYear,
          studentId: entry.studentId,
          gender: entry.gender,
          school: entry.school,
          dateOfBirth: entry.dateOfBirth,
          linkedGoogleAccount: entry.linkedGoogleAccount,
          totalPoints: entry.totalPoints,
          totalStars: entry.totalStars,
          totalDiamonds: entry.totalDiamonds,
          unlockedUnits: List<int>.from(entry.unlockedUnits),
          lessonsCompleted: entry.lessonsCompleted,
          avatarUrl: entry.avatarUrl,
          avatarBase64: entry.avatarBase64,
          profilePassword: entry.profilePassword,
          passwordEnabled: entry.passwordEnabled,
          passwordUpdatedAt: entry.passwordUpdatedAt,
          streakDays: entry.streakDays,
          lastStudyDate: entry.lastStudyDate,
          unlockedBadges: List<String>.from(entry.unlockedBadges),
          avatarEmoji: entry.avatarEmoji,
          lastDailyClaimDate: entry.lastDailyClaimDate,
          dailyCheckInDay: entry.dailyCheckInDay,
          joinedAt: entry.joinedAt,
          updatedAt: entry.updatedAt,
          deviceId: entry.deviceId,
          isPro: entry.isPro,
          proSignature: entry.proSignature,
          consecutivePerfectFirstAttempt: entry.consecutivePerfectFirstAttempt,
          bestPerfectFirstAttemptStreak: entry.bestPerfectFirstAttemptStreak,
          readAloudScore: entry.readAloudScore,
          gameScore: entry.gameScore,
          testScore: entry.testScore,
          monthlyScore: entry.monthlyScore,
          monthlyScoreKey: entry.monthlyScoreKey,
        );
      } else {
        final incomingIsNewer = entry.updatedAt.isAfter(existing.updatedAt);
        final takeIncomingStats = entry.totalPoints > existing.totalPoints ||
            (entry.totalPoints == existing.totalPoints && incomingIsNewer);
        final statsWinner = takeIncomingStats ? entry : existing;
        // Ignore unlinked 0-point metadata overwrites from a different device when an
        // established profile with points/link already exists on another device.
        final isUnlinkedShadowStub = !takeIncomingStats &&
            entry.totalPoints == 0 &&
            entry.linkedGoogleAccount.trim().isEmpty &&
            existing.deviceId.trim().isNotEmpty &&
            entry.deviceId.trim() != existing.deviceId.trim();
        final preferIncomingMeta = incomingIsNewer && !isUnlinkedShadowStub;

        final String mergedClass;
        if (entry.studentClass.isNotEmpty && existing.studentClass.isNotEmpty) {
          mergedClass =
              preferIncomingMeta ? entry.studentClass : existing.studentClass;
        } else {
          mergedClass = entry.studentClass.isNotEmpty
              ? entry.studentClass
              : existing.studentClass;
        }

        final String mergedDob;
        if (entry.dateOfBirth.isNotEmpty && existing.dateOfBirth.isNotEmpty) {
          mergedDob =
              preferIncomingMeta ? entry.dateOfBirth : existing.dateOfBirth;
        } else {
          mergedDob = entry.dateOfBirth.isNotEmpty
              ? entry.dateOfBirth
              : existing.dateOfBirth;
        }

        String pickNonEmpty(String aVal, String bVal) {
          if (aVal.isNotEmpty && bVal.isNotEmpty) {
            return preferIncomingMeta ? aVal : bVal;
          }
          return aVal.isNotEmpty ? aVal : bVal;
        }

        final mergedAcademicYear =
            pickNonEmpty(entry.academicYear, existing.academicYear);
        final mergedStudentId =
            pickNonEmpty(entry.studentId, existing.studentId);
        final mergedGender = pickNonEmpty(entry.gender, existing.gender);
        final mergedSchool = pickNonEmpty(entry.school, existing.school);

        // Preserve linkedGoogleAccount, or clear it when an explicit unlink update has a newer updatedAt.
        final String mergedLinkedGoogleAccount;
        if (preferIncomingMeta) {
          mergedLinkedGoogleAccount = entry.linkedGoogleAccount.trim();
        } else if (existing.updatedAt.isAfter(entry.updatedAt) ||
            isUnlinkedShadowStub) {
          mergedLinkedGoogleAccount = existing.linkedGoogleAccount.trim();
        } else {
          mergedLinkedGoogleAccount =
              entry.linkedGoogleAccount.trim().isNotEmpty
                  ? entry.linkedGoogleAccount.trim()
                  : existing.linkedGoogleAccount.trim();
        }

        DateTime? mergedJoinedAt;
        if (entry.joinedAt != null && existing.joinedAt != null) {
          mergedJoinedAt = entry.joinedAt!.isBefore(existing.joinedAt!)
              ? entry.joinedAt
              : existing.joinedAt;
        } else {
          mergedJoinedAt = entry.joinedAt ?? existing.joinedAt;
        }

        String mergedAvatarUrl;
        if (entry.avatarUrl.isNotEmpty && existing.avatarUrl.isNotEmpty) {
          mergedAvatarUrl =
              incomingIsNewer ? entry.avatarUrl : existing.avatarUrl;
        } else {
          mergedAvatarUrl = entry.avatarUrl.isNotEmpty
              ? entry.avatarUrl
              : existing.avatarUrl;
        }

        String mergedAvatarBase64;
        if (entry.avatarBase64.isNotEmpty &&
            existing.avatarBase64.isNotEmpty) {
          mergedAvatarBase64 =
              incomingIsNewer ? entry.avatarBase64 : existing.avatarBase64;
        } else {
          mergedAvatarBase64 = entry.avatarBase64.isNotEmpty
              ? entry.avatarBase64
              : existing.avatarBase64;
        }

        String mergedPassword;
        bool mergedPasswordEnabled;
        DateTime? mergedPasswordUpdatedAt;
        if (entry.passwordUpdatedAt != null &&
            existing.passwordUpdatedAt != null) {
          final entryPwdNewer =
              entry.passwordUpdatedAt!.isAfter(existing.passwordUpdatedAt!);
          mergedPassword =
              entryPwdNewer ? entry.profilePassword : existing.profilePassword;
          mergedPasswordEnabled =
              entryPwdNewer ? entry.passwordEnabled : existing.passwordEnabled;
          mergedPasswordUpdatedAt = entryPwdNewer
              ? entry.passwordUpdatedAt
              : existing.passwordUpdatedAt;
        } else if (entry.passwordUpdatedAt != null) {
          mergedPassword = entry.profilePassword;
          mergedPasswordEnabled = entry.passwordEnabled;
          mergedPasswordUpdatedAt = entry.passwordUpdatedAt;
        } else if (existing.passwordUpdatedAt != null) {
          mergedPassword = existing.profilePassword;
          mergedPasswordEnabled = existing.passwordEnabled;
          mergedPasswordUpdatedAt = existing.passwordUpdatedAt;
        } else {
          final pwdSource = incomingIsNewer ? entry : existing;
          mergedPassword = pwdSource.profilePassword;
          mergedPasswordEnabled = pwdSource.passwordEnabled;
          mergedPasswordUpdatedAt = null;
        }

        final latestUpdatedAt =
            incomingIsNewer ? entry.updatedAt : existing.updatedAt;

        final String mergedLastStudyDate;
        final int mergedStreakDays;
        if (entry.lastStudyDate.compareTo(existing.lastStudyDate) > 0) {
          mergedLastStudyDate = entry.lastStudyDate;
          mergedStreakDays = entry.streakDays;
        } else if (existing.lastStudyDate.compareTo(entry.lastStudyDate) > 0) {
          mergedLastStudyDate = existing.lastStudyDate;
          mergedStreakDays = existing.streakDays;
        } else {
          mergedLastStudyDate = entry.lastStudyDate;
          mergedStreakDays = entry.streakDays > existing.streakDays
              ? entry.streakDays
              : existing.streakDays;
        }

        final mergedUnlockedBadges = <String>{
          ...existing.unlockedBadges,
          ...entry.unlockedBadges,
        }.toList();

        final String mergedAvatarEmoji;
        if (entry.avatarEmoji.isNotEmpty && existing.avatarEmoji.isNotEmpty) {
          mergedAvatarEmoji =
              incomingIsNewer ? entry.avatarEmoji : existing.avatarEmoji;
        } else {
          mergedAvatarEmoji = entry.avatarEmoji.isNotEmpty
              ? entry.avatarEmoji
              : existing.avatarEmoji;
        }

        final String mergedLastDailyClaimDate;
        final int mergedDailyCheckInDay;
        if (entry.lastDailyClaimDate.compareTo(existing.lastDailyClaimDate) >
            0) {
          mergedLastDailyClaimDate = entry.lastDailyClaimDate;
          mergedDailyCheckInDay = entry.dailyCheckInDay;
        } else if (existing.lastDailyClaimDate
                .compareTo(entry.lastDailyClaimDate) >
            0) {
          mergedLastDailyClaimDate = existing.lastDailyClaimDate;
          mergedDailyCheckInDay = existing.dailyCheckInDay;
        } else {
          mergedLastDailyClaimDate = entry.lastDailyClaimDate;
          mergedDailyCheckInDay =
              entry.dailyCheckInDay > existing.dailyCheckInDay
                  ? entry.dailyCheckInDay
                  : existing.dailyCheckInDay;
        }

        final mergedDeviceId = isUnlinkedShadowStub
            ? existing.deviceId.trim()
            : pickNonEmpty(entry.deviceId.trim(), existing.deviceId.trim());

        final int mergedDiamonds =
            entry.totalDiamonds > existing.totalDiamonds
                ? entry.totalDiamonds
                : existing.totalDiamonds;
        final mergedUnlockedUnits = <int>{
          ...existing.unlockedUnits,
          ...entry.unlockedUnits,
          1,
          2,
          3,
        }.toList()
          ..sort();

        map[key] = LeaderboardEntry(
          studentName: statsWinner.studentName,
          studentClass: mergedClass,
          academicYear: mergedAcademicYear,
          studentId: mergedStudentId,
          gender: mergedGender,
          school: mergedSchool,
          dateOfBirth: mergedDob,
          linkedGoogleAccount: mergedLinkedGoogleAccount,
          totalPoints: statsWinner.totalPoints,
          totalStars: statsWinner.totalStars,
          totalDiamonds: mergedDiamonds,
          unlockedUnits: mergedUnlockedUnits,
          lessonsCompleted: statsWinner.lessonsCompleted,
          avatarUrl: mergedAvatarUrl,
          avatarBase64: mergedAvatarBase64,
          profilePassword: mergedPassword,
          passwordEnabled: mergedPasswordEnabled,
          passwordUpdatedAt: mergedPasswordUpdatedAt,
          streakDays: mergedStreakDays,
          lastStudyDate: mergedLastStudyDate,
          unlockedBadges: mergedUnlockedBadges,
          avatarEmoji: mergedAvatarEmoji,
          lastDailyClaimDate: mergedLastDailyClaimDate,
          dailyCheckInDay: mergedDailyCheckInDay,
          joinedAt: mergedJoinedAt,
          updatedAt: isUnlinkedShadowStub ? existing.updatedAt : latestUpdatedAt,
          deviceId: mergedDeviceId,
          isPro: existing.isPro || entry.isPro,
          proSignature: entry.proSignature.trim().isNotEmpty
              ? entry.proSignature
              : existing.proSignature,
          consecutivePerfectFirstAttempt: preferIncomingMeta
              ? entry.consecutivePerfectFirstAttempt
              : existing.consecutivePerfectFirstAttempt,
          bestPerfectFirstAttemptStreak:
              entry.bestPerfectFirstAttemptStreak >
                      existing.bestPerfectFirstAttemptStreak
                  ? entry.bestPerfectFirstAttemptStreak
                  : existing.bestPerfectFirstAttemptStreak,
          readAloudScore: entry.readAloudScore > existing.readAloudScore
              ? entry.readAloudScore
              : existing.readAloudScore,
          gameScore: entry.gameScore > existing.gameScore
              ? entry.gameScore
              : existing.gameScore,
          testScore: entry.testScore > existing.testScore
              ? entry.testScore
              : existing.testScore,
          monthlyScore: entry.monthlyScoreKey == existing.monthlyScoreKey
              ? (entry.monthlyScore > existing.monthlyScore
                  ? entry.monthlyScore
                  : existing.monthlyScore)
              : (entry.monthlyScoreKey.compareTo(existing.monthlyScoreKey) > 0
                  ? entry.monthlyScore
                  : existing.monthlyScore),
          monthlyScoreKey:
              entry.monthlyScoreKey.compareTo(existing.monthlyScoreKey) >= 0
                  ? entry.monthlyScoreKey
                  : existing.monthlyScoreKey,
        );
      }
    }
    var merged = map.values.toList();
    if (deletedMap != null && deletedMap.isNotEmpty) {
      merged = purgeDeletedEntries(merged, deletedMap);
    }
    merged.sort((x, y) => y.totalPoints.compareTo(x.totalPoints));
    return merged;
  }

  Future<void> saveLeaderboardLocally(
    List<LeaderboardEntry> entries, {
    bool publishToCloud = true,
    String? teacherIpHint,
  }) async {
    entries.sort((a, b) => b.totalPoints.compareTo(a.totalPoints));
    final dir = await _appDir;
    final file = File('${dir.path}/$leaderboardFileName');
    final jsonString = const JsonEncoder.withIndent('  ')
        .convert(entries.map((e) => e.toJson()).toList());
    await file.writeAsString(jsonString);
    if (publishToCloud && entries.isNotEmpty) {
      publishLeaderboardToCloud(entries);
      syncLeaderboardWithWifiServer(entries, teacherIpHint: teacherIpHint);
    }
  }

  /// Builds a JSON payload for ntfy.sh that stays under the 3,800-byte limit
  /// so ntfy.sh never converts or drops the message as an oversized payload.
  String _buildCloudLeaderboardPayload(List<LeaderboardEntry> entries) {
    final nowIso = DateTime.now().toIso8601String();
    String encodeWith(List<Map<String, dynamic>> rawEntries) => jsonEncode({
          'type': 'vocab_leaderboard_v3',
          'updatedAt': nowIso,
          'entries': rawEntries,
        });

    var jsonMaps = entries.map((e) => e.toJson()).toList();
    var payload = encodeWith(jsonMaps);
    if (utf8.encode(payload).length <= 3800) {
      return payload;
    }

    // Prioritize keeping compact avatars for the most recently updated entries.
    final sortedByRecency = List<LeaderboardEntry>.from(entries)
      ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    jsonMaps = sortedByRecency.map((e) {
      final m = e.toJson();
      final b64 = m['avatarBase64'] as String? ?? '';
      if (b64.length > 2500) {
        m['avatarBase64'] = '';
      }
      return m;
    }).toList();

    payload = encodeWith(jsonMaps);
    if (utf8.encode(payload).length <= 3800) {
      return payload;
    }

    // Strip avatarBase64 from oldest-updated entries first until <= 3,800 bytes.
    for (int i = jsonMaps.length - 1; i >= 0; i--) {
      if ((jsonMaps[i]['avatarBase64'] as String? ?? '').isNotEmpty) {
        jsonMaps[i]['avatarBase64'] = '';
        payload = encodeWith(jsonMaps);
        if (utf8.encode(payload).length <= 3800) {
          return payload;
        }
      }
    }

    // If still > 3,800 bytes due to many entries, keep highest-scored subset.
    final byPoints = List<Map<String, dynamic>>.from(jsonMaps)
      ..sort((a, b) =>
          (b['totalPoints'] as int? ?? 0).compareTo(a['totalPoints'] as int? ?? 0));
    while (byPoints.length > 1 && utf8.encode(encodeWith(byPoints)).length > 3800) {
      byPoints.removeLast();
    }
    return encodeWith(byPoints);
  }

  Future<void> publishLeaderboardToCloud(List<LeaderboardEntry> entries) async {
    try {
      final client = HttpClient()
        ..connectionTimeout = const Duration(seconds: 6);
      final uri = Uri.parse('https://ntfy.sh/$cloudLeaderboardTopic');
      final req = await client.postUrl(uri);
      req.headers.contentType = ContentType.json;
      final payload = _buildCloudLeaderboardPayload(entries);
      req.write(payload);
      final resp = await req.close();
      await resp.drain<void>();
      client.close();
    } catch (_) {}
  }

  Future<List<String>> _discoverTeacherWifiIpsUdp() async {
    final discovered = <String>[];
    try {
      final udp = await RawDatagramSocket.bind(InternetAddress.anyIPv4, 0);
      udp.broadcastEnabled = true;
      final payload = utf8.encode('VOCAB_DISCOVER');
      udp.send(
        payload,
        InternetAddress('255.255.255.255'),
        wifiSyncUdpPort,
      );
      final interfaces = await NetworkInterface.list(
        type: InternetAddressType.IPv4,
        includeLoopback: false,
      );
      for (final iface in interfaces) {
        for (final addr in iface.addresses) {
          final parts = addr.address.split('.');
          if (parts.length == 4) {
            final subnetBroadcast = '${parts[0]}.${parts[1]}.${parts[2]}.255';
            udp.send(
              payload,
              InternetAddress(subnetBroadcast),
              wifiSyncUdpPort,
            );
          }
        }
      }
      await Future.delayed(const Duration(milliseconds: 350));
      while (true) {
        final dg = udp.receive();
        if (dg == null) break;
        final text = utf8.decode(dg.data, allowMalformed: true);
        if (text.startsWith('VOCAB_TEACHER:')) {
          final ip = dg.address.address;
          if (!discovered.contains(ip)) {
            discovered.add(ip);
          }
        }
      }
      udp.close();
    } catch (_) {}
    return discovered;
  }

  Future<List<LeaderboardEntry>?> _trySyncLeaderboardWithHost(
    String ip,
    List<LeaderboardEntry> entries,
  ) async {
    final client = HttpClient()..connectionTimeout = const Duration(seconds: 2);
    try {
      final req = await client.postUrl(
        Uri.parse('http://$ip:$wifiSyncHttpPort/sync_leaderboard'),
      );
      req.headers.contentType = ContentType.json;
      req.write(jsonEncode(entries.map((e) => e.toJson()).toList()));
      final resp = await req.close().timeout(const Duration(seconds: 4));
      if (resp.statusCode == 200) {
        final body = await resp.transform(utf8.decoder).join();
        if (body.trim().isNotEmpty) {
          final decoded = jsonDecode(body);
          if (decoded is List) {
            _cachedTeacherWifiIp = ip;
            return decoded
                .whereType<Map<String, dynamic>>()
                .map(LeaderboardEntry.fromJson)
                .toList();
          }
        }
      }
    } catch (_) {
    } finally {
      client.close();
    }
    return null;
  }

  Future<List<LeaderboardEntry>?> _syncLeaderboardWithWifiServerInternal(
    List<LeaderboardEntry> entries, {
    String? teacherIpHint,
  }) async {
    if (Platform.isWindows &&
        _wifiHttpServer != null &&
        (teacherIpHint == null || teacherIpHint.trim().isEmpty)) {
      return null;
    }

    final knownIps = <String>[];
    if (teacherIpHint != null && teacherIpHint.trim().isNotEmpty) {
      knownIps.add(teacherIpHint.trim());
    }
    if (_cachedTeacherWifiIp.isNotEmpty &&
        !knownIps.contains(_cachedTeacherWifiIp)) {
      knownIps.add(_cachedTeacherWifiIp);
    }
    try {
      final settings = await loadSettingsLocally();
      final savedHint = (settings['teacherIpHint'] as String? ?? '').trim();
      if (savedHint.isNotEmpty && !knownIps.contains(savedHint)) {
        knownIps.add(savedHint);
      }
    } catch (_) {}

    List<LeaderboardEntry>? remoteBoard;
    for (final ip in knownIps) {
      remoteBoard = await _trySyncLeaderboardWithHost(ip, entries);
      if (remoteBoard != null) break;
    }

    if (remoteBoard == null) {
      final discoveredIps = await _discoverTeacherWifiIpsUdp();
      for (final ip in discoveredIps) {
        if (knownIps.contains(ip)) continue;
        remoteBoard = await _trySyncLeaderboardWithHost(ip, entries);
        if (remoteBoard != null) break;
      }
    }

    if (remoteBoard != null) {
      final deletedMap = await loadDeletedStudentsMap();
      final currentLocal = await loadLeaderboardLocally();
      final merged = mergeLeaderboards(
        mergeLeaderboards(currentLocal, entries, deletedMap: deletedMap),
        remoteBoard,
        deletedMap: deletedMap,
      );
      await saveLeaderboardLocally(merged, publishToCloud: false);
      return merged;
    }
    return null;
  }

  /// Pushes local leaderboard entries (with full avatarBase64 & avatarUrl) to the
  /// Teacher Wi-Fi LAN server and merges the full classmate leaderboard back locally.
  Future<void> syncLeaderboardWithWifiServer(
    List<LeaderboardEntry> entries, {
    String? teacherIpHint,
  }) async {
    await _syncLeaderboardWithWifiServerInternal(
      entries,
      teacherIpHint: teacherIpHint,
    );
  }

  Future<List<LeaderboardEntry>> syncLiveLeaderboardFromCloud({
    String? teacherIpHint,
  }) async {
    final deletedMap = await loadDeletedStudentsMap();
    var local = purgeDeletedEntries(
      await loadLeaderboardLocally(),
      deletedMap,
    );

    // 1. Try Teacher Wi-Fi LAN server first (carries full avatarBase64 photos)
    final wifiMerged = await _syncLeaderboardWithWifiServerInternal(
      local,
      teacherIpHint: teacherIpHint,
    );
    if (wifiMerged != null) {
      local = purgeDeletedEntries(wifiMerged, deletedMap);
    }

    // 2. Also poll Cloud Relay (ntfy.sh) and merge without overwriting existing photos
    try {
      final client = HttpClient()
        ..connectionTimeout = const Duration(seconds: 6);
      final uri = Uri.parse(
        'https://ntfy.sh/$cloudLeaderboardTopic/json?poll=1&since=72h',
      );
      final req = await client.getUrl(uri);
      final resp = await req.close().timeout(const Duration(seconds: 6));
      if (resp.statusCode == 200) {
        final body = await resp.transform(utf8.decoder).join();
        final lines = body
            .split('\n')
            .map((l) => l.trim())
            .where((l) => l.isNotEmpty);
        for (final line in lines) {
          try {
            final msgObj = jsonDecode(line) as Map<String, dynamic>;
            final msgStr = msgObj['message'] as String?;
            if (msgStr != null && msgStr.startsWith('{')) {
              final data = jsonDecode(msgStr) as Map<String, dynamic>;
              final rawEntries = data['entries'] as List<dynamic>?;
              if (rawEntries != null) {
                final remoteList = rawEntries
                    .map((e) =>
                        LeaderboardEntry.fromJson(e as Map<String, dynamic>))
                    .toList();
                local = mergeLeaderboards(
                  local,
                  remoteList,
                  deletedMap: deletedMap,
                );
              }
            }
          } catch (_) {}
        }
        local = purgeDeletedEntries(local, deletedMap);
        await saveLeaderboardLocally(local, publishToCloud: false);
      }
      client.close();
    } catch (_) {}
    return local;
  }

  Future<List<LeaderboardEntry>> loadLeaderboardLocally() async {
    final dir = await _appDir;
    final file = File('${dir.path}/$leaderboardFileName');
    if (!await file.exists()) {
      return [];
    }
    try {
      final content = await file.readAsString();
      final List<dynamic> decoded = jsonDecode(content) as List<dynamic>;
      final list = decoded
          .map((e) => LeaderboardEntry.fromJson(e as Map<String, dynamic>))
          .toList();
      list.sort((a, b) => b.totalPoints.compareTo(a.totalPoints));
      return list;
    } catch (_) {
      return [];
    }
  }

  Future<void> _settingsWriteChain = Future.value();
  static const MethodChannel _androidPrefsChannel =
      MethodChannel('vocab_bank/tts');

  static const Set<String> _nonEmptyRecoveryProfileKeys = {
    'studentName',
    'studentClass',
    'studentDob',
    'studentJoinedAt',
    'profileSetupCompleted',
    'studentAvatarEmoji',
    'studentGmailPhotoUrl',
    'studentProfileAvatarBase64',
    'linkedGoogleAccount',
  };

  static const List<String> _userPreferenceBackupKeys = [
    'bgColorIndex',
    'bgColorValue',
    'customBgImagePath',
    'uiFontStyle',
    'uiTheme',
    'voiceMode',
    'hapticsEnabled',
    'screenTransitionsEnabled',
    'notificationVoiceEnabled',
    'studentName',
    'studentClass',
    'studentDob',
    'studentJoinedAt',
    'profileSetupCompleted',
    'studentProfilePhotoPath',
    'studentProfileAvatarBase64',
    'studentGmailPhotoUrl',
    'studentAvatarEmoji',
    'linkedGoogleAccount',
    'teacherIpHint',
    'lastAutoSyncedBundleId',
    'readNotificationIds',
    'teacherSignedIn',
    'teacherDisplayName',
    'teacherGmailAccount',
  ];

  Map<String, dynamic> _extractNativeProfileEntries(
      Map<String, dynamic> settings) {
    final out = <String, dynamic>{};
    for (final key in _nonEmptyRecoveryProfileKeys) {
      if (!settings.containsKey(key)) continue;
      final val = settings[key];
      if (key == 'studentProfileAvatarBase64' &&
          val is String &&
          val.length > 250000) {
        continue;
      }
      if (val is bool || val is String || val is int || val is double) {
        out[key] = val;
      }
    }
    if (settings['studentProfilePhotoPath'] is String) {
      out['studentProfilePhotoPath'] = settings['studentProfilePhotoPath'];
    }
    return out;
  }

  Future<void> _saveNativeAndroidProfilePrefs(
      Map<String, dynamic> settings) async {
    if (!Platform.isAndroid) return;
    try {
      final entries = _extractNativeProfileEntries(settings);
      if (entries.isEmpty) return;
      await _androidPrefsChannel.invokeMethod<bool>(
        'saveProfilePrefs',
        {'entries': entries},
      );
    } catch (_) {}
  }

  Future<Map<String, dynamic>> _loadNativeAndroidProfilePrefs() async {
    if (!Platform.isAndroid) return {};
    try {
      final raw = await _androidPrefsChannel
          .invokeMethod<Map<dynamic, dynamic>>('loadProfilePrefs');
      if (raw == null) return {};
      return raw.map((k, v) => MapEntry(k.toString(), v));
    } catch (_) {
      return {};
    }
  }

  void _mergeBackupPreferencesInto(
    Map<String, dynamic> target,
    Map<String, dynamic> source,
  ) {
    if (source.isEmpty) return;
    for (final key in _userPreferenceBackupKeys) {
      if (!source.containsKey(key)) continue;
      if (!target.containsKey(key)) {
        target[key] = source[key];
        continue;
      }
      if (!_nonEmptyRecoveryProfileKeys.contains(key)) continue;
      final curVal = target[key];
      final bakVal = source[key];
      if (key == 'profileSetupCompleted') {
        if (curVal != true && bakVal == true) {
          target[key] = true;
        }
      } else if (bakVal is String && bakVal.trim().isNotEmpty) {
        if (curVal is! String || curVal.trim().isEmpty) {
          target[key] = bakVal;
        }
      }
    }
  }

  Future<void> saveSettingsLocally(Map<String, dynamic> settings) async {
    final writeTask = _settingsWriteChain.then((_) async {
      final dir = await _appDir;
      final file = File('${dir.path}/$settingsFileName');
      final tmpFile = File('${dir.path}/$settingsFileName.tmp');
      final backupFile =
          File('${dir.parent.path}/unit1_user_settings_backup.json');
      final encoded = const JsonEncoder.withIndent('  ').convert(settings);
      await tmpFile.writeAsString(encoded, flush: true);
      try {
        await tmpFile.rename(file.path);
      } catch (_) {
        await file.writeAsString(encoded, flush: true);
      }
      try {
        await backupFile.writeAsString(encoded, flush: true);
      } catch (_) {}
      await _saveNativeAndroidProfilePrefs(settings);
    });
    _settingsWriteChain = writeTask.catchError((_) {});
    await writeTask;
  }

  Future<Map<String, dynamic>> loadSettingsLocally() async {
    final dir = await _appDir;
    final file = File('${dir.path}/$settingsFileName');
    final backupFile =
        File('${dir.parent.path}/unit1_user_settings_backup.json');
    Map<String, dynamic> primary = {};
    if (file.existsSync()) {
      try {
        primary = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
      } catch (_) {}
    }
    if (backupFile.existsSync()) {
      try {
        final backup =
            jsonDecode(backupFile.readAsStringSync()) as Map<String, dynamic>;
        if (primary.isEmpty) {
          primary = Map<String, dynamic>.from(backup);
        } else {
          _mergeBackupPreferencesInto(primary, backup);
        }
      } catch (_) {}
    }
    final nativeBackup = await _loadNativeAndroidProfilePrefs();
    if (nativeBackup.isNotEmpty) {
      if (primary.isEmpty) {
        primary = Map<String, dynamic>.from(nativeBackup);
      } else {
        _mergeBackupPreferencesInto(primary, nativeBackup);
      }
    } else if (Platform.isAndroid &&
        ((primary['studentName'] as String? ?? '').trim().isNotEmpty ||
            primary['profileSetupCompleted'] == true)) {
      await _saveNativeAndroidProfilePrefs(primary);
    }
    return primary;
  }

  String _resolveCrossPlatformImagePath(String rawPath, String appDirPath) {
    if (rawPath.isEmpty || rawPath.startsWith('assets/')) return rawPath;
    final direct = File(rawPath);
    if (direct.existsSync()) return rawPath;
    final parts = rawPath.split(RegExp(r'[/\\]'));
    final fileName = parts.isNotEmpty ? parts.last : '';
    if (fileName.isEmpty) return rawPath;
    final candidate = File('$appDirPath/images/$fileName');
    if (candidate.existsSync()) {
      return candidate.path;
    }
    return rawPath;
  }

  /// Starts the built-in Teacher Wi-Fi Sync & Homework Server on Windows PC.
  Future<void> startTeacherWifiSyncServer() async {
    if (!Platform.isWindows) return;
    try {
      final interfaces = await NetworkInterface.list(
        type: InternetAddressType.IPv4,
        includeLoopback: false,
      );
      for (final iface in interfaces) {
        for (final addr in iface.addresses) {
          if (!addr.isLoopback &&
              (addr.address.startsWith('192.168.') ||
                  addr.address.startsWith('10.') ||
                  addr.address.startsWith('172.'))) {
            localWifiIp = addr.address;
            break;
          }
        }
        if (localWifiIp.isNotEmpty) break;
      }
    } catch (_) {}

    if (_wifiHttpServer == null) {
      try {
        _wifiHttpServer = await HttpServer.bind(
          InternetAddress.anyIPv4,
          wifiSyncHttpPort,
          shared: true,
        );
        _wifiHttpServer!.listen((HttpRequest req) async {
          try {
            if (req.uri.path == '/ping') {
              req.response.headers.contentType = ContentType.json;
              req.response.write(jsonEncode({
                'app': 'unit1_book_teacher',
                'timestamp': DateTime.now().millisecondsSinceEpoch,
                'version': latestBundleVersion,
              }));
              await req.response.close();
              return;
            }
            if (req.uri.path == '/version.json') {
              req.response.headers.contentType = ContentType.json;
              req.response.write(jsonEncode({
                'version': latestBundleVersion,
                'localWifiIp': localWifiIp,
                'updatedAt': DateTime.now().toIso8601String(),
              }));
              await req.response.close();
              return;
            }
            if (req.uri.path == '/homeworks.json') {
              final hws = await loadHomeworksLocally();
              req.response.headers.contentType = ContentType.json;
              req.response
                  .write(jsonEncode(hws.map((h) => h.toJson()).toList()));
              await req.response.close();
              return;
            }
            if (req.uri.path == '/submissions.json') {
              final subs = await loadSubmissionsLocally();
              req.response.headers.contentType = ContentType.json;
              req.response
                  .write(jsonEncode(subs.map((s) => s.toJson()).toList()));
              await req.response.close();
              return;
            }
            if (req.uri.path == '/leaderboard.json') {
              final board = await loadLeaderboardLocally();
              req.response.headers.contentType = ContentType.json;
              req.response
                  .write(jsonEncode(board.map((e) => e.toJson()).toList()));
              await req.response.close();
              return;
            }
            if (req.uri.path == '/sync_leaderboard' && req.method == 'POST') {
              final body = await utf8.decoder.bind(req).join();
              final decoded = jsonDecode(body);
              final incoming = <LeaderboardEntry>[];
              if (decoded is List) {
                for (final item in decoded) {
                  if (item is Map<String, dynamic>) {
                    incoming.add(LeaderboardEntry.fromJson(item));
                  }
                }
              } else if (decoded is Map<String, dynamic>) {
                if (decoded['entries'] is List) {
                  for (final item in decoded['entries'] as List) {
                    if (item is Map<String, dynamic>) {
                      incoming.add(LeaderboardEntry.fromJson(item));
                    }
                  }
                } else {
                  incoming.add(LeaderboardEntry.fromJson(decoded));
                }
              }
              final deletedMap = await loadDeletedStudentsMap();
              final existing = await loadLeaderboardLocally();
              final merged = mergeLeaderboards(
                existing,
                incoming,
                deletedMap: deletedMap,
              );
              await saveLeaderboardLocally(merged, publishToCloud: false);
              onTeacherReceivedLeaderboardUpdate?.call(merged);
              req.response.headers.contentType = ContentType.json;
              req.response
                  .write(jsonEncode(merged.map((e) => e.toJson()).toList()));
              await req.response.close();
              return;
            }
            if (req.uri.path == '/student_presence' && req.method == 'POST') {
              final body = await utf8.decoder.bind(req).join();
              final map = jsonDecode(body) as Map<String, dynamic>;
              final presence = StudentPresenceRecord.fromJson(map);
              if (presence.studentName.trim().isNotEmpty &&
                  onTeacherReceivedStudentPresence != null) {
                onTeacherReceivedStudentPresence!(presence);
              }
              req.response.headers.contentType = ContentType.json;
              req.response.write(jsonEncode({'ok': true}));
              await req.response.close();
              return;
            }
            if (req.uri.path == '/submit_homework' && req.method == 'POST') {
              final body = await utf8.decoder.bind(req).join();
              final map = jsonDecode(body) as Map<String, dynamic>;
              final record = StudentSubmissionRecord.fromJson(map);
              final existing = await loadSubmissionsLocally();
              final newlyAdded = <StudentSubmissionRecord>[];
              final merged = mergeSubmissions(
                existing,
                [record],
                newlyDiscoveredOut: newlyAdded,
              );
              await saveSubmissionsLocally(merged);
              if (newlyAdded.isNotEmpty &&
                  onTeacherReceivedNewSubmission != null) {
                onTeacherReceivedNewSubmission!(record);
              }
              req.response.headers.contentType = ContentType.json;
              req.response.write(jsonEncode({'ok': true}));
              await req.response.close();
              return;
            }
            if (req.uri.path == '/backup.zip') {
              final dir = await _appDir;
              final zipFile = File('${dir.parent.path}/$backupFileName');
              if (await zipFile.exists()) {
                req.response.headers.contentType = ContentType.binary;
                await req.response.addStream(zipFile.openRead());
              } else {
                req.response.statusCode = HttpStatus.notFound;
              }
              await req.response.close();
              return;
            }
            req.response.statusCode = HttpStatus.ok;
            await req.response.close();
          } catch (_) {
            try {
              await req.response.close();
            } catch (_) {}
          }
        });
      } catch (_) {}
    }

    if (_wifiUdpSocket == null) {
      try {
        _wifiUdpSocket = await RawDatagramSocket.bind(
          InternetAddress.anyIPv4,
          wifiSyncUdpPort,
        );
        _wifiUdpSocket!.broadcastEnabled = true;
        _wifiUdpSocket!.listen((RawSocketEvent event) {
          if (event == RawSocketEvent.read) {
            final dg = _wifiUdpSocket!.receive();
            if (dg != null) {
              final msg = utf8.decode(dg.data, allowMalformed: true).trim();
              if (msg == 'VOCAB_DISCOVER') {
                final reply = utf8.encode('VOCAB_TEACHER:$wifiSyncHttpPort');
                _wifiUdpSocket!.send(reply, dg.address, dg.port);
              }
            }
          }
        });
      } catch (_) {}
    }
  }

  Future<bool> publishBundleToCloudRelay(File zipFile) async {
    if (!Platform.isWindows) return false;
    try {
      if (!await zipFile.exists()) return false;
      final bytes = await zipFile.readAsBytes();
      final client = HttpClient()
        ..connectionTimeout = const Duration(seconds: 15);
      final uri = Uri.parse('https://ntfy.sh/$cloudSyncTopic');
      final req = await client.putUrl(uri);
      req.headers.set('Filename', backupFileName);
      req.headers.set(
        'Title',
        'TeacherPC_${DateTime.now().millisecondsSinceEpoch}',
      );
      req.contentLength = bytes.length;
      req.add(bytes);
      final resp = await req.close();
      await resp.drain<void>();
      client.close();
      return resp.statusCode >= 200 && resp.statusCode < 300;
    } catch (_) {
      return false;
    }
  }

  Future<Uint8List?> _downloadLatestBundleFromTopic(String topic) async {
    try {
      final client = HttpClient()
        ..connectionTimeout = const Duration(seconds: 10);
      final pollUri = Uri.parse('https://ntfy.sh/$topic/json?poll=1&since=72h');
      final req = await client.getUrl(pollUri);
      final resp = await req.close().timeout(const Duration(seconds: 10));
      if (resp.statusCode == 200) {
        final body = await resp.transform(utf8.decoder).join();
        final lines = body
            .split('\n')
            .map((l) => l.trim())
            .where((l) => l.isNotEmpty)
            .toList();
        String? latestAttachmentUrl;
        for (final line in lines.reversed) {
          try {
            final obj = jsonDecode(line) as Map<String, dynamic>;
            final attachment = obj['attachment'] as Map<String, dynamic>?;
            final url = attachment?['url'] as String?;
            if (url != null && url.isNotEmpty) {
              latestAttachmentUrl = url;
              break;
            }
          } catch (_) {}
        }
        if (latestAttachmentUrl != null) {
          final dlReq = await client.getUrl(Uri.parse(latestAttachmentUrl));
          final dlResp =
              await dlReq.close().timeout(const Duration(seconds: 15));
          if (dlResp.statusCode == 200) {
            final builder = BytesBuilder(copy: false);
            await for (final chunk in dlResp) {
              builder.add(chunk);
            }
            final bytes = builder.takeBytes();
            client.close();
            if (bytes.length > 100) {
              return bytes;
            }
          }
        }
      }
      client.close();
    } catch (_) {}
    return null;
  }

  Future<List<VocabCategory>?> syncFromTeacherNow({
    String? teacherIpHint,
  }) async {
    final dir = await _appDir;
    final tempZip = File('${dir.parent.path}/synced_$backupFileName');

    // 1. Try Local Wi-Fi Teacher Server first
    try {
      final candidateIps = <String>[
        if (teacherIpHint != null && teacherIpHint.trim().isNotEmpty)
          teacherIpHint.trim(),
      ];

      try {
        final udp = await RawDatagramSocket.bind(InternetAddress.anyIPv4, 0);
        udp.broadcastEnabled = true;
        final payload = utf8.encode('VOCAB_DISCOVER');
        udp.send(
            payload, InternetAddress('255.255.255.255'), wifiSyncUdpPort);
        final interfaces = await NetworkInterface.list(
          type: InternetAddressType.IPv4,
          includeLoopback: false,
        );
        for (final iface in interfaces) {
          for (final addr in iface.addresses) {
            final parts = addr.address.split('.');
            if (parts.length == 4) {
              final subnetBroadcast =
                  '${parts[0]}.${parts[1]}.${parts[2]}.255';
              udp.send(
                payload,
                InternetAddress(subnetBroadcast),
                wifiSyncUdpPort,
              );
            }
          }
        }
        await Future.delayed(const Duration(milliseconds: 400));
        while (true) {
          final dg = udp.receive();
          if (dg == null) break;
          final text = utf8.decode(dg.data, allowMalformed: true);
          if (text.startsWith('VOCAB_TEACHER:')) {
            candidateIps.insert(0, dg.address.address);
          }
        }
        udp.close();
      } catch (_) {}

      for (final ip in candidateIps.toSet()) {
        try {
          final client = HttpClient()
            ..connectionTimeout = const Duration(seconds: 2);
          final req = await client
              .getUrl(Uri.parse('http://$ip:$wifiSyncHttpPort/backup.zip'));
          final resp = await req.close().timeout(const Duration(seconds: 4));
          if (resp.statusCode == 200) {
            final builder = BytesBuilder(copy: false);
            await for (final chunk in resp) {
              builder.add(chunk);
            }
            final bytes = builder.takeBytes();
            client.close();
            if (bytes.length > 100) {
              await tempZip.writeAsBytes(bytes, flush: true);
              return await restoreFromSyncBundle(tempZip);
            }
          }
          client.close();
        } catch (_) {}
      }
    } catch (_) {}

    // 2. Try Cloud Relay
    final v3Bytes = await _downloadLatestBundleFromTopic(cloudSyncTopic);
    if (v3Bytes != null) {
      await tempZip.writeAsBytes(v3Bytes, flush: true);
      return await restoreFromSyncBundle(tempZip);
    }

    // 3. Silent-only Google Drive fallback (never trigger interactive Gmail popup)
    try {
      return await downloadAndRestoreFromGoogleDrive(
        allowInteractiveSignIn: false,
      ).timeout(const Duration(seconds: 12), onTimeout: () => null);
    } catch (_) {
      return null;
    }
  }

  Future<List<VocabCategory>> loadCategoriesLocally() async {
    final dir = await _appDir;
    final file = File('${dir.path}/$manifestFileName');
    if (!await file.exists()) {
      final seeded = BookContentSeed.seedCategories();
      await saveCategoriesLocally(seeded);
      return seeded;
    }
    try {
      final content = await file.readAsString();
      final List<dynamic> decoded = jsonDecode(content) as List<dynamic>;
      final cats = decoded
          .map((item) => VocabCategory.fromJson(item as Map<String, dynamic>))
          .toList();
      if (cats.isEmpty) {
        final seeded = BookContentSeed.seedCategories();
        await saveCategoriesLocally(seeded);
        return seeded;
      }
      final seededCats = BookContentSeed.seedCategories();
      final seededById = <String, VocabCategory>{
        for (final sc in seededCats) sc.id: sc,
      };
      final seededWordById = <String, VocabWord>{};
      final seededWordByName = <String, VocabWord>{};
      for (final sc in seededCats) {
        for (final sw in sc.words) {
          seededWordById[sw.id] = sw;
          seededWordByName[sw.word.trim().toLowerCase()] = sw;
        }
      }

      bool updatedPaths = false;
      for (int i = 0; i < cats.length; i++) {
        final resolvedCover =
            _resolveCrossPlatformImagePath(cats[i].coverImagePath, dir.path);
        if (resolvedCover != cats[i].coverImagePath) {
          cats[i].coverImagePath = resolvedCover;
          updatedPaths = true;
        }
        if (cats[i].coverImagePath.startsWith('assets/starter_images/') &&
            cats[i].coverImagePath.toLowerCase().endsWith('.png')) {
          final sc = seededById[cats[i].id];
          if (sc != null && sc.coverImagePath.isNotEmpty) {
            cats[i].coverImagePath = sc.coverImagePath;
            updatedPaths = true;
          }
        }
        for (final w in cats[i].words) {
          for (int j = 0; j < w.imagePaths.length; j++) {
            final resolvedImg =
                _resolveCrossPlatformImagePath(w.imagePaths[j], dir.path);
            if (resolvedImg != w.imagePaths[j]) {
              w.imagePaths[j] = resolvedImg;
              updatedPaths = true;
            }
            if (w.imagePaths[j].startsWith('assets/starter_images/') &&
                w.imagePaths[j].toLowerCase().endsWith('.png')) {
              final sw = seededWordById[w.id] ??
                  seededWordByName[w.word.trim().toLowerCase()];
              if (sw != null && sw.imagePaths.isNotEmpty) {
                w.imagePaths[j] = sw.imagePaths.first;
                updatedPaths = true;
              }
            }
          }
        }
      }
      // Merge any missing built-in seed categories (e.g. Units 2A..15B on upgrade)
      final existingCatIds = cats.map((c) => c.id).toSet();
      for (final sc in seededCats) {
        if (!existingCatIds.contains(sc.id)) {
          cats.add(sc);
          existingCatIds.add(sc.id);
          updatedPaths = true;
        }
      }
      if (updatedPaths) {
        await saveCategoriesLocally(cats);
      }
      return cats;
    } catch (_) {
      final seeded = BookContentSeed.seedCategories();
      await saveCategoriesLocally(seeded);
      return seeded;
    }
  }

  Future<File> createSyncBundle(List<VocabCategory> categories) async {
    await saveCategoriesLocally(categories);
    final dir = await _appDir;
    final archive = Archive();

    final referencedImages = <String>{};
    final units = await loadUnitsConfigLocally();
    for (final u in units) {
      if (u.coverImagePath.isNotEmpty &&
          !u.coverImagePath.startsWith('assets/')) {
        referencedImages.add(u.coverImagePath.split(RegExp(r'[/\\]')).last);
      }
    }
    for (final cat in categories) {
      if (cat.coverImagePath.isNotEmpty &&
          !cat.coverImagePath.startsWith('assets/')) {
        referencedImages.add(cat.coverImagePath.split(RegExp(r'[/\\]')).last);
      }
      for (final w in cat.words) {
        for (final img in w.imagePaths) {
          if (img.isNotEmpty && !img.startsWith('assets/')) {
            referencedImages.add(img.split(RegExp(r'[/\\]')).last);
          }
        }
      }
    }
    final tests = await loadUnitTestsLocally();
    for (final t in tests) {
      for (final w in t.pronunciationWords) {
        for (final img in w.imagePaths) {
          if (img.isNotEmpty && !img.startsWith('assets/')) {
            referencedImages.add(img.split(RegExp(r'[/\\]')).last);
          }
        }
      }
    }
    final gameSpecs = await loadGameSpecsLocally();
    for (final spec in gameSpecs.values) {
      switch (spec) {
        case QuizDetectiveGameSpec():
          final refImg = spec.referenceImageAsset ?? '';
          if (refImg.isNotEmpty && !refImg.startsWith('assets/')) {
            referencedImages.add(refImg.split(RegExp(r'[/\\]')).last);
          }
          for (final item in spec.items) {
            final img = item.promptImageAsset ?? '';
            if (img.isNotEmpty && !img.startsWith('assets/')) {
              referencedImages.add(img.split(RegExp(r'[/\\]')).last);
            }
          }
        case WordScrambleGameSpec():
          for (final item in spec.items) {
            final img = item.imageAsset ?? '';
            if (img.isNotEmpty && !img.startsWith('assets/')) {
              referencedImages.add(img.split(RegExp(r'[/\\]')).last);
            }
          }
        case SorterGameSpec():
        case SentenceBuilderGameSpec():
          break;
      }
    }

    final entities = dir.listSync(recursive: true);
    const skippedBundleFiles = {
      leaderboardFileName,
      rosterFileName,
      submissionsFileName,
      deletedStudentsFileName,
      googleAuthTokensFileName,
    };
    for (final entity in entities) {
      if (entity is File) {
        final relPath = entity.path
            .substring(dir.path.length)
            .replaceAll('\\', '/')
            .replaceFirst(RegExp(r'^/+'), '');
        if (relPath.isEmpty) continue;
        if (skippedBundleFiles.contains(relPath)) continue;
        if (relPath.startsWith('images/')) {
          final fileName = relPath.split('/').last;
          if (!referencedImages.contains(fileName)) continue;
        }
        if (relPath == settingsFileName) {
          try {
            final raw = jsonDecode(await entity.readAsString());
            if (raw is Map<String, dynamic>) {
              raw.remove('linkedGoogleAccount');
              raw.remove('studentName');
              raw.remove('studentClass');
              raw.remove('studentDob');
              raw.remove('studentJoinedAt');
              raw.remove('studentProfilePhotoPath');
              raw.remove('studentProfileAvatarBase64');
              raw.remove('studentGmailPhotoUrl');
              raw.remove('studentAvatarEmoji');
              raw.remove('profileSetupCompleted');
              raw.remove('readNotificationIds');
              raw.remove('bgColorIndex');
              raw.remove('bgColorValue');
              raw.remove('customBgImagePath');
              raw.remove('uiFontStyle');
              raw.remove('voiceMode');
              raw.remove('hapticsEnabled');
              raw.remove('screenTransitionsEnabled');
              raw.remove('notificationVoiceEnabled');
              final cleanedBytes = utf8.encode(jsonEncode(raw));
              archive.addFile(
                ArchiveFile(relPath, cleanedBytes.length, cleanedBytes),
              );
              continue;
            }
          } catch (_) {}
        }
        final bytes = await entity.readAsBytes();
        archive.addFile(ArchiveFile(relPath, bytes.length, bytes));
      }
    }

    final zipBytes = ZipEncoder().encode(archive);
    final zipPath = '${dir.parent.path}/$backupFileName';
    final zipFile = File(zipPath);
    if (zipBytes != null) {
      await zipFile.writeAsBytes(zipBytes, flush: true);
    }
    latestBundleVersion = DateTime.now().millisecondsSinceEpoch.toString();

    if (Platform.isWindows) {
      await publishBundleToCloudRelay(zipFile);
    }
    return zipFile;
  }

  Future<String?> fetchRemoteBundleVersion({
    String? teacherIpHint,
  }) async {
    final candidateIps = <String>[
      if (_cachedTeacherWifiIp.isNotEmpty) _cachedTeacherWifiIp,
      if (teacherIpHint != null && teacherIpHint.trim().isNotEmpty)
        teacherIpHint.trim(),
    ];
    if (candidateIps.isEmpty && !Platform.isWindows) {
      candidateIps.addAll(await _discoverTeacherWifiIpsUdp());
    }
    for (final ip in candidateIps.toSet()) {
      try {
        final client = HttpClient()
          ..connectionTimeout = const Duration(seconds: 2);
        final req = await client
            .getUrl(Uri.parse('http://$ip:$wifiSyncHttpPort/version.json'));
        final resp = await req.close().timeout(const Duration(seconds: 2));
        if (resp.statusCode == 200) {
          final body = await resp.transform(utf8.decoder).join();
          final obj = jsonDecode(body) as Map<String, dynamic>;
          final ver = obj['version']?.toString() ?? '';
          if (ver.isNotEmpty) {
            _cachedTeacherWifiIp = ip;
            client.close();
            return 'lan:$ver';
          }
        }
        client.close();
      } catch (_) {}
    }

    try {
      final client = HttpClient()
        ..connectionTimeout = const Duration(seconds: 5);
      final pollUri =
          Uri.parse('https://ntfy.sh/$cloudSyncTopic/json?poll=1&since=24h');
      final req = await client.getUrl(pollUri);
      final resp = await req.close().timeout(const Duration(seconds: 5));
      if (resp.statusCode == 200) {
        final body = await resp.transform(utf8.decoder).join();
        final lines = body
            .split('\n')
            .map((l) => l.trim())
            .where((l) => l.isNotEmpty)
            .toList();
        for (final line in lines.reversed) {
          try {
            final obj = jsonDecode(line) as Map<String, dynamic>;
            final attachment = obj['attachment'] as Map<String, dynamic>?;
            final url = attachment?['url'] as String?;
            if (url != null && url.isNotEmpty) {
              final id = obj['id']?.toString() ?? obj['time']?.toString() ?? url;
              client.close();
              return 'cloud:$id';
            }
          } catch (_) {}
        }
      }
      client.close();
    } catch (_) {}
    return null;
  }

  Future<({List<VocabCategory>? categories, String? newVersion})>
      autoSyncTeacherBundleIfChanged({
    String? teacherIpHint,
    String? lastKnownVersion,
  }) async {
    final remoteVer = await fetchRemoteBundleVersion(
      teacherIpHint: teacherIpHint,
    );
    if (remoteVer == null || remoteVer.isEmpty) {
      return (categories: null, newVersion: null);
    }
    if (lastKnownVersion != null &&
        lastKnownVersion.isNotEmpty &&
        remoteVer == lastKnownVersion) {
      return (categories: null, newVersion: remoteVer);
    }
    final cats = await syncFromTeacherNow(teacherIpHint: teacherIpHint);
    return (categories: cats, newVersion: remoteVer);
  }

  Future<String> exportLocalBackupZip(
      List<VocabCategory> categories, String targetFolderPath) async {
    final bundle = await createSyncBundle(categories);
    final outDir = Directory(targetFolderPath);
    if (!await outDir.exists()) {
      await outDir.create(recursive: true);
    }
    final destPath = '$targetFolderPath/$backupFileName';
    await bundle.copy(destPath);
    return destPath;
  }

  Future<List<VocabCategory>> restoreFromSyncBundle(
    File zipFile, {
    bool syncLiveCloud = true,
  }) async {
    final dir = await _appDir;
    final previousLeaderboard = await loadLeaderboardLocally();
    final previousSettings = await loadSettingsLocally();
    final previousSubmissions = await loadSubmissionsLocally();
    final previousHomeworks = await loadHomeworksLocally();
    final previousTests = await loadUnitTestsLocally();
    final previousCats = await loadCategoriesLocally();

    final bytes = await zipFile.readAsBytes();
    final archive = ZipDecoder().decodeBytes(bytes);
    const ignoredIncomingFiles = {
      leaderboardFileName,
      rosterFileName,
      submissionsFileName,
      deletedStudentsFileName,
      settingsFileName,
      googleAuthTokensFileName,
    };
    Map<String, dynamic> incomingSettings = {};
    for (final file in archive) {
      final normalizedName =
          file.name.replaceAll('\\', '/').replaceFirst(RegExp(r'^/+'), '');
      if (normalizedName.isEmpty) continue;
      if (normalizedName == settingsFileName && file.isFile) {
        try {
          final decoded = jsonDecode(utf8.decode(file.content as List<int>));
          if (decoded is Map<String, dynamic>) {
            incomingSettings = decoded;
          }
        } catch (_) {}
        continue;
      }
      if (ignoredIncomingFiles.contains(normalizedName)) continue;
      final outPath = '${dir.path}/$normalizedName';
      if (file.isFile) {
        final outFile = File(outPath)..createSync(recursive: true);
        await outFile.writeAsBytes(file.content as List<int>, flush: true);
      } else {
        await Directory(outPath).create(recursive: true);
      }
    }

    // Merge incoming Unit Tests while preserving any already-unlocked students locally,
    // while strictly taking Teacher's latest generated accessCode.
    final incomingTests = await loadUnitTestsLocally();
    for (final inc in incomingTests) {
      for (final prev in previousTests) {
        if (prev.id == inc.id) {
          for (final s in prev.unlockedForStudents) {
            if (!inc.unlockedForStudents.contains(s)) {
              inc.unlockedForStudents.add(s);
            }
          }
          break;
        }
      }
    }
    await saveUnitTestsLocally(incomingTests);

    // Merge incoming Categories while preserving local unlocked students & taking latest accessCode.
    final incomingCats = await loadCategoriesLocally();
    for (final inc in incomingCats) {
      for (final prev in previousCats) {
        if (prev.id == inc.id) {
          for (final s in prev.unlockedForStudents) {
            if (!inc.unlockedForStudents.contains(s)) {
              inc.unlockedForStudents.add(s);
            }
          }
          break;
        }
      }
    }
    await saveCategoriesLocally(incomingCats);

    final incomingLeaderboard = await loadLeaderboardLocally();
    final mergedBoard =
        mergeLeaderboards(previousLeaderboard, incomingLeaderboard);
    await saveLeaderboardLocally(mergedBoard, publishToCloud: false);
    if (syncLiveCloud) {
      await syncLiveLeaderboardFromCloud();
    }

    final incomingSubmissions = await loadSubmissionsLocally();
    final mergedSubs = mergeSubmissions(previousSubmissions, incomingSubmissions);
    await saveSubmissionsLocally(mergedSubs);

    final incomingHomeworks = await loadHomeworksLocally();
    final mergedHws = mergeHomeworks(previousHomeworks, incomingHomeworks);
    await saveHomeworksLocally(mergedHws, publishToCloud: false);

    final mergedSettings = Map<String, dynamic>.from(previousSettings);
    if (mergedSettings.isEmpty) {
      final latestLocal = await loadSettingsLocally();
      _mergeBackupPreferencesInto(mergedSettings, latestLocal);
    }
    if (incomingSettings['books'] is List) {
      mergedSettings['books'] = incomingSettings['books'];
    }
    if (incomingSettings['aboutDescription'] is String) {
      mergedSettings['aboutDescription'] = incomingSettings['aboutDescription'];
    }
    if (incomingSettings['bookPageNotes'] is Map) {
      mergedSettings['bookPageNotes'] = incomingSettings['bookPageNotes'];
    }
    if (incomingSettings['pageStickyNotes'] is Map) {
      mergedSettings['pageStickyNotes'] = incomingSettings['pageStickyNotes'];
    }
    if (incomingSettings['rewardWheelItems'] is List) {
      mergedSettings['rewardWheelItems'] = incomingSettings['rewardWheelItems'];
    }
    if (incomingSettings['rewardPointsThreshold'] is int) {
      mergedSettings['rewardPointsThreshold'] =
          incomingSettings['rewardPointsThreshold'];
    }
    if (incomingSettings['teacherModePassword'] is String &&
        (incomingSettings['teacherModePassword'] as String)
            .trim()
            .isNotEmpty) {
      mergedSettings['teacherModePassword'] =
          (incomingSettings['teacherModePassword'] as String).trim();
    }
    _mergeBackupPreferencesInto(mergedSettings, previousSettings);
    await saveSettingsLocally(mergedSettings);

    // Resolve any cross-platform image paths in synced game_specs.json (optional for older bundles).
    await loadGameSpecsLocally();

    return loadCategoriesLocally();
  }

  Future<({String? path, bool isDriveFolder})> _copyBundleToWindowsMirror(
    File zipFile,
  ) async {
    if (!Platform.isWindows) return (path: null, isDriveFolder: false);
    final candidates = [
      r'G:\My Drive\Unit1BookAppBackup',
      if ((Platform.environment['USERPROFILE'] ?? '').isNotEmpty)
        '${Platform.environment['USERPROFILE']}\\Google Drive\\Unit1BookAppBackup',
      r'C:\AI\unit1_book_app\backups',
    ];
    for (final folder in candidates) {
      try {
        final parent = Directory(folder).parent;
        if (await parent.exists() || folder == r'C:\AI\unit1_book_app\backups') {
          final outDir = Directory(folder);
          if (!await outDir.exists()) {
            await outDir.create(recursive: true);
          }
          final destPath = '$folder/$backupFileName';
          await zipFile.copy(destPath);
          return (path: destPath, isDriveFolder: folder.contains('Drive'));
        }
      } catch (_) {}
    }
    return (path: null, isDriveFolder: false);
  }

  Future<String> signInAndUploadToGoogleDrive(
      List<VocabCategory> categories) async {
    final zipFile = await createSyncBundle(categories);
    final mirror = await _copyBundleToWindowsMirror(zipFile);

    final httpClient = await _getDriveApiClient(
      allowInteractive: true,
      requiredScope: drive.DriveApi.driveFileScope,
    );
    if (httpClient == null) {
      if (Platform.isWindows && mirror.path != null) {
        final reason = _lastDriveAuthError ??
            'Google Drive sign-in was not completed.';
        return mirror.isDriveFolder
            ? 'Synced to Cloud Relay & local Drive folder (${mirror.path}); Google Drive API skipped ($reason).'
            : 'Synced to Cloud Relay & saved local backup at ${mirror.path} ($reason).';
      }
      return _lastDriveAuthError ?? 'Could not authenticate with Google Drive.';
    }

    try {
      final driveApi = drive.DriveApi(httpClient);
      final fileList = await driveApi.files.list(
        q: "name = '$backupFileName' and trashed = false",
        spaces: 'drive',
        orderBy: 'modifiedTime desc',
        $fields: 'files(id, name, modifiedTime)',
      );

      final media = drive.Media(zipFile.openRead(), await zipFile.length());
      final driveFile = drive.File()..name = backupFileName;

      if (fileList.files != null && fileList.files!.isNotEmpty) {
        final existingId = fileList.files!.first.id!;
        await driveApi.files.update(driveFile, existingId, uploadMedia: media);
      } else {
        await driveApi.files.create(driveFile, uploadMedia: media);
      }
      final email = await getSignedInGoogleDriveEmail();
      final emailLabel = email ?? 'Google Account';
      if (Platform.isWindows) {
        return mirror.path != null
            ? 'Synced to Google Drive ($emailLabel), Cloud Relay & local backup (${mirror.path})'
            : 'Synced to Google Drive ($emailLabel) & Cloud Relay';
      }
      return 'Synced to Google Drive ($emailLabel)';
    } catch (e) {
      if (Platform.isWindows && mirror.path != null) {
        return 'Synced to Cloud Relay & local backup (${mirror.path}); Google Drive upload error: $e';
      }
      return 'Google Drive upload error: $e';
    } finally {
      httpClient.close();
    }
  }

  Future<List<VocabCategory>?> downloadAndRestoreFromGoogleDrive({
    bool allowInteractiveSignIn = true,
  }) async {
    final httpClient = await _getDriveApiClient(
      allowInteractive: allowInteractiveSignIn,
      requiredScope: drive.DriveApi.driveFileScope,
    );
    if (httpClient != null) {
      try {
        final driveApi = drive.DriveApi(httpClient);
        final fileList = await driveApi.files.list(
          q: "name = '$backupFileName' and trashed = false",
          spaces: 'drive',
          orderBy: 'modifiedTime desc',
          $fields: 'files(id, name, modifiedTime)',
        );
        if (fileList.files != null && fileList.files!.isNotEmpty) {
          final fileId = fileList.files!.first.id!;
          final media = await driveApi.files.get(
            fileId,
            downloadOptions: drive.DownloadOptions.fullMedia,
          ) as drive.Media;

          final dir = await _appDir;
          final tempZip = File('${dir.parent.path}/downloaded_$backupFileName');
          final sink = tempZip.openWrite();
          try {
            await media.stream.pipe(sink);
          } finally {
            await sink.close();
          }
          return await restoreFromSyncBundle(tempZip);
        }
      } catch (_) {
        // Fall through to secondary local mirror on Windows if available.
      } finally {
        httpClient.close();
      }
    }

    if (Platform.isWindows) {
      final candidates = [
        r'G:\My Drive\Unit1BookAppBackup\unit1_book_backup.zip',
        if ((Platform.environment['USERPROFILE'] ?? '').isNotEmpty)
          '${Platform.environment['USERPROFILE']}\\Google Drive\\Unit1BookAppBackup\\unit1_book_backup.zip',
        r'C:\AI\unit1_book_app\backups\unit1_book_backup.zip',
      ];
      for (final path in candidates) {
        final f = File(path);
        if (await f.exists()) {
          return restoreFromSyncBundle(f);
        }
      }
    }
    return null;
  }

  /// Syncs personal student/teacher identity, settings, avatar, submissions, and
  /// leaderboard entry to the user's private Google Drive `appDataFolder`
  /// (`unit1_personal_state_v1.json`) across Windows & Android APK.
  Future<String> syncPersonalStateToGoogleDrive(
    Map<String, dynamic> state, {
    bool allowInteractiveSignIn = false,
  }) async {
    final httpClient = await _getDriveApiClient(
      allowInteractive: allowInteractiveSignIn,
      requiredScope: drive.DriveApi.driveAppdataScope,
    );
    if (httpClient == null) {
      return _lastDriveAuthError ??
          'Google Drive not signed in (skipped personal Drive sync).';
    }
    try {
      final payload = Map<String, dynamic>.from(state);
      payload.remove('access_token');
      payload.remove('refresh_token');
      payload['schemaVersion'] ??= 1;
      payload['updatedAt'] ??= DateTime.now().toIso8601String();
      final email = await getSignedInGoogleDriveEmail();
      if (email != null && email.isNotEmpty) {
        payload['linkedGoogleAccount'] ??= email;
      }
      final bytes = utf8.encode(
        const JsonEncoder.withIndent('  ').convert(payload),
      );

      final driveApi = drive.DriveApi(httpClient);
      final fileList = await driveApi.files.list(
        q: "name = '$personalStateDriveFileName' and trashed = false",
        spaces: 'appDataFolder',
        orderBy: 'modifiedTime desc',
        $fields: 'files(id, name, modifiedTime)',
      );
      final media = drive.Media(
        Stream<List<int>>.value(bytes),
        bytes.length,
      );
      if (fileList.files != null && fileList.files!.isNotEmpty) {
        final existingId = fileList.files!.first.id!;
        final driveFile = drive.File()
          ..name = personalStateDriveFileName
          ..mimeType = 'application/json';
        await driveApi.files.update(driveFile, existingId, uploadMedia: media);
      } else {
        final driveFile = drive.File()
          ..name = personalStateDriveFileName
          ..mimeType = 'application/json'
          ..parents = <String>['appDataFolder'];
        await driveApi.files.create(driveFile, uploadMedia: media);
      }
      return 'Synced personal profile & progress to Google Drive'
          '${email != null && email.isNotEmpty ? ' ($email)' : ''}';
    } catch (e) {
      return 'Google Drive personal sync error: $e';
    } finally {
      httpClient.close();
    }
  }

  /// Restores personal student/teacher identity, settings, avatar, submissions,
  /// and leaderboard entry from the user's private Google Drive `appDataFolder`
  /// (`unit1_personal_state_v1.json`). Returns `null` if unsigned or absent.
  Future<Map<String, dynamic>?> restorePersonalStateFromGoogleDrive({
    bool allowInteractiveSignIn = false,
  }) async {
    final httpClient = await _getDriveApiClient(
      allowInteractive: allowInteractiveSignIn,
      requiredScope: drive.DriveApi.driveAppdataScope,
    );
    if (httpClient == null) return null;
    try {
      final driveApi = drive.DriveApi(httpClient);
      final fileList = await driveApi.files.list(
        q: "name = '$personalStateDriveFileName' and trashed = false",
        spaces: 'appDataFolder',
        orderBy: 'modifiedTime desc',
        $fields: 'files(id, name, modifiedTime)',
      );
      if (fileList.files == null || fileList.files!.isEmpty) return null;

      final fileId = fileList.files!.first.id!;
      final media = await driveApi.files.get(
        fileId,
        downloadOptions: drive.DownloadOptions.fullMedia,
      ) as drive.Media;
      final builder = BytesBuilder(copy: false);
      await for (final chunk in media.stream) {
        builder.add(chunk);
      }
      final rawText = utf8.decode(builder.takeBytes(), allowMalformed: true);
      final decoded = jsonDecode(rawText);
      if (decoded is Map<String, dynamic>) {
        return decoded;
      }
      if (decoded is Map) {
        return decoded.map((k, v) => MapEntry(k.toString(), v));
      }
      return null;
    } catch (_) {
      return null;
    } finally {
      httpClient.close();
    }
  }

  static const String googleSheetTitle =
      'English Grade 11 — Scores & Homework';

  static String googleSheetTitleForAcademicYear([String? academicYear]) {
    final clean = (academicYear ?? '').trim();
    if (clean.isNotEmpty && clean.toUpperCase() != 'ALL') {
      return '$googleSheetTitle ($clean)';
    }
    final now = DateTime.now();
    // Cambodian school year starts in November (Nov 2026 -> 2026-2027)
    final startYear = now.month >= 11 ? now.year : now.year - 1;
    return '$googleSheetTitle ($startYear-${startYear + 1})';
  }

  /// Syncs all student scores, homework scores, and homework titles into a
  /// print-ready native Google Sheet (4 landscape worksheets) in Google Drive.
  /// Automatically uses a dedicated Google Sheet per academic year so previous
  /// school years remain archived safely in Drive.
  Future<({bool success, String? sheetId, String? sheetUrl, String message})>
      syncScoresToGoogleSheet({
    required List<LeaderboardEntry> leaderboard,
    required List<StudentSubmissionRecord> submissions,
    required List<UnitTestModel> tests,
    required List<HomeworkAssignment> homeworks,
    required List<String> classRoster,
    String? existingSheetId,
    String? academicYear,
    String? classroomBridgeWebAppUrl,
  }) async {
    String? bridgeNote;
    final cleanBridge = (classroomBridgeWebAppUrl ?? '').trim();
    if (cleanBridge.startsWith('http')) {
      try {
        final realHomeworks = homeworks
            .where((h) => h.targetType.toLowerCase() != 'announcement')
            .toList();
        final payload = {
          'action': 'syncHomeworkScores',
          'syncedAt': DateTime.now().toIso8601String(),
          'homeworks': realHomeworks
              .map((h) => {
                    'id': h.id,
                    'unitId': h.unitId,
                    'title': h.title,
                    'dueDate': h.dueDate,
                    'targetType': h.targetType,
                  })
              .toList(),
          'leaderboard': leaderboard
              .map((e) => {
                    'studentId': e.studentId,
                    'studentName': e.studentName,
                    'studentClass': e.studentClass,
                    'gender': e.gender,
                    'totalPoints': e.totalPoints,
                    'totalStars': e.totalStars,
                    'totalDiamonds': e.totalDiamonds,
                    'lessonsCompleted': e.lessonsCompleted,
                  })
              .toList(),
          'submissions': submissions
              .map((s) => {
                    'studentName': s.studentName,
                    'unitId': s.unitId,
                    'itemType': s.itemType,
                    'itemTitle': s.itemTitle,
                    'homeworkId': s.homeworkId,
                    'totalScore': s.totalScore,
                    'maxScore': s.maxScore,
                    'submittedAt': s.submittedAt.toIso8601String(),
                  })
              .toList(),
        };
        final resp = await http
            .post(
              Uri.parse(cleanBridge),
              headers: {'Content-Type': 'application/json'},
              body: jsonEncode(payload),
            )
            .timeout(const Duration(seconds: 15));
        if (resp.statusCode >= 200 && resp.statusCode < 400) {
          bridgeNote = 'Also synced to Classroom Management sheet.';
        }
      } catch (_) {}
    }

    final xlsxBytes = XlsxExportService.buildScoresWorkbookBytes(
      leaderboard: leaderboard,
      submissions: submissions,
      tests: tests,
      homeworks: homeworks,
      classRoster: classRoster,
    );
    if (xlsxBytes.isEmpty) {
      return (
        success: false,
        sheetId: existingSheetId,
        sheetUrl: existingSheetId != null && existingSheetId.isNotEmpty
            ? 'https://docs.google.com/spreadsheets/d/$existingSheetId/edit'
            : null,
        message: 'Could not generate spreadsheet workbook data.',
      );
    }

    final httpClient = await _getDriveApiClient(
      allowInteractive: true,
      requiredScope: drive.DriveApi.driveFileScope,
    );
    if (httpClient == null) {
      return (
        success: false,
        sheetId: existingSheetId,
        sheetUrl: existingSheetId != null && existingSheetId.isNotEmpty
            ? 'https://docs.google.com/spreadsheets/d/$existingSheetId/edit'
            : null,
        message: _lastDriveAuthError ??
            'Please sign in to Google Drive first to sync to Google Sheets.',
      );
    }

    try {
      final driveApi = drive.DriveApi(httpClient);
      const xlsxMime =
          'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet';
      const gsheetMime = 'application/vnd.google-apps.spreadsheet';
      final sheetTitle = googleSheetTitleForAcademicYear(academicYear);

      // Look up by year-specific sheet title so a new school year automatically
      // creates a fresh Google Sheet without overwriting last year's archive!
      String? targetId;
      final escapedTitle = sheetTitle.replaceAll("'", "\\'");
      final found = await driveApi.files.list(
        q: "name = '$escapedTitle' and mimeType = '$gsheetMime' and trashed = false",
        spaces: 'drive',
        orderBy: 'modifiedTime desc',
        $fields: 'files(id, name)',
      );
      if (found.files != null && found.files!.isNotEmpty) {
        targetId = found.files!.first.id;
      }

      drive.File resultFile;
      if (targetId != null && targetId.isNotEmpty) {
        try {
          resultFile = await driveApi.files.update(
            drive.File()..name = sheetTitle,
            targetId,
            uploadMedia: drive.Media(
              Stream<List<int>>.value(xlsxBytes),
              xlsxBytes.length,
              contentType: xlsxMime,
            ),
            $fields: 'id, name, webViewLink',
          );
        } catch (_) {
          // If the old sheet was deleted from Drive, create a fresh one.
          resultFile = await driveApi.files.create(
            drive.File()
              ..name = sheetTitle
              ..mimeType = gsheetMime,
            uploadMedia: drive.Media(
              Stream<List<int>>.value(xlsxBytes),
              xlsxBytes.length,
              contentType: xlsxMime,
            ),
            $fields: 'id, name, webViewLink',
          );
        }
      } else {
        resultFile = await driveApi.files.create(
          drive.File()
            ..name = sheetTitle
            ..mimeType = gsheetMime,
          uploadMedia: drive.Media(
            Stream<List<int>>.value(xlsxBytes),
            xlsxBytes.length,
            contentType: xlsxMime,
          ),
          $fields: 'id, name, webViewLink',
        );
      }

      final id = resultFile.id ?? targetId ?? '';
      final url = resultFile.webViewLink ??
          (id.isNotEmpty
              ? 'https://docs.google.com/spreadsheets/d/$id/edit'
              : null);
      return (
        success: id.isNotEmpty,
        sheetId: id.isNotEmpty ? id : null,
        sheetUrl: url,
        message: bridgeNote != null
            ? 'Synced all scores & homework titles to Google Sheets! $bridgeNote'
            : 'Synced all scores & homework titles to Google Sheets!',
      );
    } catch (e) {
      return (
        success: false,
        sheetId: existingSheetId,
        sheetUrl: existingSheetId != null && existingSheetId.isNotEmpty
            ? 'https://docs.google.com/spreadsheets/d/$existingSheetId/edit'
            : null,
        message: 'Google Sheets sync error: $e',
      );
    } finally {
      httpClient.close();
    }
  }
}

class _BearerAuthClient extends http.BaseClient {
  _BearerAuthClient({
    required String accessToken,
    required int expiresAtMs,
    Future<({String accessToken, int expiresAtMs})?> Function({bool force})?
        refreshToken,
    http.Client? inner,
  })  : _accessToken = accessToken,
        _expiresAtMs = expiresAtMs,
        _refreshToken = refreshToken,
        _inner = inner ?? http.Client();

  String _accessToken;
  int _expiresAtMs;
  final Future<({String accessToken, int expiresAtMs})?> Function({bool force})?
      _refreshToken;
  final http.Client _inner;

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    final refreshToken = _refreshToken;
    if (refreshToken != null &&
        DateTime.now().millisecondsSinceEpoch >= _expiresAtMs - 60000) {
      final refreshed = await refreshToken(force: false);
      if (refreshed != null && refreshed.accessToken.isNotEmpty) {
        _accessToken = refreshed.accessToken;
        _expiresAtMs = refreshed.expiresAtMs;
      }
    }
    request.headers['Authorization'] = 'Bearer $_accessToken';
    final response = await _inner.send(request);
    if (response.statusCode == 401 &&
        refreshToken != null &&
        (request.method == 'GET' || request.method == 'HEAD')) {
      await response.stream.drain<void>();
      final refreshed = await refreshToken(force: true);
      if (refreshed != null && refreshed.accessToken.isNotEmpty) {
        _accessToken = refreshed.accessToken;
        _expiresAtMs = refreshed.expiresAtMs;
        final retryReq = http.Request(request.method, request.url)
          ..headers.addAll(request.headers)
          ..headers['Authorization'] = 'Bearer $_accessToken'
          ..followRedirects = request.followRedirects
          ..maxRedirects = request.maxRedirects
          ..persistentConnection = request.persistentConnection;
        return _inner.send(retryReq);
      }
    }
    return response;
  }

  @override
  void close() {
    _inner.close();
    super.close();
  }
}

/// Live student online presence heartbeat record shown in the Teacher Windows .exe.
class StudentPresenceRecord {
  final String studentName;
  final String studentClass;
  final String deviceId;
  final String platform;
  final String activity;
  final int lastSeenMs;

  const StudentPresenceRecord({
    required this.studentName,
    this.studentClass = '',
    this.deviceId = '',
    this.platform = 'Android',
    this.activity = 'Home',
    required this.lastSeenMs,
  });

  bool get isOnline =>
      DateTime.now().millisecondsSinceEpoch - lastSeenMs <= 120000;

  int get secondsAgo {
    final diff = DateTime.now().millisecondsSinceEpoch - lastSeenMs;
    return diff < 0 ? 0 : diff ~/ 1000;
  }

  Map<String, dynamic> toJson() => {
        'studentName': studentName,
        'studentClass': studentClass,
        'deviceId': deviceId,
        'platform': platform,
        'activity': activity,
        'lastSeenMs': lastSeenMs,
      };

  factory StudentPresenceRecord.fromJson(Map<String, dynamic> json) {
    return StudentPresenceRecord(
      studentName: (json['studentName'] as String? ?? '').trim(),
      studentClass: (json['studentClass'] as String? ?? '').trim(),
      deviceId: (json['deviceId'] as String? ?? '').trim(),
      platform: (json['platform'] as String? ?? 'Android').trim(),
      activity: (json['activity'] as String? ?? 'Home').trim(),
      lastSeenMs: (json['lastSeenMs'] as num?)?.toInt() ??
          DateTime.now().millisecondsSinceEpoch,
    );
  }
}
