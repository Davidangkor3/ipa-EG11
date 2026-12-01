import 'dart:async';
import 'dart:convert';
import 'dart:js_interop';
import 'dart:typed_data';
import 'package:flutter/widgets.dart';
import 'package:http/http.dart' as http;

@JS('window.localStorage.getItem')
external JSString? _jsLocalStorageGet(JSString key);

@JS('window.localStorage.setItem')
external void _jsLocalStorageSet(JSString key, JSString value);

@JS('window.localStorage.removeItem')
external void _jsLocalStorageRemove(JSString key);

const String _kWebFsPrefix = 'eg11_fs_v1::';
final Map<String, String> _webMemoryFsFallback = <String, String>{};

String _webFsKey(String path) => '$_kWebFsPrefix${path.trim()}';

String? _webFsRead(String path) {
  final key = _webFsKey(path);
  try {
    final val = _jsLocalStorageGet(key.toJS);
    if (val != null) return val.toDart;
  } catch (_) {}
  return _webMemoryFsFallback[key];
}

void _webFsWrite(String path, String contents) {
  final key = _webFsKey(path);
  _webMemoryFsFallback[key] = contents;
  try {
    _jsLocalStorageSet(key.toJS, contents.toJS);
  } catch (_) {
    // localStorage quota exceeded or unavailable; in-memory fallback already updated.
  }
}

void _webFsDelete(String path) {
  final key = _webFsKey(path);
  _webMemoryFsFallback.remove(key);
  try {
    _jsLocalStorageRemove(key.toJS);
  } catch (_) {}
}

bool _webFsExists(String path) => _webFsRead(path) != null;

Widget buildLocalFileImage(
  String path, {
  BoxFit? fit,
  double? width,
  double? height,
  Widget Function(BuildContext, Object, StackTrace?)? errorBuilder,
}) {
  return const SizedBox.shrink();
}

ImageProvider<Object> localFileImageProvider(String path) {
  return const AssetImage('assets/logo.png');
}

class Platform {
  static bool get isWindows => false;
  static bool get isAndroid => false;
  static bool get isIOS => false;
  static bool get isMacOS => false;
  static bool get isLinux => false;
  static bool get isFuchsia => false;
  static String get operatingSystem => 'web';
  static String get pathSeparator => '/';
  static String get resolvedExecutable => '';
  static Map<String, String> get environment => const {};
}

class FileMode {
  static const read = FileMode._(0);
  static const write = FileMode._(1);
  static const append = FileMode._(2);
  static const writeOnly = FileMode._(3);
  static const writeOnlyAppend = FileMode._(4);
  final int _mode;
  const FileMode._(this._mode);
  int get mode => _mode;
}

abstract class FileSystemEntity {
  String get path;
  Uri get uri => Uri.file(path);
  bool existsSync() => _webFsExists(path);
  Future<bool> exists() async => _webFsExists(path);
  Directory get parent => Directory('');
  Future<FileSystemEntity> delete({bool recursive = false}) async {
    _webFsDelete(path);
    return this;
  }

  void deleteSync({bool recursive = false}) => _webFsDelete(path);
  Future<FileStat> stat() async => FileStat._();
  FileStat statSync() => FileStat._();
}

class FileStat {
  FileStat._();
  DateTime get modified => DateTime.fromMillisecondsSinceEpoch(0);
  int get size => 0;
}

class File extends FileSystemEntity {
  @override
  final String path;
  File(this.path);

  Future<String> readAsString({Encoding encoding = utf8}) async =>
      _webFsRead(path) ?? '';
  String readAsStringSync({Encoding encoding = utf8}) => _webFsRead(path) ?? '';
  Future<Uint8List> readAsBytes() async {
    final s = _webFsRead(path);
    if (s == null || s.isEmpty) return Uint8List(0);
    return Uint8List.fromList(utf8.encode(s));
  }

  Uint8List readAsBytesSync() {
    final s = _webFsRead(path);
    if (s == null || s.isEmpty) return Uint8List(0);
    return Uint8List.fromList(utf8.encode(s));
  }

  Future<File> writeAsString(
    String contents, {
    FileMode mode = FileMode.write,
    Encoding encoding = utf8,
    bool flush = false,
  }) async {
    if (mode == FileMode.append || mode == FileMode.writeOnlyAppend) {
      _webFsWrite(path, '${_webFsRead(path) ?? ''}$contents');
    } else {
      _webFsWrite(path, contents);
    }
    return this;
  }

