import 'app.dart';
import 'core/init/app_bootstrap.dart';

void main() async {
  await bootstrap(() => const App());
}
