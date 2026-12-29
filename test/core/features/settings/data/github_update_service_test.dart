import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:petdiary/core/features/settings/data/github_update_service.dart';
import 'package:petdiary/core/features/settings/domain/update_service.dart';

void main() {
  test('парсит latest release и apk asset', () async {
    final service = GithubUpdateService(
      httpGet: () async => (
        status: 200,
        body: jsonEncode({
          'tag_name': 'v0.2.0',
          'html_url': 'https://github.com/garryk3/petdiary/releases/tag/v0.2.0',
          'assets': [
            {
              'name': 'app-release.apk',
              'browser_download_url': 'https://github.com/garryk3/petdiary/releases/download/v0.2.0/app-release.apk',
            },
          ],
        }),
      ),
    );
    final release = await service.fetchLatestRelease();
    expect(release?.tagName, 'v0.2.0');
    expect(release?.apkUrl, contains('app-release.apk'));
    expect(release?.htmlUrl, startsWith('https://'));
  });

  test('404 → null, non-HTTPS ссылки отбрасываются', () async {
    final none = GithubUpdateService(
      httpGet: () async => (status: 404, body: ''),
    );
    expect(await none.fetchLatestRelease(), isNull);

    final bad = GithubUpdateService(
      httpGet: () async => (
        status: 200,
        body: jsonEncode({
          'tag_name': 'v0.2.0',
          'html_url': 'http://insecure.example',
          'assets': [
            {
              'name': 'app-release.apk',
              'browser_download_url': 'file:///tmp/app-release.apk',
            },
          ],
        }),
      ),
    );
    final release = await bad.fetchLatestRelease();
    expect(release?.htmlUrl, isNull);
    expect(release?.apkUrl, isNull);
  });

  test('окончание без tag_name → invalid', () async {
    final service = GithubUpdateService(
      httpGet: () async => (status: 200, body: jsonEncode({})),
    );
    await expectLater(
      service.fetchLatestRelease(),
      throwsA(
        isA<UpdateException>().having(
          (error) => error.kind,
          'kind',
          UpdateErrorKind.invalid,
        ),
      ),
    );
  });
}
