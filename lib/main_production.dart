import 'package:flutter_avatar_connex/app/app.dart';
import 'package:flutter_avatar_connex/bootstrap.dart';
import 'package:flutter_avatar_connex/config/env/env_production.dart';

Future<void> main() async {
  await EnvProduction.init();
  await bootstrap(() => const App());
}
