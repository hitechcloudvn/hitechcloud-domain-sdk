// Example: credentials come from HITECHCLOUD_TOKEN.
// Run: dart run example/example.dart
import 'package:hitechcloud_domain/hitechcloud_domain.dart';

Future<void> main() async {
  final client = Domain();
  try {
    final result = await client.domains.domain2();
    print(result);
  } on ApiException catch (e) {
    print('HTTP ${e.status} ${e.code ?? ''}: ${e.message}');
  } finally {
    client.close();
  }
}
