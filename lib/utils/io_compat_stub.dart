import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/widgets.dart';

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
  bool existsSync() => false;
  Future<bool> exists() async => false;
  Directory get parent => Directory('');
  Future<FileSystemEntity> delete({bool recursive = false}) async => this;
  void deleteSync({bool recursive = false}) {}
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

  Future<String> readAsString({Encoding encoding = utf8}) async => '';
  String readAsStringSync({Encoding encoding = utf8}) => '';
  Future<Uint8List> readAsBytes() async => Uint8List(0);
  Uint8List readAsBytesSync() => Uint8List(0);
  Future<File> writeAsString(
    String contents, {
    FileMode mode = FileMode.write,
    Encoding encoding = utf8,
    bool flush = false,
  }) async =>
      this;
  void writeAsStringSync(
    String contents, {
    FileMode mode = FileMode.write,
    Encoding encoding = utf8,
    bool flush = false,
  }) {}
  Future<File> writeAsBytes(
    List<int> bytes, {
    FileMode mode = FileMode.write,
    bool flush = false,
  }) async =>
      this;
  void writeAsBytesSync(
    List<int> bytes, {
    FileMode mode = FileMode.write,
    bool flush = false,
  }) {}
  Future<File> create({bool recursive = false, bool exclusive = false}) async =>
      this;
  void createSync({bool recursive = false, bool exclusive = false}) {}
  Future<File> copy(String newPath) async => File(newPath);
  File copySync(String newPath) => File(newPath);
  Future<File> rename(String newPath) async => File(newPath);
  Future<int> length() async => 0;
  int lengthSync() => 0;
  Future<DateTime> lastModified() async =>
      DateTime.fromMillisecondsSinceEpoch(0);
  DateTime lastModifiedSync() => DateTime.fromMillisecondsSinceEpoch(0);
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
  void set(String name, Object value, {bool preserveHeaderCase = false}) {}
  void add(String name, Object value, {bool preserveHeaderCase = false}) {}
  String? value(String name) => null;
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
  final HttpHeaders headers = HttpHeaders();
  bool followRedirects = true;
  int maxRedirects = 5;
  int contentLength = -1;
  void write(Object? obj) {}
  void add(List<int> data) {}
  Future<HttpClientResponse> close() async => HttpClientResponse();
}

class HttpClientResponse extends Stream<List<int>> {
  final int statusCode = 200;
  final HttpHeaders headers = HttpHeaders();

  @override
  StreamSubscription<List<int>> listen(
    void Function(List<int> event)? onData, {
    Function? onError,
    void Function()? onDone,
    bool? cancelOnError,
  }) =>
      const Stream<List<int>>.empty().listen(
        onData,
        onError: onError,
        onDone: onDone,
        cancelOnError: cancelOnError,
      );
}

class HttpClient {
  Duration? connectionTimeout;
  String? userAgent;
  Future<HttpClientRequest> getUrl(Uri url) async => HttpClientRequest();
  Future<HttpClientRequest> postUrl(Uri url) async => HttpClientRequest();
  Future<HttpClientRequest> putUrl(Uri url) async => HttpClientRequest();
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
