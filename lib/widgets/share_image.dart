import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

/// Turns the widget under [boundaryKey] (a RepaintBoundary) into a PNG
/// and opens the phone's share sheet (WhatsApp, Instagram, etc.).
Future<void> shareWidgetAsImage(
  BuildContext context, {
  required GlobalKey boundaryKey,
  required String fileName,
  required String text,
}) async {
  final box = context.findRenderObject() as RenderBox?;
  final origin = box == null ? null : box.localToGlobal(Offset.zero) & box.size;
  final boundary =
      boundaryKey.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  final image = await boundary.toImage(pixelRatio: 3);
  final data = await image.toByteData(format: ui.ImageByteFormat.png);
  if (data == null) return;
  await SharePlus.instance.share(
    ShareParams(
      text: text,
      files: [
        XFile.fromData(
          data.buffer.asUint8List(),
          mimeType: 'image/png',
          name: fileName,
        ),
      ],
      sharePositionOrigin: origin,
    ),
  );
}
