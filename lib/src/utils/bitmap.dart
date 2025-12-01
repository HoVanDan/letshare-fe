import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';

class BitmapHelper {
  static Future<Uint8List> _resize(
    Uint8List markerImageBytes,
    Size size,
  ) async {
    final codec = await ui.instantiateImageCodec(
      markerImageBytes,
      targetWidth: (size.width * 4).toInt(),
      targetHeight: (size.height * 4).toInt(),
    );
    final frameInfo = await codec.getNextFrame();
    final byteData = await frameInfo.image.toByteData(
      format: ui.ImageByteFormat.png,
    );
    return byteData?.buffer.asUint8List() ?? Uint8List(0);
  }

  /// Create marker's icon from locally saved image.
  static Future<Uint8List> fromAssetImage(
    String path, {
    Size size = const Size(50.0, 50.0),
  }) async {
    ByteData data;
    try {
      data = await rootBundle.load(path);
    } catch (e) {
      debugPrint('BitmapHelper.fromAssetImage: failed to load asset "$path": $e');
      return Uint8List(0);
    }
    Uint8List resizedImageBytes = await _resize(
      data.buffer.asUint8List(),
      size,
    );
    return resizedImageBytes;
  }

  /// Create marker's icon from remotely available image.
  static Future<Uint8List> fromNetworkImage(
    String? url, {
    Size size = const Size(50.0, 50.0),
  }) async {
    if (url == null) return Uint8List(0);
    try {
      File markerImageFile = await DefaultCacheManager().getSingleFile(url);
      Uint8List markerImageBytes = await markerImageFile.readAsBytes();
      Uint8List resizedImageBytes = await _resize(markerImageBytes, size);
      return resizedImageBytes;
    } catch (e) {
      debugPrint('BitmapHelper.fromNetworkImage: failed to load "$url": $e');
      return Uint8List(0);
    }
  }

  /// Create marker's icon from material icons or font awesome icons.
  static Future<Uint8List> fromIcon(
    IconData icon, {
    Color color = Colors.black,
    double size = 100.0,
  }) async {
    final pictureRecorder = ui.PictureRecorder();
    final canvas = Canvas(pictureRecorder);
    final textPainter = TextPainter(textDirection: TextDirection.ltr);

    textPainter.text = TextSpan(
      text: String.fromCharCode(icon.codePoint),
      style: TextStyle(
        letterSpacing: 0.0,
        fontSize: size,
        fontFamily: icon.fontFamily,
        package: icon.fontPackage,
        color: color,
      ),
    );
    textPainter.layout();
    textPainter.paint(canvas, Offset.zero);

    final picture = pictureRecorder.endRecording();
    final image = await picture.toImage(size.round(), size.round());
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);

    return bytes?.buffer.asUint8List() ?? Uint8List(0);
  }

  static Future<Uint8List> markerTriangle(
    String path, {
    Size size = const Size(42.0, 42.0),
    Color color = Colors.white,
  }) async {
    final pictureRecorder = ui.PictureRecorder();
    final canvas = Canvas(pictureRecorder);
    final double padding = 10.0;

    final double paddedWidth = size.width + padding * 2;
    final double paddedHeight = size.height + padding * 2;

    final double radius = size.width / 2;
    final double centerX = paddedWidth / 2;
    final double centerY = paddedWidth / 2;

    final Paint shadowPaint =
        Paint()
          ..color = Colors.black.withAlpha(100)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3.0);

    canvas.drawCircle(Offset(centerX, centerY + 5), radius, shadowPaint);

    final circlePaint = Paint()..color = color;
    canvas.drawCircle(Offset(centerX, centerY), radius, circlePaint);

    final trianglePaint =
        Paint()
          ..color = color
          ..style = PaintingStyle.fill;

    final shadowPaintTriangle =
        Paint()
          ..color = Colors.black.withAlpha(100)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4.0);

    final double triangleHeight = size.height * 0.20;
    final double triangleWidth = size.width * 0.30;

    final trianglePath =
        Path()
          ..moveTo(centerX - triangleWidth / 2, paddedHeight - padding)
          ..lineTo(centerX + triangleWidth / 2, paddedHeight - padding)
          ..lineTo(centerX, paddedHeight - padding + triangleHeight)
          ..close();

    canvas.drawPath(trianglePath, trianglePaint);

    final Path shadowTrianglePath = trianglePath.shift(const Offset(0, 5));
    canvas.drawPath(shadowTrianglePath, shadowPaintTriangle);

    Uint8List assetImage = Uint8List(0);
    // If the path looks like a URL - download. Otherwise try loading as asset first.
    final isUrl = path.toLowerCase().startsWith('http://') ||
        path.toLowerCase().startsWith('https://');
    if (isUrl) {
      assetImage = await fromNetworkImage(path, size: size);
    } else {
      assetImage = await fromAssetImage(path, size: size);
      // if asset load failed, try network as fallback (handles bare paths that may actually be URLs)
      if ((assetImage.isEmpty)) {
        assetImage = await fromNetworkImage(path, size: size);
      }
    }
    final image = await decodeImageFromList(assetImage);
    paintImage(
      canvas: canvas,
      image: image,
      rect: Rect.fromCenter(
        center: Offset(centerX, centerX),
        width: size.width,
        height: size.height,
      ),
      fit: BoxFit.fill,
    );

    final img = await pictureRecorder.endRecording().toImage(
      paddedWidth.toInt(),
      (paddedHeight + triangleHeight).toInt(),
    );

    final byteData = await img.toByteData(format: ui.ImageByteFormat.png);

    return byteData?.buffer.asUint8List() ?? Uint8List(0);
  }
}