  void writeAsStringSync(
    String contents, {
    FileMode mode = FileMode.write,
    Encoding encoding = utf8,
    bool flush = false,
  }) {
    if (mode == FileMode.append || mode == FileMode.writeOnlyAppend) {
      _webFsWrite(path, '${_webFsRead(path) ?? ''}$contents');
    } else {
      _webFsWrite(path, contents);
    }
  }

  Future<File> writeAsBytes(
    List<int> bytes, {
    FileMode mode = FileMode.write,
    bool flush = false,
  }) async {
    try {
      _webFsWrite(path, utf8.decode(bytes, allowMalformed: true));
    } catch (_) {}
    return this;
  }

  void writeAsBytesSync(
    List<int> bytes, {
    FileMode mode = FileMode.write,
    bool flush = false,
  }) {
    try {
      _webFsWrite(path, utf8.decode(bytes, allowMalformed: true));
    } catch (_) {}
  }

  Future<File> create({bool recursive = false, bool exclusive = false}) async {
    if (!_webFsExists(path)) {
      _webFsWrite(path, '');
    }
    return this;
  }

  void createSync({bool recursive = false, bool exclusive = false}) {
    if (!_webFsExists(path)) {
      _webFsWrite(path, '');
    }
  }

  Future<File> copy(String newPath) async {
    final existing = _webFsRead(path);
    if (existing != null) _webFsWrite(newPath, existing);
    return File(newPath);
  }

  File copySync(String newPath) {
    final existing = _webFsRead(path);
    if (existing != null) _webFsWrite(newPath, existing);
    return File(newPath);
  }

  Future<File> rename(String newPath) async {
    final existing = _webFsRead(path);
    if (existing != null) {
      _webFsWrite(newPath, existing);
      _webFsDelete(path);
    }
    return File(newPath);
  }

  Future<int> length() async => (_webFsRead(path) ?? '').length;
  int lengthSync() => (_webFsRead(path) ?? '').length;
  Future<DateTime> lastModified() async => DateTime.now();
  DateTime lastModifiedSync() => DateTime.now();
  Stream<List<int>> openRead([int? start, int? end]) => const Stream.empty();
  IOSink openWrite({FileMode mode = FileMode.write, Encoding encoding = utf8}) =>
      IOSink();
}

class IOSink implements StreamConsumer<List<int>> {
  void add(List<int> data) {}
  void write(Object? object) {}
  @override
  Future<dynamic> addStream(Stream<List<int>> stream) async {}
  Future<void> flush() async {}
  @override
  Future<void> close() async {}
}

class Directory extends FileSystemEntity {
  @override
  final String path;
  Directory(this.path);

  static Directory get current => Directory('/');
  static Directory get systemTemp => Directory('/tmp');

  @override
  bool existsSync() => true;

  @override
  Future<bool> exists() async => true;

  Future<Directory> create({bool recursive = false}) async => this;
  void createSync({bool recursive = false}) {}
  Stream<FileSystemEntity> list({
    bool recursive = false,
    bool followLinks = true,
  }) =>
      const Stream.empty();
  List<FileSystemEntity> listSync({
    bool recursive = false,
    bool followLinks = true,
  }) =>
      const [];
}

class ProcessResult {
  final int pid;
  final int exitCode;
  final dynamic stdout;
  final dynamic stderr;
  ProcessResult(this.pid, this.exitCode, this.stdout, this.stderr);
}

class Process {
  Future<int> get exitCode async => 0;
  bool kill([dynamic signal]) => true;

  static Future<ProcessResult> run(
    String executable,
    List<String> arguments, {
    String? workingDirectory,
    Map<String, String>? environment,
    bool includeParentEnvironment = true,
    bool runInShell = false,
    Encoding? stdoutEncoding,
    Encoding? stderrEncoding,
  }) async =>
      ProcessResult(0, 1, '', 'Not supported on web');

  static Future<Process> start(
    String executable,
    List<String> arguments, {
    String? workingDirectory,
    Map<String, String>? environment,
    bool includeParentEnvironment = true,
    bool runInShell = false,
  }) async =>
      throw UnsupportedError('Process.start not supported on web');
}

class InternetAddressType {
  static const IPv4 = InternetAddressType._('IPv4');
  static const IPv6 = InternetAddressType._('IPv6');
  static const any = InternetAddressType._('any');
  final String name;
  const InternetAddressType._(this.name);
}

