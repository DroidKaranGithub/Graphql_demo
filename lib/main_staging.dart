import 'package:flutter_avatar_connex/app/app.dart';
import 'package:flutter_avatar_connex/bootstrap.dart';
import 'package:flutter_avatar_connex/config/env/env_staging.dart';

void main() {
  EnvStaging.init();
  bootstrap(() => const App());
}
