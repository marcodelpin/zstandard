import 'dart:typed_data';

import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'zstandard_platform_interface_method_channel.dart';

/// Abstract platform interface for Zstandard compression and decompression.
///
/// All platform implementations (Android, iOS, macOS, Linux, Windows, web)
/// must extend this class and implement [getPlatformVersion], [compress],
/// and [decompress]. They register themselves by setting [instance].
///
/// Application code should use the main [zstandard] package, not this interface.
abstract class ZstandardPlatform extends PlatformInterface {
  /// Constructs a [ZstandardPlatform].
  ZstandardPlatform() : super(token: _token);

  static final Object _token = Object();

  static ZstandardPlatform _instance = MethodChannelZstandardPlatform();

  /// The default instance of [ZstandardPlatform] to use.
  ///
  /// Defaults to [MethodChannelZstandardPlatform]. Platform packages set this
  /// in their registerWith() (or equivalent) so the main plugin uses the
  /// native implementation.
  static ZstandardPlatform get instance => _instance;

  /// Sets the platform implementation.
  ///
  /// Only instances created with the correct token (from this package) can
  /// be set. Platform-specific implementations call this when they register.
  static set instance(ZstandardPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  /// Returns a platform-specific version or identifier string.
  ///
  /// Default implementation throws [UnimplementedError].
  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }

  /// Compresses [data] at the given [compressionLevel] (1–22).
  ///
  /// Default implementation throws [UnimplementedError].
  Future<Uint8List?> compress(Uint8List data, int compressionLevel) {
    throw UnimplementedError('compress() has not been implemented.');
  }

  /// Decompresses Zstandard-compressed [data].
  ///
  /// Default implementation throws [UnimplementedError].
  Future<Uint8List?> decompress(Uint8List data) {
    throw UnimplementedError('decompress() has not been implemented.');
  }

  /// Compresses [data] using [dictionary] at the given [compressionLevel].
  ///
  /// The dictionary is a precomputed byte blob (typically produced by
  /// `zstd --train`) that seeds the compressor with common patterns from
  /// the target corpus. Per-blob savings can significantly exceed plain
  /// compression when the corpus is homogeneous (e.g. 30-40% on small,
  /// structurally similar payloads like JSON rows or liturgical texts).
  ///
  /// The output frame references the dictionary — decompression MUST use
  /// the SAME dictionary bytes via [decompressWithDictionary].
  ///
  /// [compressionLevel] must be between 1 (fastest) and 22 (best ratio).
  /// Returns the compressed bytes, or null if compression failed.
  ///
  /// Default implementation throws [UnimplementedError]. Platforms that
  /// do not support dictionary compression (e.g. web) may leave this
  /// unimplemented; consumers should catch [UnimplementedError] and fall
  /// back to plain [compress] on those platforms.
  Future<Uint8List?> compressWithDictionary(
    Uint8List data,
    Uint8List dictionary,
    int compressionLevel,
  ) {
    throw UnimplementedError(
        'compressWithDictionary() has not been implemented.');
  }

  /// Decompresses [data] that was compressed with [dictionary].
  ///
  /// The dictionary MUST be byte-identical to the one used during
  /// compression; otherwise decompression will fail and null is returned.
  ///
  /// Default implementation throws [UnimplementedError]. See
  /// [compressWithDictionary] for platform support notes.
  Future<Uint8List?> decompressWithDictionary(
    Uint8List data,
    Uint8List dictionary,
  ) {
    throw UnimplementedError(
        'decompressWithDictionary() has not been implemented.');
  }
}