class InternetAddress {
  final String address;
  final InternetAddressType type;
  final bool isLoopback;
  const InternetAddress(
    this.address, {
    this.type = InternetAddressType.IPv4,
    this.isLoopback = false,
  });
  static const InternetAddress anyIPv4 = InternetAddress('0.0.0.0');
  static const InternetAddress loopbackIPv4 =
      InternetAddress('127.0.0.1', isLoopback: true);
}

class NetworkInterface {
  final String name;
  final List<InternetAddress> addresses;
  const NetworkInterface(this.name, this.addresses);
  static Future<List<NetworkInterface>> list({
    bool includeLoopback = false,
    bool includeLinkLocal = false,
    InternetAddressType type = InternetAddressType.any,
  }) async =>
      const [];
}

class ContentType {
  final String mimeType;
  final String? charset;
  const ContentType(String primaryType, String subType, {this.charset})
      : mimeType = '$primaryType/$subType';
  static const json = ContentType('application', 'json', charset: 'utf-8');
  static const html = ContentType('text', 'html', charset: 'utf-8');
  static const text = ContentType('text', 'plain', charset: 'utf-8');
  static const binary = ContentType('application', 'octet-stream');
  static ContentType parse(String value) => ContentType(value, '');
  @override
  String toString() =>
      charset != null && charset!.isNotEmpty ? '$mimeType; charset=$charset' : mimeType;
}

class HttpException implements Exception {
  final String message;
  final Uri? uri;
  const HttpException(this.message, {this.uri});
  @override
  String toString() => 'HttpException: $message';
}

class HttpStatus {
  static const int ok = 200;
  static const int noContent = 204;
  static const int badRequest = 400;
  static const int unauthorized = 401;
  static const int forbidden = 403;
  static const int notFound = 404;
  static const int methodNotAllowed = 405;
  static const int internalServerError = 500;
}

class HttpHeaders {
  static const String userAgentHeader = 'user-agent';
  static const String contentTypeHeader = 'content-type';
  static const String authorizationHeader = 'authorization';
  ContentType? contentType;
  final Map<String, String> _values = <String, String>{};

  void set(String name, Object value, {bool preserveHeaderCase = false}) {
    _values[name.toLowerCase()] = value.toString();
  }

  void add(String name, Object value, {bool preserveHeaderCase = false}) {
    _values[name.toLowerCase()] = value.toString();
  }

  String? value(String name) => _values[name.toLowerCase()];

  Map<String, String> toHeaderMap() {
    final map = <String, String>{..._values};
    // Skip setting Content-Type on ntfy.sh POSTs to avoid unnecessary CORS preflight
    // unless explicitly non-JSON; ntfy.sh accepts plain text JSON bodies cleanly.
    if (contentType != null &&
        !map.containsKey('content-type') &&
        contentType!.mimeType != 'application/json') {
      map['content-type'] = contentType.toString();
    }
    return map;
  }
}

class HttpResponse {
  int statusCode = 200;
  final HttpHeaders headers = HttpHeaders();
  void write(Object? obj) {}
  void add(List<int> data) {}
  Future<dynamic> addStream(Stream<List<int>> stream) async {}
  Future<void> close() async {}
}

class HttpRequest extends Stream<Uint8List> {
  final String method = 'GET';
  final Uri uri = Uri();
  final HttpHeaders headers = HttpHeaders();
  final HttpResponse response = HttpResponse();

  @override
  StreamSubscription<Uint8List> listen(
    void Function(Uint8List event)? onData, {
    Function? onError,
    void Function()? onDone,
    bool? cancelOnError,
  }) =>
      const Stream<Uint8List>.empty().listen(
        onData,
        onError: onError,
        onDone: onDone,
        cancelOnError: cancelOnError,
      );
}

class HttpServer extends Stream<HttpRequest> {
  final int port = 0;
  final InternetAddress address = InternetAddress.loopbackIPv4;

  static Future<HttpServer> bind(
    dynamic address,
    int port, {
    int backlog = 0,
    bool v6Only = false,
    bool shared = false,
  }) async =>
      throw UnsupportedError('HttpServer.bind not supported on web');

  Future<void> close({bool force = false}) async {}

  @override
  StreamSubscription<HttpRequest> listen(
    void Function(HttpRequest event)? onData, {
    Function? onError,
    void Function()? onDone,
    bool? cancelOnError,
  }) =>
      const Stream<HttpRequest>.empty().listen(
        onData,
        onError: onError,
        onDone: onDone,
        cancelOnError: cancelOnError,
      );
}

class HttpClientRequest {
  final String _method;
  final Uri _url;
  final Duration? _timeout;
  final HttpHeaders headers = HttpHeaders();
  bool followRedirects = true;
  int maxRedirects = 5;
  int contentLength = -1;
  final List<int> _bodyBytes = <int>[];

