import 'package:get_it/get_it.dart';
import 'package:stacked_cli/src/services/colorized_log_service.dart';
import 'package:stacked_cli/src/services/config_service.dart';
import 'package:stacked_cli/src/services/file_service.dart';
import 'package:stacked_cli/src/services/flutter_test_service.dart';
import 'package:stacked_cli/src/services/path_service.dart';
import 'package:stacked_cli/src/services/posthog_service.dart';
import 'package:stacked_cli/src/services/process_service.dart';
import 'package:stacked_cli/src/services/pub_service.dart';
import 'package:stacked_cli/src/services/pubspec_service.dart';
import 'package:stacked_cli/src/services/template_service.dart';
import 'package:stacked_cli/src/templates/template_helper.dart';

final locator = GetIt.I;

Future setupLocator() async {
  locator.registerLazySingleton(() => ColorizedLogService());
  locator.registerLazySingleton(() => PubspecService());
  locator.registerLazySingleton(() => PathService());
  locator.registerLazySingleton(() => TemplateService());
  locator.registerLazySingleton(() => FileService());
  locator.registerLazySingleton(() => TemplateHelper());
  locator.registerLazySingleton(() => ProcessService());
  locator.registerLazySingleton(() => ConfigService());
  locator.registerLazySingleton(() => PubService());
  locator.registerLazySingleton(() => FlutterTestService());

  final posthogService = PosthogService();
  await posthogService.init();
  locator.registerSingleton(posthogService);
}
