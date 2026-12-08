import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('coop relay and CSP stay in sync', () async {
    final engine = await File('assets/coop/engine.js').readAsString();
    final html = await File('assets/coop/index.html').readAsString();

    expect(engine, contains('const RELAY_BASE = "https://relay.jehu.cl";'));
    expect(engine, contains('"wss://tracker.openwebtorrent.com"'));
    expect(engine, contains('"wss://tracker.webtorrent.dev"'));
    expect(engine, contains('"wss://tracker.novage.com.ua/announce"'));
    expect(engine, contains('"wss://tracker.peerweb.site/announce"'));

    final connectSrc =
        RegExp(r'connect-src ([^;]+);').firstMatch(html)?.group(1) ?? '';
    expect(connectSrc, isNot(contains('*')));
    for (final origin in const [
      'https://relay.jehu.cl',
      'wss://relay.jehu.cl',
      'wss://tracker.openwebtorrent.com',
      'wss://tracker.webtorrent.dev',
      'wss://tracker.novage.com.ua',
      'wss://tracker.peerweb.site',
    ]) {
      expect(connectSrc, contains(origin), reason: 'CSP must allow $origin');
    }

    expect(
      '$engine\n$html',
      isNot(contains('coop-mod-loader-relay.jehu-cl.workers.dev')),
      reason: 'The legacy relay host must not return to runtime code or CSP',
    );
  });
}