  HttpClientRequest(this._method, this._url, this._timeout);

  void write(Object? obj) {
    if (obj != null) {
      _bodyBytes.addAll(utf8.encode(obj.toString()));
    }
  }

  void add(List<int> data) {
    _bodyBytes.addAll(data);
  }

  Future<HttpClientResponse> close() async {
    // Avoid mixed-content errors when HTTPS web page tries LAN HTTP IPs.
    if (_url.scheme == 'http') {
      throw const HttpException('Insecure HTTP LAN request skipped on Web');
    }
    final client = http.Client();
    try {
      final req = http.Request(_method, _url);
      final customHeaders = headers.toHeaderMap();
      customHeaders.remove('user-agent');
      if (customHeaders.isNotEmpty) {
        req.headers.addAll(customHeaders);
      }
      if (_bodyBytes.isNotEmpty) {
        req.bodyBytes = _bodyBytes;
      }
      final fut = client.send(req).then(http.Response.fromStream);
      final resp = _timeout != null ? await fut.timeout(_timeout) : await fut;
      final respHeaders = HttpHeaders();
      resp.headers.forEach((k, v) => respHeaders.set(k, v));
      return HttpClientResponse(
        statusCode: resp.statusCode,
        bodyBytes: resp.bodyBytes,
        headers: respHeaders,
      );
    } finally {
      client.close();
    }
  }
}

class HttpClientResponse extends Stream<List<int>> {
  final int statusCode;
  final HttpHeaders headers;
  final Uint8List _bodyBytes;

  HttpClientResponse({
    this.statusCode = 200,
    Uint8List? bodyBytes,
    HttpHeaders? headers,
  })  : _bodyBytes = bodyBytes ?? Uint8List(0),
        headers = headers ?? HttpHeaders();

  @override
  StreamSubscription<List<int>> listen(
    void Function(List<int> event)? onData, {
    Function? onError,
    void Function()? onDone,
    bool? cancelOnError,
  }) =>
      Stream<List<int>>.fromIterable(
        _bodyBytes.isEmpty ? const <List<int>>[] : <List<int>>[_bodyBytes],
      ).listen(
        onData,
        onError: onError,
        onDone: onDone,
        cancelOnError: cancelOnError,
      );
}

class HttpClient {
  Duration? connectionTimeout;
  String? userAgent;
  Future<HttpClientRequest> getUrl(Uri url) async =>
      HttpClientRequest('GET', url, connectionTimeout);
  Future<HttpClientRequest> postUrl(Uri url) async =>
      HttpClientRequest('POST', url, connectionTimeout);
  Future<HttpClientRequest> putUrl(Uri url) async =>
      HttpClientRequest('PUT', url, connectionTimeout);
  void close({bool force = false}) {}
}

class RawSocketEvent {
  static const read = RawSocketEvent._('read');
  static const write = RawSocketEvent._('write');
  static const readClosed = RawSocketEvent._('readClosed');
  static const closed = RawSocketEvent._('closed');
  final String name;
  const RawSocketEvent._(this.name);
}

class Datagram {
  final Uint8List data;
  final InternetAddress address;
  final int port;
  const Datagram(this.data, this.address, this.port);
}

class RawDatagramSocket extends Stream<RawSocketEvent> {
  bool broadcastEnabled = false;
  int get port => 0;

  static Future<RawDatagramSocket> bind(
    dynamic host,
    int port, {
    bool reuseAddress = true,
    bool reusePort = false,
    int ttl = 1,
  }) async =>
      throw UnsupportedError('RawDatagramSocket not supported on web');

  Datagram? receive() => null;
  int send(List<int> buffer, InternetAddress address, int port) => 0;
  void close() {}

  @override
  StreamSubscription<RawSocketEvent> listen(
    void Function(RawSocketEvent event)? onData, {
    Function? onError,
    void Function()? onDone,
    bool? cancelOnError,
  }) =>
      const Stream<RawSocketEvent>.empty().listen(
        onData,
        onError: onError,
        onDone: onDone,
        cancelOnError: cancelOnError,
      );
}

class SocketException implements Exception {
  final String message;
  const SocketException(this.message);
  @override
  String toString() => 'SocketException: $message';
}

class FileSystemException implements Exception {
  final String message;
  const FileSystemException([this.message = '']);
  @override
  String toString() => 'FileSystemException: $message';
}

void exit(int code) {}
void sleep(Duration duration) {}
int get pid => 0;
