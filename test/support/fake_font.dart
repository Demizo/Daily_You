import 'dart:typed_data';

Uint8List fakeFont({int signature = 0x00010000}) =>
    (ByteData(64)..setUint32(0, signature)).buffer.asUint8List();
