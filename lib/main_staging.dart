import 'package:flutter_avatar_connex/app/app.dart';
import 'package:flutter_avatar_connex/bootstrap.dart';
import 'package:flutter_avatar_connex/config/env/env_staging.dart';
import 'package:flutter_avatar_connex/global_container.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Future<void> main() async {
  await EnvStaging.init();
  await bootstrap(
    () => UncontrolledProviderScope(
      container: globalContainer,
      child: const App(),
    ),
  );
}
