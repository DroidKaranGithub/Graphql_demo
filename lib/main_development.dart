import 'package:flutter_avatar_connex/app/app.dart';
import 'package:flutter_avatar_connex/bootstrap.dart';
import 'package:flutter_avatar_connex/config/env/env_development.dart';

Future<void> main() async {
  await EnvDevelopment.init();
  await bootstrap(() => const App());
}
