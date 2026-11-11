/// NOTE: This is generated code from the compileTemplates command. Do not modify by hand
///       This file should be checked into source control.

// -------- CLAUDEMdStk Template Data ----------

const String kAppWebTemplateCLAUDEMdStkPath = 'CLAUDE.md.stk';

const String kAppWebTemplateCLAUDEMdStkContent = '''
@AGENTS.md

''';

// --------------------------------------------------

// -------- StackedJsonStk Template Data ----------

const String kAppWebTemplateStackedJsonStkPath = 'stacked.json.stk';

const String kAppWebTemplateStackedJsonStkContent = '''
{
    "bottom_sheets_path": "ui/bottom_sheets",
    "dialogs_path": "ui/dialogs",
    "line_length": 80,
    "locator_name": "locator",
    "prefer_web": true,
    "register_mocks_function": "registerServices",
    "services_path": "services",
    "stacked_app_file_path": "app/app.dart",
    "test_helpers_file_path": "helpers/test_helpers.dart",
    "test_services_path": "services",
    "test_views_path": "viewmodels",
    "test_widgets_path": "widget_models",
    "v1": false,
    "views_path": "ui/views",
    "widgets_path": "ui/widgets/common"
}
''';

// --------------------------------------------------

// -------- HomeJourneyTest Template Data ----------

const String kAppWebTemplateHomeJourneyTestPath =
    'test/behavior/home_journey_test.dart.stk';

const String kAppWebTemplateHomeJourneyTestContent = '''
import '../fixtures/fixtures.dart';
import '../harness.dart';

void main() {
  journey('user increments the counter', () async {
    await precondition('HomeViewModel');

    await act(
      'incrementCounter',
      until: (n) => n.state['counterLabel'] == 'Counter is: 1',
    );
  }, fixtures: Fixtures.defaults);

  // A second journey in the same file checks that nothing leaks between
  // journeys, such as router state.
  journey('user opens the dialog and dismisses it', () async {
    await precondition('HomeViewModel');

    await act('showDialog', until: (n) => n.overlay?['type'] == 'dialog');
    expectOverlay({
      'title': 'Stacked Rocks!',
      'description': 'Give stacked 0 stars on Github',
    });

    await act('dismiss', until: (n) => n.name == 'HomeViewModel');
  }, fixtures: Fixtures.defaults);
}

''';

// --------------------------------------------------

// -------- UnknownViewmodelTest Template Data ----------

const String kAppWebTemplateUnknownViewmodelTestPath =
    'test/viewmodels/unknown_viewmodel_test.dart.stk';

const String kAppWebTemplateUnknownViewmodelTestContent = '''
import 'package:flutter_test/flutter_test.dart';
import 'package:{{packageName}}/{{{relativeLocatorFilePath}}}';

import '../helpers/test_helpers.dart';

void main() {
  group('UnknownViewModel Tests -', () {
    setUp(() => registerServices());
    tearDown(() => locator.reset());
  });
}
''';

// --------------------------------------------------

// -------- HomeViewmodelTest Template Data ----------

const String kAppWebTemplateHomeViewmodelTestPath =
    'test/viewmodels/home_viewmodel_test.dart.stk';

const String kAppWebTemplateHomeViewmodelTestContent = '''
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:{{packageName}}/{{{relativeBottomSheetFilePath}}}';
import 'package:{{packageName}}/{{{relativeLocatorFilePath}}}';
import 'package:{{packageName}}/ui/common/app_strings.dart';
import 'package:{{packageName}}/{{{viewImportPath}}}/home/home_viewmodel.dart';

import '{{{viewTestHelpersImport}}}';

void main() {
  HomeViewModel getModel() => HomeViewModel();

  group('HomeViewmodelTest -', () {
    setUp(() => registerServices());
    tearDown(() => locator.reset());

    group('incrementCounter -', () {
      test('When called once should return  Counter is: 1', () {
        final model = getModel();
        model.incrementCounter();
        expect(model.counterLabel, 'Counter is: 1');
      });
    });

    group('showBottomSheet -', () {
      test('When called, should show custom bottom sheet using notice variant',
          () {
        final bottomSheetService = getAndRegisterBottomSheetService();

        final model = getModel();
        model.showBottomSheet();
        verify(bottomSheetService.showCustomSheet(
          variant: BottomSheetType.notice,
          title: ksHomeBottomSheetTitle,
          description: ksHomeBottomSheetDescription,
        ));
      });
    });
  });
}

''';

// --------------------------------------------------

// -------- NoticeSheetModelTest Template Data ----------

const String kAppWebTemplateNoticeSheetModelTestPath =
    'test/viewmodels/notice_sheet_model_test.dart.stk';

const String kAppWebTemplateNoticeSheetModelTestContent = '''
import 'package:flutter_test/flutter_test.dart';
import 'package:{{packageName}}/{{{relativeLocatorFilePath}}}';

import '{{{viewTestHelpersImport}}}';

void main() {
  group('InfoAlertDialogModel Tests -', () {
    setUp(() => registerServices());
    tearDown(() => locator.reset());
  });
}

''';

// --------------------------------------------------

// -------- InfoAlertDialogModelTest Template Data ----------

const String kAppWebTemplateInfoAlertDialogModelTestPath =
    'test/viewmodels/info_alert_dialog_model_test.dart.stk';

const String kAppWebTemplateInfoAlertDialogModelTestContent = '''
import 'package:flutter_test/flutter_test.dart';
import 'package:{{packageName}}/{{{relativeLocatorFilePath}}}';

import '{{{viewTestHelpersImport}}}';

void main() {
  group('InfoAlertDialogModel Tests -', () {
    setUp(() => registerServices());
    tearDown(() => locator.reset());
  });
}

''';

// --------------------------------------------------

// -------- Harness Template Data ----------

const String kAppWebTemplateHarnessPath = 'test/harness.dart.stk';

const String kAppWebTemplateHarnessContent = '''
import 'package:flutter/painting.dart';
import 'package:stacked_test/stacked_test.dart';
import 'package:{{packageName}}/main.dart';
import 'package:{{packageName}}/{{{relativeLocatorFilePath}}}';
import 'package:{{packageName}}/{{{relativeRouterFilePath}}}';
import 'package:{{packageName}}/{{{relativeDialogFilePath}}}';
import 'package:{{packageName}}/{{{relativeBottomSheetFilePath}}}';
import 'package:{{packageName}}/stacked.introspection.dart';

export 'package:flutter_test/flutter_test.dart';
export 'package:stacked_test/stacked_test.dart';

/// How journeys boot this app. Fixtures are applied after setupLocator.
final journeyConfig = JourneyConfig(
  setupLocator: () => setupLocator(stackedRouter: stackedRouter),
  setupUi: () {
    setupDialogUi();
    setupBottomSheetUi();
    setupIntrospection();
  },
  app: () => const MainApp(),
  // Web apps are mainly used on a desktop screen.
  surfaceSize: const Size(1280, 800),
  devicePixelRatio: 1.0,
);

/// Declares a journey: a test that drives this app through its ViewModels.
void journey(
  String description,
  Future<void> Function() body, {
  FixtureSet fixtures = FixtureSet.none,
  bool skip = false,
}) =>
    stackedJourney(
      description,
      body,
      config: journeyConfig,
      fixtures: fixtures,
      skip: skip,
    );

''';

// --------------------------------------------------

// -------- Fixtures Template Data ----------

const String kAppWebTemplateFixturesPath = 'test/fixtures/fixtures.dart.stk';

const String kAppWebTemplateFixturesContent = '''
import 'package:stacked_test/stacked_test.dart';

/// Named fixture sets for journeys and `stacked explore --fixtures`.
///
/// Add a fake for every service that talks to the network or the platform.
/// Write each set as a getter so every journey gets fresh fakes:
///
/// ```dart
/// static FixtureSet get signedOut => FixtureSet([
///       fixture<AuthService>(FakeAuthService()),
///     ], name: 'signedOut');
/// ```
class Fixtures {
  Fixtures._();

  static const defaults = FixtureSet([], name: 'defaults');
}

''';

// --------------------------------------------------

// -------- HomeViewGoldenTest Template Data ----------

const String kAppWebTemplateHomeViewGoldenTestPath =
    'test/goldens/home_view_golden_test.dart.stk';

const String kAppWebTemplateHomeViewGoldenTestContent = '''
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:golden_toolkit/golden_toolkit.dart';
import 'package:{{packageName}}/{{{relativeLocatorFilePath}}}';
import 'package:{{packageName}}/{{{relativeRouterFilePath}}}';
import 'package:{{packageName}}/ui/views/home/home_view.dart';

void main() {
  setUpAll(() => setupLocator(stackedRouter: stackedRouter));
  tearDownAll(() => locator.reset());

  testGoldens('HomeView - default state', (tester) async {
    await loadAppFonts();
    
    // Set device pixel ratio and size for web
    await tester.binding.setSurfaceSize(const Size(1280, 800));
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetDevicePixelRatio);
    
    await tester.pumpWidget(
      const MediaQuery(
        data: MediaQueryData(
          size: Size(1280, 800),
          devicePixelRatio: 1.0,
        ),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          home: HomeView(),
        ),
      ),
    );

    await screenMatchesGolden(tester, 'home_view_default');
  });
}

''';

// --------------------------------------------------

// -------- TestHelpers Template Data ----------

const String kAppWebTemplateTestHelpersPath =
    'test/helpers/test_helpers.dart.stk';

const String kAppWebTemplateTestHelpersContent = '''
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:{{packageName}}/{{{relativeLocatorFilePath}}}';
import 'package:stacked_services/stacked_services.dart';
// @stacked-import

import 'test_helpers.mocks.dart';

@GenerateMocks([], customMocks: [
  MockSpec<RouterService>(onMissingStub: OnMissingStub.returnDefault),
  MockSpec<BottomSheetService>(onMissingStub: OnMissingStub.returnDefault),
  MockSpec<DialogService>(onMissingStub: OnMissingStub.returnDefault),
  // @stacked-mock-spec
])
void registerServices() {
  getAndRegisterRouterService();
  getAndRegisterBottomSheetService();
  getAndRegisterDialogService();
  // @stacked-mock-register
}

MockRouterService getAndRegisterRouterService() {
  _removeRegistrationIfExists<RouterService>();
  final service = MockRouterService();
  locator.registerSingleton<RouterService>(service);
  return service;
}

MockBottomSheetService getAndRegisterBottomSheetService<T>({
  SheetResponse<T>? showCustomSheetResponse,
}) {
  _removeRegistrationIfExists<BottomSheetService>();
  final service = MockBottomSheetService();

  when(service.showCustomSheet<T, T>(
    enableDrag: anyNamed('enableDrag'),
    enterBottomSheetDuration: anyNamed('enterBottomSheetDuration'),
    exitBottomSheetDuration: anyNamed('exitBottomSheetDuration'),
    ignoreSafeArea: anyNamed('ignoreSafeArea'),
    isScrollControlled: anyNamed('isScrollControlled'),
    barrierDismissible: anyNamed('barrierDismissible'),
    additionalButtonTitle: anyNamed('additionalButtonTitle'),
    variant: anyNamed('variant'),
    title: anyNamed('title'),
    hasImage: anyNamed('hasImage'),
    imageUrl: anyNamed('imageUrl'),
    showIconInMainButton: anyNamed('showIconInMainButton'),
    mainButtonTitle: anyNamed('mainButtonTitle'),
    showIconInSecondaryButton: anyNamed('showIconInSecondaryButton'),
    secondaryButtonTitle: anyNamed('secondaryButtonTitle'),
    showIconInAdditionalButton: anyNamed('showIconInAdditionalButton'),
    takesInput: anyNamed('takesInput'),
    barrierColor: anyNamed('barrierColor'),
    barrierLabel: anyNamed('barrierLabel'),
    customData: anyNamed('customData'),
    data: anyNamed('data'),
    description: anyNamed('description'),
  )).thenAnswer((realInvocation) =>
      Future.value(showCustomSheetResponse ?? SheetResponse<T>()));

  locator.registerSingleton<BottomSheetService>(service);
  return service;
}

MockDialogService getAndRegisterDialogService() {
  _removeRegistrationIfExists<DialogService>();
  final service = MockDialogService();
  locator.registerSingleton<DialogService>(service);
  return service;
}

// @stacked-mock-create

void _removeRegistrationIfExists<T extends Object>() {
  if (locator.isRegistered<T>()) {
    locator.unregister<T>();
  }
}

''';

// --------------------------------------------------

// -------- BuildYamlStk Template Data ----------

const String kAppWebTemplateBuildYamlStkPath = 'build.yaml.stk';

const String kAppWebTemplateBuildYamlStkContent = '''
targets:
  \$default:
    builders:
      stacked_generator|stackedRouterGenerator:
        options:
          navigator2: true
''';

// --------------------------------------------------

// -------- MainIconPngStk Template Data ----------

const String kAppWebTemplateMainIconPngStkPath = 'web/main-icon.png.stk';

const String kAppWebTemplateMainIconPngStkContent = '''
iVBORw0KGgoAAAANSUhEUgAAALMAAACzCAYAAADCFC3zAAAACXBIWXMAAAsTAAALEwEAmpwYAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAN5SURBVHgB7daLjVNBDEDRF0QjVEIrdMLSAS3RyZZAByGWdqUQ5Z/5eGbOkSw3cC152wAAAAAAAAAAAAAAAACAjHZbYfuDDW77tdvt3raCvmzQXvGQg5hprUrIQcy0VC3kIGZaqRpyEDMtVA85iJnamoQcxExNzUIOYqaWpiEHMVND85CDmCmtS8hBzJTULeQgZkrpGnIQMyV0DzmImVelCDmImVekCTmImWelCjmImWekCzmImUelDDmImUekDTmImXulDjmImXukDzmImVuGCDmImWuGCTmImUuGCjmImXOGCzmImVNDhhzEzLFhQw5i5tPQIQcxE4YPOYiZKUIOYl7bNCEHMa9rqpCDmNc0XchBzOuZMuQg5rVMG3IQ8zqmDjmIeQ3ThxzEPL8lQg5intsyIQcxz2upkIOY57RcyEHM81ky5CDmuSwbchDzPJYOOYh5DsuHHMQ8PiF/EPPYhHxEzOMS8gkxj0nIZ4h5PEK+QMxjEfIVYh6HkG8Q8xiEfAcx5yfkO4k5NyE/QMx5CflBYs5JyE8Qcz5CfpKYcxHyC8Sch5BfJOYchFyAmPsTciFi7kvIBYm5HyEXJuY+hFyBmNsTciVibkvIFYm5HSFXttsK2+/3bxunvh/mz8axv4fj/r0VVDxm/nc47p+H9bZx6v0Q87etIG9GRUJuS8yVCLk9MVcg5D7EXJiQ+xFzQULuS8yFCLk/MRcg5BzE/CIh5yHmFwg5FzE/Scj5iPkJQs5JzA8Scl5ifoCQcxPznYScn5jvIOQxiPkGIY9DzFcIeSxivkDI4xHzGUIek5hPCHlcYj4i5LGJ+YOQxyfmTcizWD5mIc9j6ZiFPJdlYxbyfJaMWchzWi5mIc9rqZiFPLdlYhby/JaIWchrmD5mIa9j6piFvJZpYxbyeqaMWchrmi5mIa9rqpiFvLZpYhYyU8QsZMLwMQuZT0PHLGSODRuzkDk1ZMxC5pzhYhYylwwVs5C5ZpiYhcwtQ8QsZO6RPmYhc6/UMQuZR6SNWcg8KmXMQuYZ6WIWMs9KFbOQeUWamIXMq1LELGRK6B6zkCmla8xCpqRuMQuZ0rrELGRqaB6zkKmlacxCpqZmMQuZ2prELGRaqB6zkGmlasxCpqVqMQuZ1qrELGR6+LoVdgj5x2HFvG9w2fsGAAAAAAAAAAAAAAAAACzhH8sFZqawpyetAAAAAElFTkSuQmCC
''';

// --------------------------------------------------

// -------- IndexHtmlStk Template Data ----------

const String kAppWebTemplateIndexHtmlStkPath = 'web/index.html.stk';

const String kAppWebTemplateIndexHtmlStkContent = '''
<!DOCTYPE html>
<html>

<head>
  <!--
    If you are serving your web app in a path other than the root, change the
    href value below to reflect the base path you are serving from.

    The path provided below has to start and end with a slash "/" in order for
    it to work correctly.

    For more details:
    * https://developer.mozilla.org/en-US/docs/Web/HTML/Element/base

    This is a placeholder for base href that will be replaced by the value of
    the `--base-href` argument provided to `flutter build`.
  -->
  <base href="\$FLUTTER_BASE_HREF">

  <meta charset="UTF-8">
  <meta content="IE=Edge" http-equiv="X-UA-Compatible">
  <meta name="description" content="{{packageDescription}}">

  <!-- iOS meta tags & icons -->
  <meta name="apple-mobile-web-app-capable" content="yes">
  <meta name="apple-mobile-web-app-status-bar-style" content="black">
  <meta name="apple-mobile-web-app-title" content="FilledStacks Academy">
  <link rel="apple-touch-icon" href="icons/Icon-192.png">

  <!-- Favicon -->
  <link rel="icon" type="image/png" href="favicon.png" />

  <!-- Fonts -->
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  

  <title>My Stacked Application</title>
  <link rel="manifest" href="manifest.json">

  <script>
    // The value below is injected by flutter build, do not touch.
    var serviceWorkerVersion = null;
  </script>
  <!-- This script adds the flutter initialization JS code -->
  <script src="flutter.js" defer></script>
</head>

<body>
  <style>
    
    body {
      background-color: #0A0A0A;
      height: 100vh;
      width: 100vw;
      position: fixed;
      inset: 0px;
      overflow: hidden;
      padding: 0px;
      margin: 0px;
      user-select: none;
      touch-action: none;
    }

    .main-content {
      height: 100%;
      width: 100%;
      display: flex;
      align-items: center;
      justify-content: center;
      transition: opacity .4s ease-out;
    }

    img {
      width: 100px;
      height: 100px;
      position: absolute;
    }

    p {
      color: #fff;
    }


    .loader {
      position: relative;
      width: 250px;
      height: 250px;
      border-radius: 50%;
      background: linear-gradient(#f07e6e, #84cdfa, #5ad1cd);
      animation: animate 1.2s linear infinite;
    }

    @keyframes animate {
      0% {
        transform: rotate(0deg);
      }

      100% {
        transform: rotate(360deg);
      }
    }

    .loader span {
      position: absolute;
      width: 100%;
      height: 100%;
      border-radius: 60%;
      background: linear-gradient(#f07e6e, #84cdfa, #5ad1cd);
    }

    .loader span:nth-child(1) {
      filter: blur(5px);
    }

    .loader span:nth-child(2) {
      filter: blur(10px);
    }

    .loader span:nth-child(3) {
      filter: blur(25px);
    }

    .loader span:nth-child(4) {
      filter: blur(50px);
    }

    .loader:after {
      content: '';
      position: absolute;
      top: 10px;
      left: 10px;
      right: 10px;
      bottom: 10px;
      background: #191919;
      border-radius: 50%;
    }
  </style>
  <script>
    function delay(time) {
      return new Promise(resolve => setTimeout(resolve, time));
    }

    window.addEventListener('load', function (ev) {
      var loaderContent = document.querySelector('#loader-content');
      // Download main.dart.js
      _flutter.loader.loadEntrypoint({
        serviceWorker: {
          serviceWorkerVersion: serviceWorkerVersion,
        }
      }).then(function (engineInitializer) {
        return engineInitializer.initializeEngine();
      }).then(async function (appRunner) {
        loaderContent.style.opacity = "0";
        await delay(400);
        await appRunner.runApp();
      });
    });
  </script>
  <div class="main-content" id="loader-content">
    <div class="loader">
      <span></span>
      <span></span>
      <span></span>
      <span></span>
    </div>
    <img src="main-icon.png" />
  </div>
</body>

</html>
''';

// --------------------------------------------------

// -------- FaviconPngStk Template Data ----------

const String kAppWebTemplateFaviconPngStkPath = 'web/favicon.png.stk';

const String kAppWebTemplateFaviconPngStkContent = '''
iVBORw0KGgoAAAANSUhEUgAAABQAAAAUCAYAAACNiR0NAAAACXBIWXMAAAsTAAALEwEAmpwYAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAHaSURBVHgBpVTNasJAEN7dxLQl+FNEFBRR8VCQgo+gryCkh9499CnUg/gMvo3eFWw9eBLS4sWT2oOHRLOdWWLYxkRT+8GS3cnkm28mM0tIMOhpwzmn7plKdurawz9EdLtdNhqNWKvVekyn0ynLsghjTPg4jsNt26a6rnO09/v9r2Qy6UwmkwOlwoX7yZVqtWqA07v78uqKx+NmsVhsw179Jc4wDKVcLrejEvkXCHlBDlmdlkgkPm8lhKw+arWahipRKikUCspqtSqe2FOpFKnX6+QSZrMZ2W63Yr/b7Z6htshl45kOh8MnOWKj0eCXAD8vSKmOf54ho6qqnEREr9fDbjizZzIZikBCut/v6X/IENBeQikSck3TrnFdJJMghJ3V0L86nc5ZHbHOsk82m9WFUCTEzg8DkEVRhpOE6jhD57CUo5IR4tVQpMyCUg5KM0LKorH5crn8lqNhY4/HY9JsNkMVYWPLWK/XXutRmJQHGPQ5uXH0cGxLpdK9SNeVe8jlcgNyI2CWB6ZpHjwDjgxGyOfzb3+5JIBoXqlUXuG2uSOnHpQCUSi0slgs7qCNVAwCEHXZbDZYV+8sZpYxJxaLHaFc1nQ6PYLZCcsAy6BIT0U6eza83X2CBH4AHNJFlWlQookAAAAASUVORK5CYII=
''';

// --------------------------------------------------

// -------- SKILLMdStk Template Data ----------

const String kAppWebTemplateSKILLMdStkPath =
    '.claude/skills/stacked/SKILL.md.stk';

const String kAppWebTemplateSKILLMdStkContent = '''
---
name: stacked
description: Build and verify this Flutter app with the Stacked framework. Use for any change to screens, ViewModels, services, dialogs, bottom sheets, forms or navigation; to check behavior without a device using `stacked explore` and `stacked test` journeys; and to add agent testing to an existing Stacked app.
---

# Building and testing with Stacked

This app uses Stacked: Views render, ViewModels hold state and logic, and services do I/O. You can drive the app by ViewModel action names and verify it with journeys that run under `flutter test` on this machine. You don't need a simulator, a device or a person to check your work.

**Existing apps:** if the app has no `test/harness.dart` or no `lib/stacked.introspection.dart` yet, follow `existing-app.md` in this folder first. Also read it when journeys or explore can't boot the app.

## How the app is put together

- **View:** `class LoginView extends StackedView<LoginViewModel>`. It builds widgets from the ViewModel and calls its methods. No logic.
- **ViewModel:** `class LoginViewModel extends BaseViewModel`. It holds screen state in fields and getters, does work in public methods, and calls `rebuildUi()` after changing state. `runBusyFuture(...)` sets `isBusy` while a future runs. Errors land in `modelError`.
- **Service:** a plain class that talks to the network, storage or platform. ViewModels get services with `locator<AuthService>()`. Inject clients through the constructor (`AuthService({http.Client? client})`) so services are easy to unit test.
- **`lib/app/app.dart`:** the `@StackedApp(...)` annotation lists routes, dependencies (services), dialogs and bottom sheets.
- **Generated files:** `*.locator.dart`, `*.router.dart`, `*.dialogs.dart`, `*.bottomsheets.dart`, `*.form.dart` and `lib/stacked.introspection.dart`. Never edit them by hand. Regenerate with `stacked generate`.

## Create things with the CLI

The CLI writes files and wiring: the route or registration in `app.dart` and the test helpers. **What it writes are stubs.** You fill them in.

| Task | Command | What you get |
|---|---|---|
| New screen | `stacked create view checkout` | View, ViewModel and route; an empty unit test; a journey stub with `skip: true` |
| New service | `stacked create service payments` | An empty service class and registration; an empty unit test; a mockito mock; `test/fixtures/payments_service_fixture.dart` with a `FakePaymentsService` stub that throws on every call |
| New dialog / bottom sheet | `stacked create dialog confirm` / `stacked create bottom_sheet picker` | Widget, model and registration |
| Widget with its own ViewModel | `stacked create widget cart_badge` | Widget and model |
| Regenerate after editing `app.dart` or ViewModels | `stacked generate` | |
| Remove something | `stacked delete view checkout` | |

After scaffolding:
- Implement the fake's members that your journeys use, and add it to a set in `test/fixtures/fixtures.dart`.
- Remove `skip: true` from the journey stub once it does something.
- Delete or fill in empty unit-test groups. An empty group passes while testing nothing.

**Navigating:**
- Most apps navigate from ViewModels with the generated extension methods on `NavigationService`, such as `_navigationService.replaceWithHomeView()`.
- Apps on router v2 use `MaterialApp.router` and call the same methods on `RouterService`.

**Dialogs and sheets:** show them with `DialogService.showCustomDialog(variant: DialogType.confirm, ...)` and `BottomSheetService.showCustomSheet(...)`.

## Rules that keep the app drivable

- **Show only ViewModel state.** Everything a screen shows comes from a public ViewModel getter or field, including validation and error messages. Keep business data out of widget state.
- **Make every user action a ViewModel method.** Views only call ViewModel methods: typing (`setEmail(String value)`), tapping (`submit()`), selecting. Anything a widget does must be a public method.
- **Return void or a Future from actions.** Methods that return other values (like `Widget getViewForIndex(int)`) aren't actions.
- **Use JSON-friendly parameters:** String, int, double, num, bool, DateTime, enums, lists of those, `Map<String, dynamic>`, or classes with a `fromJson` constructor.
- **Keep public getters cheap and free of side effects.** Explore and journeys read every public getter after every step. Don't start requests, log analytics or use `!` on values that may be null in a getter.
- **Keep services and other plumbing private** (`final _api = locator<ApiService>()`). A public field that isn't data shows up in state as `{"\$unsupported": "ApiService", ...}`. Loggers are left out automatically.
- **Put network and platform access in services**, never in ViewModels or views, so fixtures can replace it.
- **Hide members agents shouldn't see** with `@Hidden()`.

### What agents see

`stacked generate` writes `lib/stacked.introspection.dart`, which describes each ViewModel.

**State** is made of:
- public fields and getters declared in your ViewModel classes
- `isBusy`, `hasError` and `modelError`
- `currentIndex` on `IndexTrackingViewModel`s
- `data` and `dataReady` on future and stream ViewModels
- `formValueMap` and `fieldsValidationMessages` on form ViewModels

**Actions** are public methods declared in your ViewModel classes (not Stacked's base classes) that return void or a Future. Two kinds are added for you:
- `setIndex(value)` on `IndexTrackingViewModel`s. It only changes `currentIndex`. If the app switches tabs in its own method, such as a `handleNavigation(int)` that also drives a nested navigator, call that method instead.
- one `setX(value)` per field of a `@FormView`, such as `setEmail` for an `email` field:
  - a text field takes a string or null
  - a dropdown field takes the item's value
  - a date field takes an ISO date such as `"1990-05-01"`

  The generator finds the form's ViewModel through `StackedView<XViewModel>`, or, for older views, by the name `<View>Model`.

These are left out:
- methods with type parameters
- members marked `@protected`, `@visibleForTesting`, `@Deprecated` or `@Hidden()`
- lifecycle methods like `initialise` and `dispose`

Private, generic and abstract ViewModels can't be driven. The private and generic ones are listed as `// Skipped` at the bottom of the generated file.

**The focused screen** is the ViewModel of the page on top. That's a `StackedView` page, a dialog or a sheet. A page that builds its own `ViewModelBuilder` works too, because the outermost ViewModel on the top route counts as the page's ViewModel.

## How journeys and explore boot the app

Both use `test/harness.dart`. They:
1. call the app's `setupLocator`
2. replace services with the fixtures
3. call `setupUi`: dialogs, bottom sheets and introspection
4. build the root widget

**`main()` never runs.** Anything set up only in `main()`, such as `Firebase.initializeApp()`, doesn't happen. Services that depend on it need fakes.

**Fixtures apply after `setupLocator`.** Two kinds of service get the real thing instead of the fake:
- a service that calls a plugin while it's being registered
- an eager `Singleton` that grabs other services in its constructor

`existing-app.md` explains how to fix both.

## The verify loop

1. Make the change. If you added or changed a ViewModel or `app.dart`, run `stacked generate`.
2. Look at the app: `stacked explore --compact -- @HomeViewModel` boots the app and prints the screen.
3. Drive it: `stacked explore --compact -- @HomeViewModel incrementCounter showDialog` prints the screen after every step.
4. Write or update journeys in `test/behavior/`.
5. Run `stacked test` until it passes.
6. Run `flutter test`, the whole suite with unit tests and goldens, then `flutter analyze`. `stacked test` only runs journeys.

### Reading a node

Each explore line and each failure shows the focused screen's node:
- `name`, `kind` (`route`, `dialog`, `sheet`, `widget`) and `route`
- `state`: see "What agents see". A getter that threw shows as `{"\$threw": "..."}`, and a value that can't be turned into JSON as `{"\$unsupported": "Type", "text": "..."}`.
- `actions`: public methods with their parameters
- `children`: ViewModels of widgets inside the screen. Call their actions as `ChildViewModel.action`.
- `lent`: actions provided by the context. `goBack` appears when the navigator can pop. `respond` and `dismiss` appear when a dialog or sheet is open, and `closeSnackbar` when a snackbar is showing.
- `overlay`: the open dialog, sheet or snackbar (its `type`, `variant`, `title`, `description`, `data`)

## stacked explore

```
stacked explore --compact -- @HomeViewModel incrementCounter
stacked explore --compact --fixtures Fixtures.signedOut -- @LoginViewModel setEmail '"a@b.com"' setPassword '"pw"' submit
stacked explore --compact -- @HomeViewModel showDialog respond '{"confirmed":true}'
```

- `@Name` waits until that ViewModel is in focus.
- `action` invokes an action. A JSON value right after it is the input: a bare value for one-parameter actions, an object for several.
- `--compact` prints actions as one-line signatures, such as `setEmail(value: string)`. Leave it out to get full JSON parameter objects.
- Every call replays from launch, so there's no session to manage. Each run takes a few seconds.
- A line with `"ok":false` says what went wrong (`unknown_action`, `invalid_input`, `action_threw`, `timeout`) and lists the available actions.
- The final line is `{"done":true,...}`. A non-empty `networkBlocked` there means a service hit the network: add a fixture.

## Journeys

```dart
import '../fixtures/fixtures.dart';
import '../harness.dart';

void main() {
  journey('signed-out user signs in and lands on home', () async {
    await precondition('LoginViewModel');
    await act('setEmail', input: 'test@example.com');
    await act('setPassword', input: 'hunter2');
    await act('submit', until: (n) => n.name == 'HomeViewModel');
    expectState({'greeting': 'Welcome, Ada'});
  }, fixtures: Fixtures.signedOut);
}
```

- `test/harness.dart` re-exports `stacked_test` and `flutter_test`, so a journey file only imports `../harness.dart`, plus fixtures and steps. `expect`, `isEmpty` and the other matchers come with it.
- `precondition('XViewModel')` waits until that screen is in focus.
- `act(name, input: ..., until: ...)` invokes an action, then advances fake time. It stops when `until` holds, or when the screen settles if you leave `until` out. Pass `until` whenever an action starts slow work that doesn't set `isBusy`, including work in a child ViewModel.
- `expectState({...})` checks the listed top-level keys of the focused node's state, after JSON encoding.
  - Enums are compared by name and DateTimes as ISO strings.
  - `null` expects the value to be null.
  - A key that isn't in state fails.
  - A nested map or list must match in full. To check part of one, read it from `currentNode()`.

  `expectOverlay({...})` does the same for the open overlay.
- `currentNode()` returns the focused `StackedNode`. Its fields are:
  - `name`, `kind` and `route`
  - `state`, a `Map<String, Object?>` of JSON values
  - `actions`
  - `children`, a `List<StackedNode>`
  - `lent` and `overlay`

```dart
// Part of a nested value
final form = currentNode().state['formValueMap'] as Map;
expect(form['email'], 'ada@example.com');

// Wait for a child ViewModel
bool historyLoaded(StackedNode n) => n.children
    .any((c) => c.name == 'HistoryViewModel' && c.state['dataReady'] == true);
await act('handleNavigation', input: 1, until: historyLoaded);

// Call a child's action
await act('FavoritesViewModel.incrementCounter');
```

- Time is fake. Delays, debounces and animations cost nothing, so never add real waits or `sleep`.
- **Naming:** name a journey after what the user does and sees: `'<who> <does what> and <sees what>'`. Fold the steps of one path into one journey. Write separate journeys when the fixtures or the outcome differ.
- **Every new screen needs a journey** that reaches it and exercises its main actions.

### Shared steps

When several journeys start the same way (signing in, reaching a deep screen), put the steps in `test/behavior/steps.dart` and call them:

```dart
// test/behavior/steps.dart
import '../harness.dart';

Future<void> signIn({String email = 'test@example.com', String password = 'hunter2'}) async {
  await precondition('LoginViewModel');
  await act('setEmail', input: email);
  await act('setPassword', input: password);
  await act('submit', until: (n) => n.name == 'HomeViewModel');
}
```

### Dialogs, sheets and navigation in journeys

- Navigate by calling the ViewModel method that navigates. Assert the new screen with `until: (n) => n.name == 'NextViewModel'`.
- When a dialog or sheet opens, the focused node becomes the dialog's ViewModel, and `overlay` describes it. Answer it with `act('respond', input: {'confirmed': true})` or `act('dismiss')`.
- `act('goBack')` pops the current route.
- **Tabs:**
  - Switch `IndexTrackingViewModel` tabs with the app's own tab method if it has one, such as `act('handleNavigation', input: 1)`. Otherwise use `act('setIndex', input: 1)`.
  - Tabs inside a router v2 `TabsRouter` can't be switched by name yet, so add a ViewModel method that switches them.

## Fixtures

Any real network call fails the journey, even if the app catches the error. Every service that touches the network or the platform needs a fake in `test/fixtures/`, registered in a named set in `test/fixtures/fixtures.dart`:

```dart
class Fixtures {
  Fixtures._();

  static const defaults = FixtureSet([], name: 'defaults');

  // A getter gives every journey a fresh fake, so recorded calls don't leak between journeys.
  static FixtureSet get signedOut => FixtureSet([
        fixture<AuthService>(FakeAuthService(name: 'Ada')),
      ], name: 'signedOut');
}
```

- **Pass the set to every journey that needs it.** A journey without `fixtures:` gets no fakes at all. Naming a set `defaults` doesn't apply it automatically. When most journeys need the same fakes, build the other sets from them: `Fixtures.defaults.merge(...)`.
- **Always pass the type argument** to `fixture<T>()`. It decides which locator registration is replaced. Use the registered type: with `asType: AuthService`, that's `AuthService`.
- **Fixtures replace the unnamed registration of a type.** Services registered with `instanceName:` can't be replaced yet.
- **Combine sets** with `Fixtures.signedIn.merge(Fixtures.emptyCart)`. The second set wins for types in both.
- **Fakes are plain classes that implement the service.** Don't use mocking frameworks in journeys.
- **Fixtures model edge cases:** an empty list, a failing call (`FakeAuthService(failWith: InvalidCredentialsException())`), a slow call (`await Future.delayed(...)` costs nothing in fake time).
- **Fake endless timers too.** Some services keep a timer running forever, such as a ticking clock, polling, or a stream built on a repeating `Future.delayed`. They fail the journey with `A Timer is still pending even after the widget tree was disposed`, even with no network call. Explore doesn't report this, only journeys do.
- **To prove a call did or didn't happen,** give the fake a recording list (`final signInCalls = <String>[];`). Keep a reference to the fake in the journey and assert on it:

  ```dart
  final auth = FakeAuthService(name: 'Ada');
  journey("empty fields show validation and don't call sign-in", () async {
    await precondition('LoginViewModel');
    await act('submit');
    expectState({'emailError': 'Enter your email.'});
    expect(auth.signInCalls, isEmpty);
  }, fixtures: FixtureSet([fixture<AuthService>(auth)], name: 'recording'));
  ```

## Other tests

- **Unit tests** (`test/viewmodels`, `test/services`) test one class. They can use the generated mockito mocks in `test/helpers/test_helpers.dart`. Journeys are the main verification; unit tests suit isolated logic such as parsing and HTTP status mapping. Test services with an injected fake client (`package:http/testing.dart` `MockClient`), never the real network.
- **Golden tests** (`test/goldens`) render a screen to an image. If one calls `setupLocator()`, it gets the real services, so register fakes for network services in its setup. When you change a screen's look on purpose, regenerate its golden with `flutter test --update-goldens test/goldens/<file>`, then delete any `test/goldens/failures/` folder.

## When something fails

| Message | Fix |
|---|---|
| `No introspection generated for X` | Run `stacked generate`. If X is still missing, look for it in the `// Skipped` lines at the bottom of `lib/stacked.introspection.dart`. |
| `No action "x" on Y. Available: …` | The method is private, returns a value, has type parameters, is marked `@Hidden()` or `@protected`, or the generated code is stale. |
| `Network request blocked … Add a fixture` / `networkBlocked` | Fake the service that made the call and add it to the fixture set. |
| `MissingPluginException` | A plugin was called outside a service, by a service with no fixture, or while `setupLocator` ran. For the last case, see `existing-app.md`. |
| `... is not registered inside GetIt` | `test/harness.dart` doesn't set up the locator the way `main()` does. Check the setup function name and the environment. |
| `{"\$threw": "..."}` in state | That getter threw. It often depends on setup from `main()`, or uses `!` on a null value. |
| `A Timer is still pending even after the widget tree was disposed` | A service on that path runs an endless timer or delayed loop. Fake it, and pass the fixture set to the journey with `fixtures:`. |
| `Method not found: 'expect'` | The harness was written before it re-exported `flutter_test`. Add `export 'package:flutter_test/flutter_test.dart';` to `test/harness.dart`. |
| `This requires the 'class-modifiers' language feature` (or `records`, `patterns`) | The app's SDK constraint is below 3.0, so its code and tests can't use Dart 3 syntax. Raise the constraint's lower bound to `3.0.0`, or avoid that syntax. |
| `did not reach its until condition` / `did not settle` | Read the printed state. The action probably failed (`hasError`, `modelError`) or navigated somewhere else. |
| A layout overflow fails the journey | It's real. Journeys use real fonts at the surface size set in `test/harness.dart`. Fix the layout. |

`stacked test --verbose` adds stack traces. Use `stacked test test/behavior/login_journey_test.dart` to run one file.

''';

// --------------------------------------------------

// -------- ExistingAppMdStk Template Data ----------

const String kAppWebTemplateExistingAppMdStkPath =
    '.claude/skills/stacked/existing-app.md.stk';

const String kAppWebTemplateExistingAppMdStkContent = '''
# Adding agent testing to an existing Stacked app

Read this when the app was built before Stacked had agent testing, which means it has no `test/harness.dart` or no `lib/stacked.introspection.dart`. Also read it when journeys can't boot the app. Once the steps are done, `SKILL.md` covers day-to-day building and testing.

Work through the steps in order. Each ends with a check. You can adopt one screen at a time: one passing journey on the most important path is useful by itself, and screens without journeys keep working as before.

You've probably already run `stacked skills --harness`, since that's what wrote this file. That's fine. The order only matters for `stacked generate` in step 3, which needs steps 1 and 2 done first.

You don't need to convert views to `StackedView` to drive them. Pages that build their own `ViewModelBuilder` can be focused and driven as they are.

Upgrading changes nothing the app relies on:
- Release builds are unchanged.
- No public API was removed.
- Existing unit tests, widget tests and mockito mocks keep working.

## 1. Use Stacked versions that support agent testing

`stacked`, `stacked_services` and `stacked_generator` must be versions that include introspection. `stacked_shared` comes in through them. These are beta releases for now:

```yaml
dependencies:
  stacked: ^3.6.0-beta.1
  stacked_services: ^1.7.0-beta.1

dev_dependencies:
  stacked_generator: ^2.1.0-beta.1
```

Then run `flutter pub get`. Pub prefers stable versions, so it only picks these betas when the constraints name them. Write them exactly as above. `flutter pub upgrade` moves them to the stable releases once those are out.

`stacked_generator` 2.x needs Dart 3.9 or newer (Flutter 3.35 or newer). An app still on `stacked_generator` 1.x may also need newer versions of its other code generators, such as `build_runner`, `mockito`, `freezed` or `json_serializable`. If `flutter pub get` fails on one of them, raise its constraint to the latest version and run it again.

To use local checkouts of the Stacked repos instead of published versions, add `dependency_overrides`. The repo folders don't all match the package names. If you don't know where the checkouts are, ask the user.

```yaml
dependency_overrides:
  stacked:
    path: <checkouts>/stacked
  stacked_shared:
    path: <checkouts>/core
  stacked_services:
    path: <checkouts>/services
  stacked_generator:
    path: <checkouts>/generator
  stacked_test:
    path: <checkouts>/core/packages/stacked_test
```

**Check the Dart SDK constraint too.** The lower bound of `environment: sdk:` in `pubspec.yaml` sets the Dart language version for the app's own code, tests included. With a lower bound below 3.0 (`'>=2.17.0 <3.0.0'`), tests can't use Dart 3 syntax such as class modifiers, records or patterns. `stacked generate` then fails with errors like `This requires the 'class-modifiers' language feature`. The files Stacked generates avoid Dart 3 syntax. If you want it in your tests, raise the lower bound to `3.0.0` (`'>=3.0.0 <4.0.0'`) and run `flutter pub get`. That usually needs no other changes in an app that already builds with a current Flutter. Run `flutter analyze` afterwards to confirm.

**Check:** after step 3, `lib/stacked.introspection.dart` exists. If it doesn't, the generator is too old.

## 2. Add stacked_test

```yaml
dev_dependencies:
  stacked_test: ^0.1.0-beta.1
```

Then run `flutter pub get`.

## 3. Regenerate

Run `stacked generate`. It writes `lib/stacked.introspection.dart` next to the other generated files. Commit that file like the others.

Read the bottom of the file. Each `// Skipped` line names a ViewModel that agents can't drive by name:

| Reason | Fix, if agents need that screen |
|---|---|
| private ViewModels are not supported | Make the class public. |
| generic ViewModels are not supported | Add a concrete subclass, or remove the type parameter. |
| its library is not importable | Move the class into a file under `lib/`. |

Abstract base classes are left out without a comment. Only fix the screens you're about to drive. Skipped ViewModels keep working in the app.

**Check:** the ViewModels of the screens you care about are in the file.

## 4. Add the agent docs and test scaffolding

Run `stacked skills --harness`. It writes:
- `AGENTS.md` and `CLAUDE.md`
- `.claude/skills/stacked/SKILL.md` and this file
- `test/harness.dart` and `test/fixtures/fixtures.dart`
- `test/behavior/`

Existing files are kept. `--force` overwrites the docs, but never the harness or fixtures.

From now on, `stacked create view` and `stacked create service` also write a journey stub and a fake, because the project has a harness.

## 5. Match `test/harness.dart` to the app

The harness is written for the current app template, with `const MainApp()` and `setupLocator()`. Expect to change both in an older app. Open `lib/main.dart` and the `@StackedApp` annotation in `lib/app/app.dart`, then fix each part of the harness to match:

| Harness part | What to look for in the app | Fix |
|---|---|---|
| `app: () => const MainApp()` | The widget `main()` passes to `runApp` | Use that class, such as `const MyApp()`. If `main()` builds it with arguments, build it the same way here. |
| `setupLocator: () => setupLocator()` | `locatorSetupName` in `@StackedApp`, and the arguments `main()` passes | Call the same function with the same arguments, such as `setupExampleLocator(environment: Environment.dev)`. Without the same environment, services registered only for it are missing. `Environment` needs `import 'package:stacked_shared/stacked_shared.dart';`. |
| Router v2 apps (`MaterialApp.router`, `RouterService`) | `main()` calls `setupLocator(stackedRouter: stackedRouter)` | Pass `stackedRouter` the same way, and import the generated router file. |
| `setupDialogUi()` and `setupBottomSheetUi()` | Whether `app.dialogs.dart` and `app.bottomsheets.dart` exist, and what `main()` calls | Call what `main()` calls. Remove the calls and imports for files the app doesn't have. |
| `setupIntrospection()` | | Always keep it. |
| Imports of generated files | Where the app keeps them (set in `stacked.json`) | Fix the paths. |

`main()` doesn't run in journeys. The harness only calls `setupLocator`, then `setupUi`, then builds `app`. So:
- **Setup the UI needs:** if `main()` does setup the widgets depend on, such as theme managers, localization or responsive config, do it in `setupUi`.
- **Setup before the locator:** do it inside the harness's `setupLocator` function, before calling the app's own. `SharedPreferences.setMockInitialValues({})` is one example.
- **Platform and network setup:** skip it. That covers `Firebase.initializeApp()`, crash reporting and analytics. Fake the services that need it instead (step 7).

**Check:** `flutter analyze test/harness.dart` reports no errors.

## 6. Boot the app

Find the initial route in `@StackedApp` (`initial: true`) and its ViewModel. Then run:

```
stacked explore --compact -- @StartupViewModel
```

Use your app's first ViewModel in place of `StartupViewModel`. Read what comes back:

| You see | Cause | Fix |
|---|---|---|
| An `"ok":true` line showing the first screen, then `{"done":true,"ok":true,...}` | It boots | Go to step 7 for the services the next screens use. |
| `MissingPluginException` | A plugin was called with no fake in place | Fake the service that calls it (step 7). If the call happens inside `setupLocator` itself, see "Plugins called inside setupLocator" below. |
| A non-empty `networkBlocked` | A service made a real request | Fake that service (step 7). |
| `... is not registered inside GetIt` | The harness passes a different environment or setup function than `main()` | Fix step 5. |
| A timeout before the first screen | The startup ViewModel waits for something `main()` set up, or a future that never completes | Fake the service it waits for. |
| A timeout waiting for `@X`, while the boot line shows a different ViewModel | X isn't on the first screen, or X was skipped | Start from the ViewModel the boot line shows and navigate to X with actions, one screen at a time: `@HomeViewModel openSettings @SettingsViewModel openProfile @ProfileViewModel`. Find the path by searching the app for the navigation calls that lead to X. Also check that X is in `lib/stacked.introspection.dart`. |
| `This requires the 'class-modifiers' language feature` during `stacked generate` | The SDK constraint is below 3.0 and a test uses Dart 3 syntax | See the SDK note in step 1. |
| `No introspection generated for X` | X is missing from `lib/stacked.introspection.dart` | Run `stacked generate`, then check the `// Skipped` lines (step 3). |
| `{"\$threw": "..."}` as a state value | A getter threw, often because it depends on setup from `main()` | See "Public getters are read after every step" below. |

### Plugins called inside setupLocator

Fixtures replace services *after* `setupLocator` runs. A service that calls a plugin while it's being registered fails before any fake can replace it. That happens with:
- an `InitializableSingleton` whose `init()` calls a plugin
- a `Presolve` or `resolveUsing:` that awaits something like `SharedPreferences.getInstance()`
- a `Singleton` (eager) whose constructor calls a plugin

Fixes, best first:
1. Make it a `LazySingleton`, and move the plugin call out of the constructor into a method that the startup ViewModel calls.
2. In the harness's `setupLocator` function, set up the plugin's test double before calling the app's setup. For example, `SharedPreferences.setMockInitialValues({})`.
3. Register the service only in the environments the app uses, such as `environments: {Environment.dev, Environment.prod}`. Pass a different environment from the harness, and supply the service through a fixture. A fixture registers its type even when the locator didn't.

### Eager singletons hold real services

A `Singleton(...)` registration is created inside `setupLocator`, before fixtures apply. If it reads other services in its fields or constructor (`final _api = locator<ApiService>();`), it keeps the real ones even after a fixture replaces them. Fix it in one of two ways:
- Fake the singleton itself.
- Make it a `LazySingleton`, so it's created after fixtures apply.

`LazySingleton` and `Factory` registrations, and ViewModels created by views, resolve services after fixtures apply. They get the fakes.

## 7. Fake the services that touch the network or the platform

Fake every service from step 6, plus every service the screens you'll drive use that does any of these:
- HTTP or GraphQL calls (http, dio)
- Firebase
- local storage (SharedPreferences, secure storage, databases)
- location, permissions or the camera
- analytics or crash reporting
- any other plugin

How to fake them:
- **A fake is a plain class** that implements the service, in `test/fixtures/<name>_service_fixture.dart`. Give it constructor options for the cases you need, such as the data to return or the error to throw. Give it a recording list when a journey must prove a call did or didn't happen.
- **Register it in a named set** in `test/fixtures/fixtures.dart`. Write sets as getters so each journey gets fresh fakes. Use `fixtures: Fixtures.x` in journeys and `--fixtures Fixtures.x` with explore. `Fixtures.a.merge(Fixtures.b)` combines two sets, and `b` wins for types in both.
- **Pass the set every time.** A journey or explore run without a set gets no fakes, even for a set named `defaults`. When every path needs a fake, such as a clock service, put it in `Fixtures.defaults`. Pass `fixtures: Fixtures.defaults` to each journey, and build the other sets from it with `merge`.
- **The type argument of `fixture<T>()` must be the registered type.** If the app registers `LazySingleton(classType: FirebaseAuthService, asType: AuthService)`, use `fixture<AuthService>(...)`.
- **Fixtures only replace the unnamed registration of a type.** A service registered with `instanceName:` can't be replaced yet. Leave it if it does no I/O. Otherwise, register the I/O part as its own unnamed service.
- **Mockito mocks are for unit tests only.** The mocks in `test/helpers/test_helpers.dart` stay there. Don't use them in journeys.

Also fake services that run an endless timer, such as a ticking clock, polling, or a stream built on a repeating `Future.delayed`. A journey fails with `A Timer is still pending even after the widget tree was disposed` when one is left running, even though it makes no network call. Explore doesn't report this, so you only see it when you run the journey.

**Check:** `stacked explore --compact --fixtures Fixtures.<set> -- @FirstViewModel <actions to reach the screen>` ends with `"ok":true` and an empty `networkBlocked`.

## 8. Write the first journey

1. Pick the path through the app that matters most.
2. Write it in `test/behavior/<feature>_journey_test.dart`, following the Journeys section of `SKILL.md`.
3. If several journeys start the same way, put those steps in `test/behavior/steps.dart`.
4. Run `stacked test` until it passes.
5. Run `flutter test` to check the existing suite still passes.

**Check:** `stacked test` and `flutter test` both pass, and `flutter analyze` reports no new issues.

## 9. Make screens drivable as you touch them

Agents can only read public ViewModel getters and fields, and call public ViewModel methods. Look for these patterns in a screen's view and move them into its ViewModel:

| In the view | Move to |
|---|---|
| Reading `controller.text` from a `TextEditingController` on submit | `onChanged: viewModel.setEmail` and a `void setEmail(String value)` method. With `@FormView`, each text, dropdown and date field already becomes a `setX(value)` action. |
| Validation in `onPressed` or in a `validator:` | A ViewModel method that sets error fields, which the view shows |
| A form view's button calling `validateFormFields(viewModel)` and then navigating | A ViewModel `submit()` that calls `validateForm()`, checks `isFormValid` and then navigates. The button calls `viewModel.submit`. Both members come from the form's generated `.form.dart`. The `setX` actions also update the text controllers, so validation sees what the journey typed. |
| A `@FormView` whose ViewModel isn't named `<View>Model`, on a view that doesn't extend `StackedView` | Rename the ViewModel, or make the view `StackedView<TheViewModel>`, so the generator can find it and add the `setX` actions |
| `setState` flags (loading, selected tab, expanded) | ViewModel fields and methods. Use `runBusyFuture` for loading. `IndexTrackingViewModel` already has the `setIndex` action and `currentIndex` state. |
| `Navigator.of(context).push(...)` or `showDialog(context: ...)` | `NavigationService` or `RouterService`, and `DialogService` or `BottomSheetService`, called from the ViewModel |
| Plugin or network calls in a view or ViewModel | A service with a fake |

Before:

```dart
TextField(controller: emailController),
ElevatedButton(
  onPressed: () {
    if (emailController.text.isEmpty) return;
    viewModel.signIn(emailController.text);
  },
  child: const Text('Sign in'),
),
```

After:

```dart
// View
TextField(onChanged: viewModel.setEmail),
if (viewModel.emailError != null) Text(viewModel.emailError!),
ElevatedButton(onPressed: viewModel.submit, child: const Text('Sign in')),

// ViewModel
String _email = '';
String? emailError;
void setEmail(String value) => _email = value;
Future<void> submit() async {
  emailError = _email.isEmpty ? 'Enter your email.' : null;
  rebuildUi();
  if (emailError != null) return;
  await runBusyFuture(_authService.signIn(_email));
}
```

## Things that behave differently in journeys

- **Public getters are read after every step.** Explore and journeys read every public getter to build the state. Keep getters cheap and free of side effects: no requests, analytics, logging, or `!` on values that may be null. A getter that throws shows as `{"\$threw": "..."}` and breaks nothing else. Mark getters agents shouldn't see with `@Hidden()`.
- **`main()` doesn't run.** See step 5.
- **Layout overflows fail journeys.** Journeys render with real fonts at the surface size in `test/harness.dart`. An overflow that only shows a yellow stripe in a debug run fails the journey. Fix the layout.
- **Time is fake.** Delays, timers and animations cost nothing. A journey that waits on a real stream or socket never sees it complete, so fake that service.
- **Network images** get a transparent placeholder.
- **Tabs:** `setIndex` on an `IndexTrackingViewModel` only changes `currentIndex`. Many older apps switch tabs in their own method, such as `handleNavigation(int)`, which also drives a nested navigator. Call that method in journeys. Tabs inside a router v2 `TabsRouter` can't be switched by name yet, so add a ViewModel method that switches them.
- **Nested screens:** a tab's or nested navigator's ViewModel usually shows up in `children` of the focused node, not as the focused node itself. Call its actions as `ChildViewModel.action`. Read its state from `currentNode().children`. `SKILL.md` has an example of an `until` that waits on a child.
- **Public non-data fields** show up in state as `{"\$unsupported": ...}`. Make services private (`_api`) or mark the field `@Hidden()`. Loggers are left out automatically.
- **Two new names** are exported from `package:stacked/stacked.dart`: `ViewModelRegistry` and `StackedFocus`. If the app declares classes with those names, add `hide ViewModelRegistry, StackedFocus` to its stacked imports.

## Done

- `lib/stacked.introspection.dart` is generated and committed.
- `test/harness.dart` boots the app: explore prints the first screen with `"ok":true`.
- Every service the driven screens use that touches the network or a plugin has a fake in a fixture set.
- At least one journey covers the most important path, and `stacked test` passes.
- `flutter test` passes for the whole project, and `flutter analyze` reports no new issues.

After this, follow "Done means" in `AGENTS.md` for every change.

''';

// --------------------------------------------------

// -------- AGENTSMdStk Template Data ----------

const String kAppWebTemplateAGENTSMdStkPath = 'AGENTS.md.stk';

const String kAppWebTemplateAGENTSMdStkContent = '''
# Agent guide

This is a Flutter app built with the Stacked framework. Before changing code, read `.claude/skills/stacked/SKILL.md`. It explains the architecture, the CLI and how to verify your work without a device.

If the app has no `test/harness.dart` or no `lib/stacked.introspection.dart` yet, or journeys can't boot it, follow `.claude/skills/stacked/existing-app.md` first.

## Commands

| What | Command |
|---|---|
| Scaffold a screen, service, dialog, sheet or widget (writes stubs to fill in) | `stacked create view <name>` (also `service`, `dialog`, `bottom_sheet`, `widget`) |
| Regenerate locator, router, forms and introspection | `stacked generate` |
| See the app's state, or drive it step by step | `stacked explore --compact -- @HomeViewModel <action> [json] ...` |
| Run journey tests (no device) | `stacked test` |
| Run every test: journeys, unit tests, goldens | `flutter test` |
| Static checks | `flutter analyze` |
| Add these docs and the test harness to an app that doesn't have them | `stacked skills --harness` |

## Where things live

- `lib/app/app.dart`: routes, services, dialogs and bottom sheets (`@StackedApp`)
- `lib/ui/views/<name>/`: a View and its ViewModel
- `lib/services/`: services, the only place for network, storage and platform calls
- `test/behavior/`: journeys, the main verification for every feature. Shared steps go in `test/behavior/steps.dart`.
- `test/fixtures/`: fake services and the named `Fixtures` sets
- `test/harness.dart`: how journeys boot the app. It must set up the locator the way `main()` does.
- `test/viewmodels/`, `test/services/`, `test/goldens/`: unit and golden tests
- `.claude/skills/stacked/`: `SKILL.md` for building and testing, and `existing-app.md` for adding agent testing to an older app
- Generated files (`*.locator.dart`, `*.router.dart`, `*.form.dart`, `lib/stacked.introspection.dart`): never edit them by hand

## Done means

1. `stacked test` passes, and every new or changed screen has a journey covering its main path.
2. Edge cases that matter (errors, empty data, validation) have fixtures and journeys.
3. `flutter test` passes for the whole project. Update goldens on purpose when a screen's look changed, and make sure no test uses a real network service.
4. `flutter analyze` reports no new issues.
5. No empty scaffolded test groups or `skip: true` journey stubs are left behind for the screens you built.

''';

// --------------------------------------------------

// -------- READMEMdStk Template Data ----------

const String kAppWebTemplateREADMEMdStkPath = 'README.md.stk';

const String kAppWebTemplateREADMEMdStkContent = '''
# {{packageName}}

{{packageDescription}}

## Golden Tests

Golden tests are already setup for this project. To run the tests and update the golden files, run:

```bash
flutter test --update-goldens
```

The golden test screenshots will be stored under `test/goldens/`.
''';

// --------------------------------------------------

// -------- Main Template Data ----------

const String kAppWebTemplateMainPath = 'lib/main.dart.stk';

const String kAppWebTemplateMainContent = '''
import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:{{packageName}}/{{{relativeBottomSheetFilePath}}}';
import 'package:{{packageName}}/{{{relativeDialogFilePath}}}';
import 'package:{{packageName}}/{{{relativeLocatorFilePath}}}';
import 'package:{{packageName}}/{{{relativeRouterFilePath}}}';
import 'package:url_strategy/url_strategy.dart';
import 'package:flutter_animate/flutter_animate.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  setPathUrlStrategy();
  await setupLocator(stackedRouter: stackedRouter);
  setupDialogUi();
  setupBottomSheetUi();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveApp(
      builder: (_) => MaterialApp.router(
        routerDelegate: stackedRouter.delegate(),
        routeInformationParser: stackedRouter.defaultRouteParser(),
      ),
    ).animate().fadeIn(
          delay: const Duration(milliseconds: 50),
          duration: const Duration(milliseconds: 400),
        );
  }
}

''';

// --------------------------------------------------

// -------- AppConstants Template Data ----------

const String kAppWebTemplateAppConstantsPath =
    'lib/ui/common/app_constants.dart.stk';

const String kAppWebTemplateAppConstantsContent = '''
/// The max width the content can ever take up on the screen
const double kdDesktopMaxContentWidth = 1150;

// The max height the homeview will take up
const double kdDesktopMaxContentHeight = 750;

''';

// --------------------------------------------------

// -------- UiHelpers Template Data ----------

const String kAppWebTemplateUiHelpersPath = 'lib/ui/common/ui_helpers.dart.stk';

const String kAppWebTemplateUiHelpersContent = '''
import 'dart:math';

import 'package:flutter/material.dart';

const double _tinySize = 5.0;
const double _smallSize = 10.0;
const double _mediumSize = 25.0;
const double _largeSize = 50.0;
const double _massiveSize = 120.0;

const Widget horizontalSpaceTiny = SizedBox(width: _tinySize);
const Widget horizontalSpaceSmall = SizedBox(width: _smallSize);
const Widget horizontalSpaceMedium = SizedBox(width: _mediumSize);
const Widget horizontalSpaceLarge = SizedBox(width: _largeSize);

const Widget verticalSpaceTiny = SizedBox(height: _tinySize);
const Widget verticalSpaceSmall = SizedBox(height: _smallSize);
const Widget verticalSpaceMedium = SizedBox(height: _mediumSize);
const Widget verticalSpaceLarge = SizedBox(height: _largeSize);
const Widget verticalSpaceMassive = SizedBox(height: _massiveSize);

Widget spacedDivider = const Column(
  children: <Widget>[
    verticalSpaceMedium,
    Divider(color: Colors.blueGrey, height: 5.0),
    verticalSpaceMedium,
  ],
);

Widget verticalSpace(double height) => SizedBox(height: height);

double screenWidth(BuildContext context) => MediaQuery.of(context).size.width;
double screenHeight(BuildContext context) => MediaQuery.of(context).size.height;

double screenHeightFraction(BuildContext context,
        {int dividedBy = 1, double offsetBy = 0, double max = 3000}) =>
    min((screenHeight(context) - offsetBy) / dividedBy, max);

double screenWidthFraction(BuildContext context,
        {int dividedBy = 1, double offsetBy = 0, double max = 3000}) =>
    min((screenWidth(context) - offsetBy) / dividedBy, max);

double halfScreenWidth(BuildContext context) =>
    screenWidthFraction(context, dividedBy: 2);

double thirdScreenWidth(BuildContext context) =>
    screenWidthFraction(context, dividedBy: 3);

double quarterScreenWidth(BuildContext context) =>
    screenWidthFraction(context, dividedBy: 4);

double getResponsiveHorizontalSpaceMedium(BuildContext context) =>
    screenWidthFraction(context, dividedBy: 10);
double getResponsiveSmallFontSize(BuildContext context) =>
    getResponsiveFontSize(context, fontSize: 14, max: 15);

double getResponsiveMediumFontSize(BuildContext context) =>
    getResponsiveFontSize(context, fontSize: 16, max: 17);

double getResponsiveLargeFontSize(BuildContext context) =>
    getResponsiveFontSize(context, fontSize: 21, max: 31);

double getResponsiveExtraLargeFontSize(BuildContext context) =>
    getResponsiveFontSize(context, fontSize: 25);

double getResponsiveMassiveFontSize(BuildContext context) =>
    getResponsiveFontSize(context, fontSize: 30);

double getResponsiveFontSize(BuildContext context,
    {double? fontSize, double? max}) {
  max ??= 100;

  var responsiveSize = min(
      screenWidthFraction(context, dividedBy: 10) * ((fontSize ?? 100) / 100),
      max);
  
  return responsiveSize;
}

''';

// --------------------------------------------------

// -------- AppStrings Template Data ----------

const String kAppWebTemplateAppStringsPath =
    'lib/ui/common/app_strings.dart.stk';

const String kAppWebTemplateAppStringsContent = '''
const String ksHomeBottomSheetTitle = 'Build Great Apps!';
const String ksHomeBottomSheetDescription =
    'Stacked is built to help you build better apps. Give us a chance and we\\'ll prove it to you. Check out stacked.filledstacks.com to learn more';

''';

// --------------------------------------------------

// -------- AppColors Template Data ----------

const String kAppWebTemplateAppColorsPath = 'lib/ui/common/app_colors.dart.stk';

const String kAppWebTemplateAppColorsContent = '''
import 'package:flutter/material.dart';

const Color kcPrimaryColor = Color(0xFF9600FF);
const Color kcPrimaryColorDark = Color(0xFF300151);
const Color kcBlack = Color(0xFF000000);
const Color kcDarkGreyColor = Color(0xFF1A1B1E);
const Color kcMediumGrey = Color(0xFF474A54);
const Color kcLightGrey = Color.fromARGB(255, 187, 187, 187);
const Color kcVeryLightGrey = Color(0xFFE3E3E3);
const Color kcWhite = Color(0xFFFFFFFF);
const Color kcBackgroundColor = kcDarkGreyColor;

''';

// --------------------------------------------------

// -------- NoticeSheetModel Template Data ----------

const String kAppWebTemplateNoticeSheetModelPath =
    'lib/ui/bottom_sheets/notice/notice_sheet_model.dart.stk';

const String kAppWebTemplateNoticeSheetModelContent = '''
import 'package:stacked/stacked.dart';

class NoticeSheetModel extends BaseViewModel {}

''';

// --------------------------------------------------

// -------- NoticeSheet Template Data ----------

const String kAppWebTemplateNoticeSheetPath =
    'lib/ui/bottom_sheets/notice/notice_sheet.dart.stk';

const String kAppWebTemplateNoticeSheetContent = '''
import 'package:flutter/material.dart';
import 'package:{{packageName}}/ui/common/app_colors.dart';
import 'package:{{packageName}}/ui/common/ui_helpers.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

import 'notice_sheet_model.dart';

class NoticeSheet extends StackedView<NoticeSheetModel> {
  final Function(SheetResponse)? completer;
  final SheetRequest request;
  const NoticeSheet({
    Key? key,
    required this.completer,
    required this.request,
  }) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    NoticeSheetModel viewModel,
    Widget? child,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10),
          topRight: Radius.circular(10),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            request.title!,
            style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w900),
          ),
          verticalSpaceTiny,
          Text(
            request.description!,
            style: const TextStyle(fontSize: 14, color: kcMediumGrey),
            maxLines: 3,
            softWrap: true,
          ),
          verticalSpaceLarge,
        ],
      ),
    );
  }

  @override
  NoticeSheetModel viewModelBuilder(BuildContext context) =>
      NoticeSheetModel();
}

''';

// --------------------------------------------------

// -------- InfoAlertDialogModel Template Data ----------

const String kAppWebTemplateInfoAlertDialogModelPath =
    'lib/ui/dialogs/info_alert/info_alert_dialog_model.dart.stk';

const String kAppWebTemplateInfoAlertDialogModelContent = '''
import 'package:stacked/stacked.dart';

class InfoAlertDialogModel extends BaseViewModel {}

''';

// --------------------------------------------------

// -------- InfoAlertDialog Template Data ----------

const String kAppWebTemplateInfoAlertDialogPath =
    'lib/ui/dialogs/info_alert/info_alert_dialog.dart.stk';

const String kAppWebTemplateInfoAlertDialogContent = '''
import 'package:flutter/material.dart';
import 'package:{{packageName}}/ui/common/app_colors.dart';
import 'package:{{packageName}}/ui/common/ui_helpers.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

import 'info_alert_dialog_model.dart';

const double _graphicSize = 60;

class InfoAlertDialog extends StackedView<InfoAlertDialogModel> {
  final DialogRequest request;
  final Function(DialogResponse) completer;

  const InfoAlertDialog({
    Key? key,
    required this.request,
    required this.completer,
  }) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    InfoAlertDialogModel viewModel,
    Widget? child,
  ) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      backgroundColor: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        request.title!,
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w900),
                      ),
                      verticalSpaceTiny,
                      Text(
                        request.description!,
                        style:
                            const TextStyle(fontSize: 14, color: kcMediumGrey),
                        maxLines: 3,
                        softWrap: true,
                      ),
                    ],
                  ),
                ),
                Container(
                  width: _graphicSize,
                  height: _graphicSize,
                  decoration: const BoxDecoration(
                    color: Color(0xffF6E7B0),
                    borderRadius: BorderRadius.all(
                      Radius.circular(_graphicSize / 2),
                    ),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    '⭐️',
                    style: TextStyle(fontSize: 30),
                  ),
                )
              ],
            ),
            verticalSpaceMedium,
            GestureDetector(
              onTap: () => completer(DialogResponse(
                confirmed: true,
              )),
              child: Container(
                height: 50,
                width: double.infinity,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  'Got it',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  @override
  InfoAlertDialogModel viewModelBuilder(BuildContext context) =>
      InfoAlertDialogModel();
}

''';

// --------------------------------------------------

// -------- HomeViewDesktop Template Data ----------

const String kAppWebTemplateHomeViewDesktopPath =
    'lib/ui/views/home/home_view.desktop.dart.stk';

const String kAppWebTemplateHomeViewDesktopContent = '''
import 'package:{{packageName}}/ui/common/app_colors.dart';
import 'package:{{packageName}}/ui/common/app_constants.dart';
import 'package:{{packageName}}/ui/common/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import 'home_viewmodel.dart';

class HomeViewDesktop extends ViewModelWidget<HomeViewModel> {
  const HomeViewDesktop({super.key});

  @override
  Widget build(BuildContext context, HomeViewModel viewModel) {
    return Scaffold(
      body: Center(
        child: SizedBox(
          width: kdDesktopMaxContentWidth,
          height: kdDesktopMaxContentHeight,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              verticalSpaceLarge,
              Column(
                children: [
                  const Text(
                    'Hello, DESKTOP UI!',
                    style: TextStyle(
                      fontSize: 35,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  verticalSpaceMedium,
                  MaterialButton(
                    color: Colors.black,
                    onPressed: viewModel.incrementCounter,
                    child: Text(
                      viewModel.counterLabel,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  MaterialButton(
                    color: kcDarkGreyColor,
                    onPressed: viewModel.showDialog,
                    child: const Text(
                      'Show Dialog',
                      style: TextStyle(
                        color: Colors.white,
                      ),
                    ),
                  ),
                  MaterialButton(
                    color: kcDarkGreyColor,
                    onPressed: viewModel.showBottomSheet,
                    child: const Text(
                      'Show Bottom Sheet',
                      style: TextStyle(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

''';

// --------------------------------------------------

// -------- HomeViewMobile Template Data ----------

const String kAppWebTemplateHomeViewMobilePath =
    'lib/ui/views/home/home_view.mobile.dart.stk';

const String kAppWebTemplateHomeViewMobileContent = '''
import 'package:{{packageName}}/ui/common/app_colors.dart';
import 'package:{{packageName}}/ui/common/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import 'home_viewmodel.dart';

class HomeViewMobile extends ViewModelWidget<HomeViewModel> {
  const HomeViewMobile({super.key});

  @override
  Widget build(BuildContext context, HomeViewModel viewModel) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                verticalSpaceLarge,
                Column(
                  children: [
                    const Text(
                      'Hello, MOBILE UI!',
                      style: TextStyle(
                        fontSize: 35,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    verticalSpaceMedium,
                    MaterialButton(
                      color: Colors.black,
                      onPressed: viewModel.incrementCounter,
                      child: Text(
                        viewModel.counterLabel,
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    MaterialButton(
                      color: kcDarkGreyColor,
                      onPressed: viewModel.showDialog,
                      child: const Text(
                        'Show Dialog',
                        style: TextStyle(
                          color: Colors.white,
                        ),
                      ),
                    ),
                    MaterialButton(
                      color: kcDarkGreyColor,
                      onPressed: viewModel.showBottomSheet,
                      child: const Text(
                        'Show Bottom Sheet',
                        style: TextStyle(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

''';

// --------------------------------------------------

// -------- HomeView Template Data ----------

const String kAppWebTemplateHomeViewPath =
    'lib/ui/views/home/home_view.dart.stk';

const String kAppWebTemplateHomeViewContent = '''
import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:stacked/stacked.dart';

import 'home_view.desktop.dart';
import 'home_view.tablet.dart';
import 'home_view.mobile.dart';
import 'home_viewmodel.dart';

class HomeView extends StackedView<HomeViewModel> {
  const HomeView({super.key});

  @override
  Widget builder(
    BuildContext context,
    HomeViewModel  viewModel,
    Widget? child,
  ) {
    return ScreenTypeLayout.builder(
      mobile: (_) => const HomeViewMobile(),
      tablet: (_) => const HomeViewTablet(),
      desktop: (_) => const HomeViewDesktop(),
    );
  }

  @override
  HomeViewModel viewModelBuilder(
    BuildContext context,
  ) =>
  HomeViewModel();
}

''';

// --------------------------------------------------

// -------- HomeViewmodel Template Data ----------

const String kAppWebTemplateHomeViewmodelPath =
    'lib/ui/views/home/home_viewmodel.dart.stk';

const String kAppWebTemplateHomeViewmodelContent = '''
import 'package:{{packageName}}/{{{relativeBottomSheetFilePath}}}';
import 'package:{{packageName}}/{{{relativeDialogFilePath}}}';
import 'package:{{packageName}}/{{{relativeLocatorFilePath}}}';
import 'package:{{packageName}}/ui/common/app_strings.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

class HomeViewModel extends BaseViewModel {
  final _dialogService = locator<DialogService>();
  final _bottomSheetService = locator<BottomSheetService>();

  String get counterLabel => 'Counter is: \$_counter';

  int _counter = 0;

  void incrementCounter() {
    _counter++;
    rebuildUi();
  }

  void showDialog() {
    _dialogService.showCustomDialog(
      variant: DialogType.infoAlert,
      title: 'Stacked Rocks!',
      description: 'Give stacked \$_counter stars on Github',
    );
  }

  void showBottomSheet() {
    _bottomSheetService.showCustomSheet(
      variant: BottomSheetType.notice,
      title: ksHomeBottomSheetTitle,
      description: ksHomeBottomSheetDescription,
    );
  }
}

''';

// --------------------------------------------------

// -------- HomeViewTablet Template Data ----------

const String kAppWebTemplateHomeViewTabletPath =
    'lib/ui/views/home/home_view.tablet.dart.stk';

const String kAppWebTemplateHomeViewTabletContent = '''
import 'package:{{packageName}}/ui/common/app_colors.dart';
import 'package:{{packageName}}/ui/common/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import 'home_viewmodel.dart';

class HomeViewTablet extends ViewModelWidget<HomeViewModel> {
  const HomeViewTablet({super.key});

  @override
  Widget build(BuildContext context, HomeViewModel viewModel) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                verticalSpaceLarge,
                Column(
                  children: [
                    const Text(
                      'Hello, TABLET UI!',
                      style: TextStyle(
                        fontSize: 35,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    verticalSpaceMedium,
                    MaterialButton(
                      color: Colors.black,
                      onPressed: viewModel.incrementCounter,
                      child: Text(
                        viewModel.counterLabel,
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    MaterialButton(
                      color: kcDarkGreyColor,
                      onPressed: viewModel.showDialog,
                      child: const Text(
                        'Show Dialog',
                        style: TextStyle(
                          color: Colors.white,
                        ),
                      ),
                    ),
                    MaterialButton(
                      color: kcDarkGreyColor,
                      onPressed: viewModel.showBottomSheet,
                      child: const Text(
                        'Show Bottom Sheet',
                        style: TextStyle(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

''';

// --------------------------------------------------

// -------- UnknownView Template Data ----------

const String kAppWebTemplateUnknownViewPath =
    'lib/ui/views/unknown/unknown_view.dart.stk';

const String kAppWebTemplateUnknownViewContent = '''
import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:stacked/stacked.dart';

import 'unknown_view.desktop.dart';
import 'unknown_view.tablet.dart';
import 'unknown_view.mobile.dart';
import 'unknown_viewmodel.dart';

class UnknownView extends StackedView<UnknownViewModel> {
  const UnknownView({super.key});

  @override
  Widget builder(
    BuildContext context,
    UnknownViewModel viewModel,
    Widget? child,
  ) {
    return ScreenTypeLayout.builder(
      mobile: (_) => const UnknownViewMobile(),
      tablet: (_) => const UnknownViewTablet(),
      desktop: (_) => const UnknownViewDesktop(),
    );
  }

  @override
  UnknownViewModel viewModelBuilder(
    BuildContext context,
  ) =>
      UnknownViewModel();
}

''';

// --------------------------------------------------

// -------- UnknownViewDesktop Template Data ----------

const String kAppWebTemplateUnknownViewDesktopPath =
    'lib/ui/views/unknown/unknown_view.desktop.dart.stk';

const String kAppWebTemplateUnknownViewDesktopContent = '''
import 'package:{{packageName}}/ui/common/app_colors.dart';
import 'package:{{packageName}}/ui/common/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import 'unknown_viewmodel.dart';

class UnknownViewDesktop extends ViewModelWidget<UnknownViewModel> {
  const UnknownViewDesktop({super.key});

  @override
  Widget build(BuildContext context, UnknownViewModel viewModel) {
    return const Scaffold(
      backgroundColor: kcBackgroundColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '404',
              style: TextStyle(
                color: Colors.white,
                fontSize: 80,
                fontWeight: FontWeight.w800,
                height: 0.95,
                letterSpacing: 20.0,
              ),
            ),
            verticalSpaceSmall,
            Text(
              'PAGE NOT FOUND',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                letterSpacing: 20.0,
                wordSpacing: 10.0,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

''';

// --------------------------------------------------

// -------- UnknownViewTablet Template Data ----------

const String kAppWebTemplateUnknownViewTabletPath =
    'lib/ui/views/unknown/unknown_view.tablet.dart.stk';

const String kAppWebTemplateUnknownViewTabletContent = '''
import 'package:{{packageName}}/ui/common/app_colors.dart';
import 'package:{{packageName}}/ui/common/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import 'unknown_viewmodel.dart';

class UnknownViewTablet extends ViewModelWidget<UnknownViewModel> {
  const UnknownViewTablet({super.key});

  @override
  Widget build(BuildContext context, UnknownViewModel viewModel) {
    return const Scaffold(
      backgroundColor: kcBackgroundColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '404',
              style: TextStyle(
                color: Colors.white,
                fontSize: 80,
                fontWeight: FontWeight.w800,
                height: 0.95,
                letterSpacing: 20.0,
              ),
            ),
            verticalSpaceSmall,
            Text(
              'PAGE NOT FOUND',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                letterSpacing: 20.0,
                wordSpacing: 10.0,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

''';

// --------------------------------------------------

// -------- UnknownViewmodel Template Data ----------

const String kAppWebTemplateUnknownViewmodelPath =
    'lib/ui/views/unknown/unknown_viewmodel.dart.stk';

const String kAppWebTemplateUnknownViewmodelContent = '''
import 'package:stacked/stacked.dart';

class UnknownViewModel extends BaseViewModel {}

''';

// --------------------------------------------------

// -------- UnknownViewMobile Template Data ----------

const String kAppWebTemplateUnknownViewMobilePath =
    'lib/ui/views/unknown/unknown_view.mobile.dart.stk';

const String kAppWebTemplateUnknownViewMobileContent = '''
import 'package:{{packageName}}/ui/common/app_colors.dart';
import 'package:{{packageName}}/ui/common/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import 'unknown_viewmodel.dart';

class UnknownViewMobile extends ViewModelWidget<UnknownViewModel> {
  const UnknownViewMobile({super.key});

  @override
  Widget build(BuildContext context, UnknownViewModel viewModel) {
    return const Scaffold(
      backgroundColor: kcBackgroundColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '404',
              style: TextStyle(
                color: Colors.white,
                fontSize: 80,
                fontWeight: FontWeight.w800,
                height: 0.95,
                letterSpacing: 20.0,
              ),
            ),
            verticalSpaceSmall,
            Text(
              'PAGE NOT FOUND',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                letterSpacing: 20.0,
                wordSpacing: 10.0,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
''';

// --------------------------------------------------

// -------- StartupViewmodel Template Data ----------

const String kAppWebTemplateStartupViewmodelPath =
    'lib/ui/views/startup/startup_viewmodel.dart.stk';

const String kAppWebTemplateStartupViewmodelContent = '''
import 'package:stacked/stacked.dart';
import 'package:{{packageName}}/{{{relativeLocatorFilePath}}}';
import 'package:{{packageName}}/{{{relativeRouterFilePath}}}';
import 'package:stacked_services/stacked_services.dart';

class StartupViewModel extends BaseViewModel {
  final _routerService = locator<RouterService>();

  // Place anything here that needs to happen before we get into the application
  Future runStartupLogic() async {
    // This is where you can make decisions on where your app should navigate when
    // you have custom startup logic

    await _routerService.replaceWith(HomeViewRoute());
  }
}

''';

// --------------------------------------------------

// -------- StartupView Template Data ----------

const String kAppWebTemplateStartupViewPath =
    'lib/ui/views/startup/startup_view.dart.stk';

const String kAppWebTemplateStartupViewContent = '''
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:stacked/stacked.dart';
import 'package:{{packageName}}/ui/common/ui_helpers.dart';

import 'startup_viewmodel.dart';

class StartupView extends StackedView<StartupViewModel> {
  const StartupView({Key? key}) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    StartupViewModel viewModel,
    Widget? child,
  ) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'STACKED',
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.w900),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Loading ...', style: TextStyle(fontSize: 16)),
                horizontalSpaceSmall,
                SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    color: Colors.black,
                    strokeWidth: 6,
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  StartupViewModel viewModelBuilder(
    BuildContext context,
  ) => StartupViewModel();

  @override
  void onViewModelReady(StartupViewModel viewModel) => SchedulerBinding.instance
      .addPostFrameCallback((timeStamp) => viewModel.runStartupLogic());
}

''';

// --------------------------------------------------

// -------- ScaleOnHover Template Data ----------

const String kAppWebTemplateScaleOnHoverPath =
    'lib/ui/widgets/mouse_transforms/scale_on_hover.dart.stk';

const String kAppWebTemplateScaleOnHoverContent = '''
import 'package:flutter/material.dart';

class ScaleOnHover extends StatefulWidget {
  final double scale;
  final Widget child;
  // You can also pass the translation in here if you want to
  const ScaleOnHover({super.key, required this.child, this.scale = 1.1});

  @override
  State<ScaleOnHover> createState() => _ScaleOnHoverState();
}

class _ScaleOnHoverState extends State<ScaleOnHover> {
  final scaleTransform = Matrix4.diagonal3Values(1.1, 1.1, 1.1);
  final noScaleTransform = Matrix4.identity();

  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (e) => _mouseEnter(true),
      onExit: (e) => _mouseEnter(false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCirc,
        transform: _hovering ? scaleTransform : noScaleTransform,
        child: widget.child,
      ),
    );
  }

  void _mouseEnter(bool hover) {
    setState(() {
      _hovering = hover;
    });
  }
}
''';

// --------------------------------------------------

// -------- TranslateOnHover Template Data ----------

const String kAppWebTemplateTranslateOnHoverPath =
    'lib/ui/widgets/mouse_transforms/translate_on_hover.dart.stk';

const String kAppWebTemplateTranslateOnHoverContent = '''
import 'package:flutter/material.dart';

class TranslateOnHover extends StatefulWidget {
  final Widget child;
  final double? x;
  final double? y;
  // You can also pass the translation in here if you want to
  const TranslateOnHover({
    super.key,
    required this.child,
    this.x,
    this.y,
  });

  @override
  State<TranslateOnHover> createState() => _TranslateOnHoverState();
}

class _TranslateOnHoverState extends State<TranslateOnHover> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    final nonHoverTransform = Matrix4.identity();
    final hoverTransform = Matrix4.translationValues(
      widget.x ?? 0,
      widget.y ?? 0,
      0,
    );
    return MouseRegion(
      onEnter: (e) => _mouseEnter(true),
      onExit: (e) => _mouseEnter(false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        transform: _hovering ? hoverTransform : nonHoverTransform,
        child: widget.child,
      ),
    );
  }

  void _mouseEnter(bool hover) {
    setState(() {
      _hovering = hover;
    });
  }
}
''';

// --------------------------------------------------

// -------- App Template Data ----------

const String kAppWebTemplateAppPath = 'lib/app/app.dart.stk';

const String kAppWebTemplateAppContent = '''
import 'package:{{packageName}}/{{{bottomSheetsPath}}}/notice/notice_sheet.dart';
import 'package:{{packageName}}/{{{dialogsPath}}}/info_alert/info_alert_dialog.dart';
import 'package:{{packageName}}/{{{viewImportPath}}}/home/home_view.dart';
import 'package:{{packageName}}/{{{viewImportPath}}}/startup/startup_view.dart';
import 'package:{{packageName}}/{{{viewImportPath}}}/unknown/unknown_view.dart';
import 'package:stacked/stacked_annotations.dart';
import 'package:stacked_services/stacked_services.dart';
// @stacked-import

@StackedApp(
  routes: [
    CustomRoute(page: StartupView, initial: true),
    CustomRoute(page: HomeView),
    // @stacked-route

    CustomRoute(page: UnknownView, path: '/404'),

    /// When none of the above routes match, redirect to UnknownView
    RedirectRoute(path: '*', redirectTo: '/404'),
  ],
  dependencies: [
    LazySingleton(classType: BottomSheetService),
    LazySingleton(classType: DialogService),
    LazySingleton(classType: RouterService),
    // @stacked-service
  ],
  bottomsheets: [
    StackedBottomsheet(classType: NoticeSheet),
    // @stacked-bottom-sheet
  ],
  dialogs: [
    StackedDialog(classType: InfoAlertDialog),
    // @stacked-dialog
  ],
)
class App {}

''';

// --------------------------------------------------

// -------- HoverExtensions Template Data ----------

const String kAppWebTemplateHoverExtensionsPath =
    'lib/extensions/hover_extensions.dart.stk';

const String kAppWebTemplateHoverExtensionsContent = '''
import 'package:{{packageName}}/ui/widgets/mouse_transforms/scale_on_hover.dart';
import 'package:{{packageName}}/ui/widgets/mouse_transforms/translate_on_hover.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

extension HoverExtensions on Widget {
  Widget get showCursorOnHover {
    return _returnUnalteredOnMobile(MouseRegion(
      cursor: SystemMouseCursors.click,
      child: this,
    ));
  }

  /// Moves the widget by x,y pixels on hover
  ///
  /// to move up use -y values, to move left use -x values
  Widget moveOnHover({double? x, double? y}) {
    return _returnUnalteredOnMobile(TranslateOnHover(
      x: x,
      y: y,
      child: this,
    ));
  }

  /// Scales the widget by [scale] on hover
  Widget scaleOnHover({double scale = 1.1}) {
    return _returnUnalteredOnMobile(ScaleOnHover(
      scale: scale,
      child: this,
    ));
  }

  /// Takes in the alteredWidget and if we detect we're on Android or iOS
  /// we return the unaltered widget.
  ///
  /// The reason we can do this is because all altered widgets require mouse
  /// functionality to work.
  Widget _returnUnalteredOnMobile(Widget alteredWidget) {
    if (kIsWeb) {
      return alteredWidget;
    }
    return this;
  }
}
''';

// --------------------------------------------------

// -------- PubspecYamlStk Template Data ----------

const String kAppWebTemplatePubspecYamlStkPath = 'pubspec.yaml.stk';

const String kAppWebTemplatePubspecYamlStkContent = '''
name: {{packageName}}
description: {{packageDescription}}
publish_to: 'none'
version: 0.1.0

environment:
  sdk: '>=3.0.3 <4.0.0'

dependencies:
  flutter:
    sdk: flutter
  stacked: ^3.6.0-beta.1
  stacked_services: ^1.7.0-beta.1
  url_strategy: ^0.2.0
  responsive_builder: ^0.7.0
  flutter_animate: ^4.1.1+1

dev_dependencies:
  build_runner: ^2.4.5
  flutter_test:
    sdk: flutter
  flutter_lints: ^2.0.0
  mockito: ^5.4.1
  stacked_generator: ^2.1.0-beta.1
  golden_toolkit: ^0.15.0
  stacked_test: ^0.1.0-beta.1

flutter:
  uses-material-design: true

''';

// --------------------------------------------------

// -------- SettingsJsonStk Template Data ----------

const String kAppWebTemplateSettingsJsonStkPath = '.vscode/settings.json.stk';

const String kAppWebTemplateSettingsJsonStkContent = '''
{
    "explorer.fileNesting.enabled": true,
    "explorer.fileNesting.patterns": {
        "*.dart": "\${capture}.mobile.dart, \${capture}.tablet.dart, \${capture}.desktop.dart, \${capture}.form.dart, \${capture}.g.dart, \${capture}.freezed.dart, \${capture}.logger.dart, \${capture}.locator.dart, \${capture}.router.dart, \${capture}.dialogs.dart, \${capture}.bottomsheets.dart"
    }
}

''';

// --------------------------------------------------

// -------- CLAUDEMdStk Template Data ----------

const String kAppMobileTemplateCLAUDEMdStkPath = 'CLAUDE.md.stk';

const String kAppMobileTemplateCLAUDEMdStkContent = '''
@AGENTS.md

''';

// --------------------------------------------------

// -------- StackedJsonStk Template Data ----------

const String kAppMobileTemplateStackedJsonStkPath = 'stacked.json.stk';

const String kAppMobileTemplateStackedJsonStkContent = '''
{
    "bottom_sheets_path": "ui/bottom_sheets",
    "dialogs_path": "ui/dialogs",
    "line_length": 80,
    "locator_name": "locator",
    "prefer_web": false,
    "register_mocks_function": "registerServices",
    "services_path": "services",
    "stacked_app_file_path": "app/app.dart",
    "test_helpers_file_path": "helpers/test_helpers.dart",
    "test_services_path": "services",
    "test_views_path": "viewmodels",
    "test_widgets_path": "widget_models",
    "v1": false,
    "views_path": "ui/views",
    "widgets_path": "ui/widgets/common"
}
''';

// --------------------------------------------------

// -------- HomeJourneyTest Template Data ----------

const String kAppMobileTemplateHomeJourneyTestPath =
    'test/behavior/home_journey_test.dart.stk';

const String kAppMobileTemplateHomeJourneyTestContent = '''
import '../fixtures/fixtures.dart';
import '../harness.dart';

void main() {
  journey('user increments the counter and sees it in the dialog', () async {
    await precondition('HomeViewModel');

    await act(
      'incrementCounter',
      until: (n) => n.state['counterLabel'] == 'Counter is: 1',
    );

    await act('showDialog', until: (n) => n.overlay?['type'] == 'dialog');
    expectOverlay({
      'title': 'Stacked Rocks!',
      'description': 'Give stacked 1 stars on Github',
    });

    await act('dismiss', until: (n) => n.name == 'HomeViewModel');
  }, fixtures: Fixtures.defaults);
}

''';

// --------------------------------------------------

// -------- HomeViewmodelTest Template Data ----------

const String kAppMobileTemplateHomeViewmodelTestPath =
    'test/viewmodels/home_viewmodel_test.dart.stk';

const String kAppMobileTemplateHomeViewmodelTestContent = '''
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:{{packageName}}/{{{relativeBottomSheetFilePath}}}';
import 'package:{{packageName}}/{{{relativeLocatorFilePath}}}';
import 'package:{{packageName}}/ui/common/app_strings.dart';
import 'package:{{packageName}}/{{{viewImportPath}}}/home/home_viewmodel.dart';

import '{{{viewTestHelpersImport}}}';

void main() {
  HomeViewModel getModel() => HomeViewModel();

  group('HomeViewmodelTest -', () {
    setUp(() => registerServices());
    tearDown(() => locator.reset());

    group('incrementCounter -', () {
      test('When called once should return  Counter is: 1', () {
        final model = getModel();
        model.incrementCounter();
        expect(model.counterLabel, 'Counter is: 1');
      });
    });

    group('showBottomSheet -', () {
      test('When called, should show custom bottom sheet using notice variant',
          () {
        final bottomSheetService = getAndRegisterBottomSheetService();

        final model = getModel();
        model.showBottomSheet();
        verify(bottomSheetService.showCustomSheet(
          variant: BottomSheetType.notice,
          title: ksHomeBottomSheetTitle,
          description: ksHomeBottomSheetDescription,
        ));
      });
    });
  });
}

''';

// --------------------------------------------------

// -------- NoticeSheetModelTest Template Data ----------

const String kAppMobileTemplateNoticeSheetModelTestPath =
    'test/viewmodels/notice_sheet_model_test.dart.stk';

const String kAppMobileTemplateNoticeSheetModelTestContent = '''
import 'package:flutter_test/flutter_test.dart';
import 'package:{{packageName}}/{{{relativeLocatorFilePath}}}';

import '{{{viewTestHelpersImport}}}';

void main() {
  group('InfoAlertDialogModel Tests -', () {
    setUp(() => registerServices());
    tearDown(() => locator.reset());
  });
}

''';

// --------------------------------------------------

// -------- InfoAlertDialogModelTest Template Data ----------

const String kAppMobileTemplateInfoAlertDialogModelTestPath =
    'test/viewmodels/info_alert_dialog_model_test.dart.stk';

const String kAppMobileTemplateInfoAlertDialogModelTestContent = '''
import 'package:flutter_test/flutter_test.dart';
import 'package:{{packageName}}/{{{relativeLocatorFilePath}}}';

import '{{{viewTestHelpersImport}}}';

void main() {
  group('InfoAlertDialogModel Tests -', () {
    setUp(() => registerServices());
    tearDown(() => locator.reset());
  });
}

''';

// --------------------------------------------------

// -------- Harness Template Data ----------

const String kAppMobileTemplateHarnessPath = 'test/harness.dart.stk';

const String kAppMobileTemplateHarnessContent = '''
import 'package:stacked_test/stacked_test.dart';
import 'package:{{packageName}}/main.dart';
import 'package:{{packageName}}/{{{relativeLocatorFilePath}}}';
import 'package:{{packageName}}/{{{relativeDialogFilePath}}}';
import 'package:{{packageName}}/{{{relativeBottomSheetFilePath}}}';
import 'package:{{packageName}}/stacked.introspection.dart';

export 'package:flutter_test/flutter_test.dart';
export 'package:stacked_test/stacked_test.dart';

/// How journeys boot this app. Fixtures are applied after setupLocator.
final journeyConfig = JourneyConfig(
  setupLocator: () => setupLocator(),
  setupUi: () {
    setupDialogUi();
    setupBottomSheetUi();
    setupIntrospection();
  },
  app: () => const MainApp(),
);

/// Declares a journey: a test that drives this app through its ViewModels.
void journey(
  String description,
  Future<void> Function() body, {
  FixtureSet fixtures = FixtureSet.none,
  bool skip = false,
}) =>
    stackedJourney(
      description,
      body,
      config: journeyConfig,
      fixtures: fixtures,
      skip: skip,
    );

''';

// --------------------------------------------------

// -------- Fixtures Template Data ----------

const String kAppMobileTemplateFixturesPath = 'test/fixtures/fixtures.dart.stk';

const String kAppMobileTemplateFixturesContent = '''
import 'package:stacked_test/stacked_test.dart';

/// Named fixture sets for journeys and `stacked explore --fixtures`.
///
/// Add a fake for every service that talks to the network or the platform.
/// Write each set as a getter so every journey gets fresh fakes:
///
/// ```dart
/// static FixtureSet get signedOut => FixtureSet([
///       fixture<AuthService>(FakeAuthService()),
///     ], name: 'signedOut');
/// ```
class Fixtures {
  Fixtures._();

  static const defaults = FixtureSet([], name: 'defaults');
}

''';

// --------------------------------------------------

// -------- HomeViewGoldenTest Template Data ----------

const String kAppMobileTemplateHomeViewGoldenTestPath =
    'test/goldens/home_view_golden_test.dart.stk';

const String kAppMobileTemplateHomeViewGoldenTestContent = '''
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:golden_toolkit/golden_toolkit.dart';
import 'package:{{packageName}}/{{{relativeLocatorFilePath}}}';
import 'package:{{packageName}}/ui/views/home/home_view.dart';

void main() {
  setUpAll(() => setupLocator());
  tearDownAll(() => locator.reset());

  testGoldens('HomeView - default state', (tester) async {
    await loadAppFonts();
    
    // Set device pixel ratio and size
    await tester.binding.setSurfaceSize(const Size(393, 852));
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetDevicePixelRatio);
    
    await tester.pumpWidget(
      const MediaQuery(
        data: MediaQueryData(
          size: Size(393, 852),
          devicePixelRatio: 1.0,
        ),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          home: HomeView(),
        ),
      ),
    );

    await screenMatchesGolden(tester, 'home_view_default');
  });
}

''';

// --------------------------------------------------

// -------- TestHelpers Template Data ----------

const String kAppMobileTemplateTestHelpersPath =
    'test/helpers/test_helpers.dart.stk';

const String kAppMobileTemplateTestHelpersContent = '''
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:{{packageName}}/{{{relativeLocatorFilePath}}}';
import 'package:stacked_services/stacked_services.dart';
// @stacked-import

import 'test_helpers.mocks.dart';

@GenerateMocks([], customMocks: [
  MockSpec<NavigationService>(onMissingStub: OnMissingStub.returnDefault),
  MockSpec<BottomSheetService>(onMissingStub: OnMissingStub.returnDefault),
  MockSpec<DialogService>(onMissingStub: OnMissingStub.returnDefault),
  // @stacked-mock-spec
])
void registerServices() {
  getAndRegisterNavigationService();
  getAndRegisterBottomSheetService();
  getAndRegisterDialogService();
  // @stacked-mock-register
}

MockNavigationService getAndRegisterNavigationService() {
  _removeRegistrationIfExists<NavigationService>();
  final service = MockNavigationService();
  locator.registerSingleton<NavigationService>(service);
  return service;
}

MockBottomSheetService getAndRegisterBottomSheetService<T>({
  SheetResponse<T>? showCustomSheetResponse,
}) {
  _removeRegistrationIfExists<BottomSheetService>();
  final service = MockBottomSheetService();

  when(service.showCustomSheet<T, T>(
    enableDrag: anyNamed('enableDrag'),
    enterBottomSheetDuration: anyNamed('enterBottomSheetDuration'),
    exitBottomSheetDuration: anyNamed('exitBottomSheetDuration'),
    ignoreSafeArea: anyNamed('ignoreSafeArea'),
    isScrollControlled: anyNamed('isScrollControlled'),
    barrierDismissible: anyNamed('barrierDismissible'),
    additionalButtonTitle: anyNamed('additionalButtonTitle'),
    variant: anyNamed('variant'),
    title: anyNamed('title'),
    hasImage: anyNamed('hasImage'),
    imageUrl: anyNamed('imageUrl'),
    showIconInMainButton: anyNamed('showIconInMainButton'),
    mainButtonTitle: anyNamed('mainButtonTitle'),
    showIconInSecondaryButton: anyNamed('showIconInSecondaryButton'),
    secondaryButtonTitle: anyNamed('secondaryButtonTitle'),
    showIconInAdditionalButton: anyNamed('showIconInAdditionalButton'),
    takesInput: anyNamed('takesInput'),
    barrierColor: anyNamed('barrierColor'),
    barrierLabel: anyNamed('barrierLabel'),
    customData: anyNamed('customData'),
    data: anyNamed('data'),
    description: anyNamed('description'),
  )).thenAnswer((realInvocation) =>
      Future.value(showCustomSheetResponse ?? SheetResponse<T>()));

  locator.registerSingleton<BottomSheetService>(service);
  return service;
}

MockDialogService getAndRegisterDialogService() {
  _removeRegistrationIfExists<DialogService>();
  final service = MockDialogService();
  locator.registerSingleton<DialogService>(service);
  return service;
}

// @stacked-mock-create

void _removeRegistrationIfExists<T extends Object>() {
  if (locator.isRegistered<T>()) {
    locator.unregister<T>();
  }
}

''';

// --------------------------------------------------

// -------- SKILLMdStk Template Data ----------

const String kAppMobileTemplateSKILLMdStkPath =
    '.claude/skills/stacked/SKILL.md.stk';

const String kAppMobileTemplateSKILLMdStkContent = '''
---
name: stacked
description: Build and verify this Flutter app with the Stacked framework. Use for any change to screens, ViewModels, services, dialogs, bottom sheets, forms or navigation; to check behavior without a device using `stacked explore` and `stacked test` journeys; and to add agent testing to an existing Stacked app.
---

# Building and testing with Stacked

This app uses Stacked: Views render, ViewModels hold state and logic, and services do I/O. You can drive the app by ViewModel action names and verify it with journeys that run under `flutter test` on this machine. You don't need a simulator, a device or a person to check your work.

**Existing apps:** if the app has no `test/harness.dart` or no `lib/stacked.introspection.dart` yet, follow `existing-app.md` in this folder first. Also read it when journeys or explore can't boot the app.

## How the app is put together

- **View:** `class LoginView extends StackedView<LoginViewModel>`. It builds widgets from the ViewModel and calls its methods. No logic.
- **ViewModel:** `class LoginViewModel extends BaseViewModel`. It holds screen state in fields and getters, does work in public methods, and calls `rebuildUi()` after changing state. `runBusyFuture(...)` sets `isBusy` while a future runs. Errors land in `modelError`.
- **Service:** a plain class that talks to the network, storage or platform. ViewModels get services with `locator<AuthService>()`. Inject clients through the constructor (`AuthService({http.Client? client})`) so services are easy to unit test.
- **`lib/app/app.dart`:** the `@StackedApp(...)` annotation lists routes, dependencies (services), dialogs and bottom sheets.
- **Generated files:** `*.locator.dart`, `*.router.dart`, `*.dialogs.dart`, `*.bottomsheets.dart`, `*.form.dart` and `lib/stacked.introspection.dart`. Never edit them by hand. Regenerate with `stacked generate`.

## Create things with the CLI

The CLI writes files and wiring: the route or registration in `app.dart` and the test helpers. **What it writes are stubs.** You fill them in.

| Task | Command | What you get |
|---|---|---|
| New screen | `stacked create view checkout` | View, ViewModel and route; an empty unit test; a journey stub with `skip: true` |
| New service | `stacked create service payments` | An empty service class and registration; an empty unit test; a mockito mock; `test/fixtures/payments_service_fixture.dart` with a `FakePaymentsService` stub that throws on every call |
| New dialog / bottom sheet | `stacked create dialog confirm` / `stacked create bottom_sheet picker` | Widget, model and registration |
| Widget with its own ViewModel | `stacked create widget cart_badge` | Widget and model |
| Regenerate after editing `app.dart` or ViewModels | `stacked generate` | |
| Remove something | `stacked delete view checkout` | |

After scaffolding:
- Implement the fake's members that your journeys use, and add it to a set in `test/fixtures/fixtures.dart`.
- Remove `skip: true` from the journey stub once it does something.
- Delete or fill in empty unit-test groups. An empty group passes while testing nothing.

**Navigating:**
- Most apps navigate from ViewModels with the generated extension methods on `NavigationService`, such as `_navigationService.replaceWithHomeView()`.
- Apps on router v2 use `MaterialApp.router` and call the same methods on `RouterService`.

**Dialogs and sheets:** show them with `DialogService.showCustomDialog(variant: DialogType.confirm, ...)` and `BottomSheetService.showCustomSheet(...)`.

## Rules that keep the app drivable

- **Show only ViewModel state.** Everything a screen shows comes from a public ViewModel getter or field, including validation and error messages. Keep business data out of widget state.
- **Make every user action a ViewModel method.** Views only call ViewModel methods: typing (`setEmail(String value)`), tapping (`submit()`), selecting. Anything a widget does must be a public method.
- **Return void or a Future from actions.** Methods that return other values (like `Widget getViewForIndex(int)`) aren't actions.
- **Use JSON-friendly parameters:** String, int, double, num, bool, DateTime, enums, lists of those, `Map<String, dynamic>`, or classes with a `fromJson` constructor.
- **Keep public getters cheap and free of side effects.** Explore and journeys read every public getter after every step. Don't start requests, log analytics or use `!` on values that may be null in a getter.
- **Keep services and other plumbing private** (`final _api = locator<ApiService>()`). A public field that isn't data shows up in state as `{"\$unsupported": "ApiService", ...}`. Loggers are left out automatically.
- **Put network and platform access in services**, never in ViewModels or views, so fixtures can replace it.
- **Hide members agents shouldn't see** with `@Hidden()`.

### What agents see

`stacked generate` writes `lib/stacked.introspection.dart`, which describes each ViewModel.

**State** is made of:
- public fields and getters declared in your ViewModel classes
- `isBusy`, `hasError` and `modelError`
- `currentIndex` on `IndexTrackingViewModel`s
- `data` and `dataReady` on future and stream ViewModels
- `formValueMap` and `fieldsValidationMessages` on form ViewModels

**Actions** are public methods declared in your ViewModel classes (not Stacked's base classes) that return void or a Future. Two kinds are added for you:
- `setIndex(value)` on `IndexTrackingViewModel`s. It only changes `currentIndex`. If the app switches tabs in its own method, such as a `handleNavigation(int)` that also drives a nested navigator, call that method instead.
- one `setX(value)` per field of a `@FormView`, such as `setEmail` for an `email` field:
  - a text field takes a string or null
  - a dropdown field takes the item's value
  - a date field takes an ISO date such as `"1990-05-01"`

  The generator finds the form's ViewModel through `StackedView<XViewModel>`, or, for older views, by the name `<View>Model`.

These are left out:
- methods with type parameters
- members marked `@protected`, `@visibleForTesting`, `@Deprecated` or `@Hidden()`
- lifecycle methods like `initialise` and `dispose`

Private, generic and abstract ViewModels can't be driven. The private and generic ones are listed as `// Skipped` at the bottom of the generated file.

**The focused screen** is the ViewModel of the page on top. That's a `StackedView` page, a dialog or a sheet. A page that builds its own `ViewModelBuilder` works too, because the outermost ViewModel on the top route counts as the page's ViewModel.

## How journeys and explore boot the app

Both use `test/harness.dart`. They:
1. call the app's `setupLocator`
2. replace services with the fixtures
3. call `setupUi`: dialogs, bottom sheets and introspection
4. build the root widget

**`main()` never runs.** Anything set up only in `main()`, such as `Firebase.initializeApp()`, doesn't happen. Services that depend on it need fakes.

**Fixtures apply after `setupLocator`.** Two kinds of service get the real thing instead of the fake:
- a service that calls a plugin while it's being registered
- an eager `Singleton` that grabs other services in its constructor

`existing-app.md` explains how to fix both.

## The verify loop

1. Make the change. If you added or changed a ViewModel or `app.dart`, run `stacked generate`.
2. Look at the app: `stacked explore --compact -- @HomeViewModel` boots the app and prints the screen.
3. Drive it: `stacked explore --compact -- @HomeViewModel incrementCounter showDialog` prints the screen after every step.
4. Write or update journeys in `test/behavior/`.
5. Run `stacked test` until it passes.
6. Run `flutter test`, the whole suite with unit tests and goldens, then `flutter analyze`. `stacked test` only runs journeys.

### Reading a node

Each explore line and each failure shows the focused screen's node:
- `name`, `kind` (`route`, `dialog`, `sheet`, `widget`) and `route`
- `state`: see "What agents see". A getter that threw shows as `{"\$threw": "..."}`, and a value that can't be turned into JSON as `{"\$unsupported": "Type", "text": "..."}`.
- `actions`: public methods with their parameters
- `children`: ViewModels of widgets inside the screen. Call their actions as `ChildViewModel.action`.
- `lent`: actions provided by the context. `goBack` appears when the navigator can pop. `respond` and `dismiss` appear when a dialog or sheet is open, and `closeSnackbar` when a snackbar is showing.
- `overlay`: the open dialog, sheet or snackbar (its `type`, `variant`, `title`, `description`, `data`)

## stacked explore

```
stacked explore --compact -- @HomeViewModel incrementCounter
stacked explore --compact --fixtures Fixtures.signedOut -- @LoginViewModel setEmail '"a@b.com"' setPassword '"pw"' submit
stacked explore --compact -- @HomeViewModel showDialog respond '{"confirmed":true}'
```

- `@Name` waits until that ViewModel is in focus.
- `action` invokes an action. A JSON value right after it is the input: a bare value for one-parameter actions, an object for several.
- `--compact` prints actions as one-line signatures, such as `setEmail(value: string)`. Leave it out to get full JSON parameter objects.
- Every call replays from launch, so there's no session to manage. Each run takes a few seconds.
- A line with `"ok":false` says what went wrong (`unknown_action`, `invalid_input`, `action_threw`, `timeout`) and lists the available actions.
- The final line is `{"done":true,...}`. A non-empty `networkBlocked` there means a service hit the network: add a fixture.

## Journeys

```dart
import '../fixtures/fixtures.dart';
import '../harness.dart';

void main() {
  journey('signed-out user signs in and lands on home', () async {
    await precondition('LoginViewModel');
    await act('setEmail', input: 'test@example.com');
    await act('setPassword', input: 'hunter2');
    await act('submit', until: (n) => n.name == 'HomeViewModel');
    expectState({'greeting': 'Welcome, Ada'});
  }, fixtures: Fixtures.signedOut);
}
```

- `test/harness.dart` re-exports `stacked_test` and `flutter_test`, so a journey file only imports `../harness.dart`, plus fixtures and steps. `expect`, `isEmpty` and the other matchers come with it.
- `precondition('XViewModel')` waits until that screen is in focus.
- `act(name, input: ..., until: ...)` invokes an action, then advances fake time. It stops when `until` holds, or when the screen settles if you leave `until` out. Pass `until` whenever an action starts slow work that doesn't set `isBusy`, including work in a child ViewModel.
- `expectState({...})` checks the listed top-level keys of the focused node's state, after JSON encoding.
  - Enums are compared by name and DateTimes as ISO strings.
  - `null` expects the value to be null.
  - A key that isn't in state fails.
  - A nested map or list must match in full. To check part of one, read it from `currentNode()`.

  `expectOverlay({...})` does the same for the open overlay.
- `currentNode()` returns the focused `StackedNode`. Its fields are:
  - `name`, `kind` and `route`
  - `state`, a `Map<String, Object?>` of JSON values
  - `actions`
  - `children`, a `List<StackedNode>`
  - `lent` and `overlay`

```dart
// Part of a nested value
final form = currentNode().state['formValueMap'] as Map;
expect(form['email'], 'ada@example.com');

// Wait for a child ViewModel
bool historyLoaded(StackedNode n) => n.children
    .any((c) => c.name == 'HistoryViewModel' && c.state['dataReady'] == true);
await act('handleNavigation', input: 1, until: historyLoaded);

// Call a child's action
await act('FavoritesViewModel.incrementCounter');
```

- Time is fake. Delays, debounces and animations cost nothing, so never add real waits or `sleep`.
- **Naming:** name a journey after what the user does and sees: `'<who> <does what> and <sees what>'`. Fold the steps of one path into one journey. Write separate journeys when the fixtures or the outcome differ.
- **Every new screen needs a journey** that reaches it and exercises its main actions.

### Shared steps

When several journeys start the same way (signing in, reaching a deep screen), put the steps in `test/behavior/steps.dart` and call them:

```dart
// test/behavior/steps.dart
import '../harness.dart';

Future<void> signIn({String email = 'test@example.com', String password = 'hunter2'}) async {
  await precondition('LoginViewModel');
  await act('setEmail', input: email);
  await act('setPassword', input: password);
  await act('submit', until: (n) => n.name == 'HomeViewModel');
}
```

### Dialogs, sheets and navigation in journeys

- Navigate by calling the ViewModel method that navigates. Assert the new screen with `until: (n) => n.name == 'NextViewModel'`.
- When a dialog or sheet opens, the focused node becomes the dialog's ViewModel, and `overlay` describes it. Answer it with `act('respond', input: {'confirmed': true})` or `act('dismiss')`.
- `act('goBack')` pops the current route.
- **Tabs:**
  - Switch `IndexTrackingViewModel` tabs with the app's own tab method if it has one, such as `act('handleNavigation', input: 1)`. Otherwise use `act('setIndex', input: 1)`.
  - Tabs inside a router v2 `TabsRouter` can't be switched by name yet, so add a ViewModel method that switches them.

## Fixtures

Any real network call fails the journey, even if the app catches the error. Every service that touches the network or the platform needs a fake in `test/fixtures/`, registered in a named set in `test/fixtures/fixtures.dart`:

```dart
class Fixtures {
  Fixtures._();

  static const defaults = FixtureSet([], name: 'defaults');

  // A getter gives every journey a fresh fake, so recorded calls don't leak between journeys.
  static FixtureSet get signedOut => FixtureSet([
        fixture<AuthService>(FakeAuthService(name: 'Ada')),
      ], name: 'signedOut');
}
```

- **Pass the set to every journey that needs it.** A journey without `fixtures:` gets no fakes at all. Naming a set `defaults` doesn't apply it automatically. When most journeys need the same fakes, build the other sets from them: `Fixtures.defaults.merge(...)`.
- **Always pass the type argument** to `fixture<T>()`. It decides which locator registration is replaced. Use the registered type: with `asType: AuthService`, that's `AuthService`.
- **Fixtures replace the unnamed registration of a type.** Services registered with `instanceName:` can't be replaced yet.
- **Combine sets** with `Fixtures.signedIn.merge(Fixtures.emptyCart)`. The second set wins for types in both.
- **Fakes are plain classes that implement the service.** Don't use mocking frameworks in journeys.
- **Fixtures model edge cases:** an empty list, a failing call (`FakeAuthService(failWith: InvalidCredentialsException())`), a slow call (`await Future.delayed(...)` costs nothing in fake time).
- **Fake endless timers too.** Some services keep a timer running forever, such as a ticking clock, polling, or a stream built on a repeating `Future.delayed`. They fail the journey with `A Timer is still pending even after the widget tree was disposed`, even with no network call. Explore doesn't report this, only journeys do.
- **To prove a call did or didn't happen,** give the fake a recording list (`final signInCalls = <String>[];`). Keep a reference to the fake in the journey and assert on it:

  ```dart
  final auth = FakeAuthService(name: 'Ada');
  journey("empty fields show validation and don't call sign-in", () async {
    await precondition('LoginViewModel');
    await act('submit');
    expectState({'emailError': 'Enter your email.'});
    expect(auth.signInCalls, isEmpty);
  }, fixtures: FixtureSet([fixture<AuthService>(auth)], name: 'recording'));
  ```

## Other tests

- **Unit tests** (`test/viewmodels`, `test/services`) test one class. They can use the generated mockito mocks in `test/helpers/test_helpers.dart`. Journeys are the main verification; unit tests suit isolated logic such as parsing and HTTP status mapping. Test services with an injected fake client (`package:http/testing.dart` `MockClient`), never the real network.
- **Golden tests** (`test/goldens`) render a screen to an image. If one calls `setupLocator()`, it gets the real services, so register fakes for network services in its setup. When you change a screen's look on purpose, regenerate its golden with `flutter test --update-goldens test/goldens/<file>`, then delete any `test/goldens/failures/` folder.

## When something fails

| Message | Fix |
|---|---|
| `No introspection generated for X` | Run `stacked generate`. If X is still missing, look for it in the `// Skipped` lines at the bottom of `lib/stacked.introspection.dart`. |
| `No action "x" on Y. Available: …` | The method is private, returns a value, has type parameters, is marked `@Hidden()` or `@protected`, or the generated code is stale. |
| `Network request blocked … Add a fixture` / `networkBlocked` | Fake the service that made the call and add it to the fixture set. |
| `MissingPluginException` | A plugin was called outside a service, by a service with no fixture, or while `setupLocator` ran. For the last case, see `existing-app.md`. |
| `... is not registered inside GetIt` | `test/harness.dart` doesn't set up the locator the way `main()` does. Check the setup function name and the environment. |
| `{"\$threw": "..."}` in state | That getter threw. It often depends on setup from `main()`, or uses `!` on a null value. |
| `A Timer is still pending even after the widget tree was disposed` | A service on that path runs an endless timer or delayed loop. Fake it, and pass the fixture set to the journey with `fixtures:`. |
| `Method not found: 'expect'` | The harness was written before it re-exported `flutter_test`. Add `export 'package:flutter_test/flutter_test.dart';` to `test/harness.dart`. |
| `This requires the 'class-modifiers' language feature` (or `records`, `patterns`) | The app's SDK constraint is below 3.0, so its code and tests can't use Dart 3 syntax. Raise the constraint's lower bound to `3.0.0`, or avoid that syntax. |
| `did not reach its until condition` / `did not settle` | Read the printed state. The action probably failed (`hasError`, `modelError`) or navigated somewhere else. |
| A layout overflow fails the journey | It's real. Journeys use real fonts at the surface size set in `test/harness.dart`. Fix the layout. |

`stacked test --verbose` adds stack traces. Use `stacked test test/behavior/login_journey_test.dart` to run one file.

''';

// --------------------------------------------------

// -------- ExistingAppMdStk Template Data ----------

const String kAppMobileTemplateExistingAppMdStkPath =
    '.claude/skills/stacked/existing-app.md.stk';

const String kAppMobileTemplateExistingAppMdStkContent = '''
# Adding agent testing to an existing Stacked app

Read this when the app was built before Stacked had agent testing, which means it has no `test/harness.dart` or no `lib/stacked.introspection.dart`. Also read it when journeys can't boot the app. Once the steps are done, `SKILL.md` covers day-to-day building and testing.

Work through the steps in order. Each ends with a check. You can adopt one screen at a time: one passing journey on the most important path is useful by itself, and screens without journeys keep working as before.

You've probably already run `stacked skills --harness`, since that's what wrote this file. That's fine. The order only matters for `stacked generate` in step 3, which needs steps 1 and 2 done first.

You don't need to convert views to `StackedView` to drive them. Pages that build their own `ViewModelBuilder` can be focused and driven as they are.

Upgrading changes nothing the app relies on:
- Release builds are unchanged.
- No public API was removed.
- Existing unit tests, widget tests and mockito mocks keep working.

## 1. Use Stacked versions that support agent testing

`stacked`, `stacked_services` and `stacked_generator` must be versions that include introspection. `stacked_shared` comes in through them. These are beta releases for now:

```yaml
dependencies:
  stacked: ^3.6.0-beta.1
  stacked_services: ^1.7.0-beta.1

dev_dependencies:
  stacked_generator: ^2.1.0-beta.1
```

Then run `flutter pub get`. Pub prefers stable versions, so it only picks these betas when the constraints name them. Write them exactly as above. `flutter pub upgrade` moves them to the stable releases once those are out.

`stacked_generator` 2.x needs Dart 3.9 or newer (Flutter 3.35 or newer). An app still on `stacked_generator` 1.x may also need newer versions of its other code generators, such as `build_runner`, `mockito`, `freezed` or `json_serializable`. If `flutter pub get` fails on one of them, raise its constraint to the latest version and run it again.

To use local checkouts of the Stacked repos instead of published versions, add `dependency_overrides`. The repo folders don't all match the package names. If you don't know where the checkouts are, ask the user.

```yaml
dependency_overrides:
  stacked:
    path: <checkouts>/stacked
  stacked_shared:
    path: <checkouts>/core
  stacked_services:
    path: <checkouts>/services
  stacked_generator:
    path: <checkouts>/generator
  stacked_test:
    path: <checkouts>/core/packages/stacked_test
```

**Check the Dart SDK constraint too.** The lower bound of `environment: sdk:` in `pubspec.yaml` sets the Dart language version for the app's own code, tests included. With a lower bound below 3.0 (`'>=2.17.0 <3.0.0'`), tests can't use Dart 3 syntax such as class modifiers, records or patterns. `stacked generate` then fails with errors like `This requires the 'class-modifiers' language feature`. The files Stacked generates avoid Dart 3 syntax. If you want it in your tests, raise the lower bound to `3.0.0` (`'>=3.0.0 <4.0.0'`) and run `flutter pub get`. That usually needs no other changes in an app that already builds with a current Flutter. Run `flutter analyze` afterwards to confirm.

**Check:** after step 3, `lib/stacked.introspection.dart` exists. If it doesn't, the generator is too old.

## 2. Add stacked_test

```yaml
dev_dependencies:
  stacked_test: ^0.1.0-beta.1
```

Then run `flutter pub get`.

## 3. Regenerate

Run `stacked generate`. It writes `lib/stacked.introspection.dart` next to the other generated files. Commit that file like the others.

Read the bottom of the file. Each `// Skipped` line names a ViewModel that agents can't drive by name:

| Reason | Fix, if agents need that screen |
|---|---|
| private ViewModels are not supported | Make the class public. |
| generic ViewModels are not supported | Add a concrete subclass, or remove the type parameter. |
| its library is not importable | Move the class into a file under `lib/`. |

Abstract base classes are left out without a comment. Only fix the screens you're about to drive. Skipped ViewModels keep working in the app.

**Check:** the ViewModels of the screens you care about are in the file.

## 4. Add the agent docs and test scaffolding

Run `stacked skills --harness`. It writes:
- `AGENTS.md` and `CLAUDE.md`
- `.claude/skills/stacked/SKILL.md` and this file
- `test/harness.dart` and `test/fixtures/fixtures.dart`
- `test/behavior/`

Existing files are kept. `--force` overwrites the docs, but never the harness or fixtures.

From now on, `stacked create view` and `stacked create service` also write a journey stub and a fake, because the project has a harness.

## 5. Match `test/harness.dart` to the app

The harness is written for the current app template, with `const MainApp()` and `setupLocator()`. Expect to change both in an older app. Open `lib/main.dart` and the `@StackedApp` annotation in `lib/app/app.dart`, then fix each part of the harness to match:

| Harness part | What to look for in the app | Fix |
|---|---|---|
| `app: () => const MainApp()` | The widget `main()` passes to `runApp` | Use that class, such as `const MyApp()`. If `main()` builds it with arguments, build it the same way here. |
| `setupLocator: () => setupLocator()` | `locatorSetupName` in `@StackedApp`, and the arguments `main()` passes | Call the same function with the same arguments, such as `setupExampleLocator(environment: Environment.dev)`. Without the same environment, services registered only for it are missing. `Environment` needs `import 'package:stacked_shared/stacked_shared.dart';`. |
| Router v2 apps (`MaterialApp.router`, `RouterService`) | `main()` calls `setupLocator(stackedRouter: stackedRouter)` | Pass `stackedRouter` the same way, and import the generated router file. |
| `setupDialogUi()` and `setupBottomSheetUi()` | Whether `app.dialogs.dart` and `app.bottomsheets.dart` exist, and what `main()` calls | Call what `main()` calls. Remove the calls and imports for files the app doesn't have. |
| `setupIntrospection()` | | Always keep it. |
| Imports of generated files | Where the app keeps them (set in `stacked.json`) | Fix the paths. |

`main()` doesn't run in journeys. The harness only calls `setupLocator`, then `setupUi`, then builds `app`. So:
- **Setup the UI needs:** if `main()` does setup the widgets depend on, such as theme managers, localization or responsive config, do it in `setupUi`.
- **Setup before the locator:** do it inside the harness's `setupLocator` function, before calling the app's own. `SharedPreferences.setMockInitialValues({})` is one example.
- **Platform and network setup:** skip it. That covers `Firebase.initializeApp()`, crash reporting and analytics. Fake the services that need it instead (step 7).

**Check:** `flutter analyze test/harness.dart` reports no errors.

## 6. Boot the app

Find the initial route in `@StackedApp` (`initial: true`) and its ViewModel. Then run:

```
stacked explore --compact -- @StartupViewModel
```

Use your app's first ViewModel in place of `StartupViewModel`. Read what comes back:

| You see | Cause | Fix |
|---|---|---|
| An `"ok":true` line showing the first screen, then `{"done":true,"ok":true,...}` | It boots | Go to step 7 for the services the next screens use. |
| `MissingPluginException` | A plugin was called with no fake in place | Fake the service that calls it (step 7). If the call happens inside `setupLocator` itself, see "Plugins called inside setupLocator" below. |
| A non-empty `networkBlocked` | A service made a real request | Fake that service (step 7). |
| `... is not registered inside GetIt` | The harness passes a different environment or setup function than `main()` | Fix step 5. |
| A timeout before the first screen | The startup ViewModel waits for something `main()` set up, or a future that never completes | Fake the service it waits for. |
| A timeout waiting for `@X`, while the boot line shows a different ViewModel | X isn't on the first screen, or X was skipped | Start from the ViewModel the boot line shows and navigate to X with actions, one screen at a time: `@HomeViewModel openSettings @SettingsViewModel openProfile @ProfileViewModel`. Find the path by searching the app for the navigation calls that lead to X. Also check that X is in `lib/stacked.introspection.dart`. |
| `This requires the 'class-modifiers' language feature` during `stacked generate` | The SDK constraint is below 3.0 and a test uses Dart 3 syntax | See the SDK note in step 1. |
| `No introspection generated for X` | X is missing from `lib/stacked.introspection.dart` | Run `stacked generate`, then check the `// Skipped` lines (step 3). |
| `{"\$threw": "..."}` as a state value | A getter threw, often because it depends on setup from `main()` | See "Public getters are read after every step" below. |

### Plugins called inside setupLocator

Fixtures replace services *after* `setupLocator` runs. A service that calls a plugin while it's being registered fails before any fake can replace it. That happens with:
- an `InitializableSingleton` whose `init()` calls a plugin
- a `Presolve` or `resolveUsing:` that awaits something like `SharedPreferences.getInstance()`
- a `Singleton` (eager) whose constructor calls a plugin

Fixes, best first:
1. Make it a `LazySingleton`, and move the plugin call out of the constructor into a method that the startup ViewModel calls.
2. In the harness's `setupLocator` function, set up the plugin's test double before calling the app's setup. For example, `SharedPreferences.setMockInitialValues({})`.
3. Register the service only in the environments the app uses, such as `environments: {Environment.dev, Environment.prod}`. Pass a different environment from the harness, and supply the service through a fixture. A fixture registers its type even when the locator didn't.

### Eager singletons hold real services

A `Singleton(...)` registration is created inside `setupLocator`, before fixtures apply. If it reads other services in its fields or constructor (`final _api = locator<ApiService>();`), it keeps the real ones even after a fixture replaces them. Fix it in one of two ways:
- Fake the singleton itself.
- Make it a `LazySingleton`, so it's created after fixtures apply.

`LazySingleton` and `Factory` registrations, and ViewModels created by views, resolve services after fixtures apply. They get the fakes.

## 7. Fake the services that touch the network or the platform

Fake every service from step 6, plus every service the screens you'll drive use that does any of these:
- HTTP or GraphQL calls (http, dio)
- Firebase
- local storage (SharedPreferences, secure storage, databases)
- location, permissions or the camera
- analytics or crash reporting
- any other plugin

How to fake them:
- **A fake is a plain class** that implements the service, in `test/fixtures/<name>_service_fixture.dart`. Give it constructor options for the cases you need, such as the data to return or the error to throw. Give it a recording list when a journey must prove a call did or didn't happen.
- **Register it in a named set** in `test/fixtures/fixtures.dart`. Write sets as getters so each journey gets fresh fakes. Use `fixtures: Fixtures.x` in journeys and `--fixtures Fixtures.x` with explore. `Fixtures.a.merge(Fixtures.b)` combines two sets, and `b` wins for types in both.
- **Pass the set every time.** A journey or explore run without a set gets no fakes, even for a set named `defaults`. When every path needs a fake, such as a clock service, put it in `Fixtures.defaults`. Pass `fixtures: Fixtures.defaults` to each journey, and build the other sets from it with `merge`.
- **The type argument of `fixture<T>()` must be the registered type.** If the app registers `LazySingleton(classType: FirebaseAuthService, asType: AuthService)`, use `fixture<AuthService>(...)`.
- **Fixtures only replace the unnamed registration of a type.** A service registered with `instanceName:` can't be replaced yet. Leave it if it does no I/O. Otherwise, register the I/O part as its own unnamed service.
- **Mockito mocks are for unit tests only.** The mocks in `test/helpers/test_helpers.dart` stay there. Don't use them in journeys.

Also fake services that run an endless timer, such as a ticking clock, polling, or a stream built on a repeating `Future.delayed`. A journey fails with `A Timer is still pending even after the widget tree was disposed` when one is left running, even though it makes no network call. Explore doesn't report this, so you only see it when you run the journey.

**Check:** `stacked explore --compact --fixtures Fixtures.<set> -- @FirstViewModel <actions to reach the screen>` ends with `"ok":true` and an empty `networkBlocked`.

## 8. Write the first journey

1. Pick the path through the app that matters most.
2. Write it in `test/behavior/<feature>_journey_test.dart`, following the Journeys section of `SKILL.md`.
3. If several journeys start the same way, put those steps in `test/behavior/steps.dart`.
4. Run `stacked test` until it passes.
5. Run `flutter test` to check the existing suite still passes.

**Check:** `stacked test` and `flutter test` both pass, and `flutter analyze` reports no new issues.

## 9. Make screens drivable as you touch them

Agents can only read public ViewModel getters and fields, and call public ViewModel methods. Look for these patterns in a screen's view and move them into its ViewModel:

| In the view | Move to |
|---|---|
| Reading `controller.text` from a `TextEditingController` on submit | `onChanged: viewModel.setEmail` and a `void setEmail(String value)` method. With `@FormView`, each text, dropdown and date field already becomes a `setX(value)` action. |
| Validation in `onPressed` or in a `validator:` | A ViewModel method that sets error fields, which the view shows |
| A form view's button calling `validateFormFields(viewModel)` and then navigating | A ViewModel `submit()` that calls `validateForm()`, checks `isFormValid` and then navigates. The button calls `viewModel.submit`. Both members come from the form's generated `.form.dart`. The `setX` actions also update the text controllers, so validation sees what the journey typed. |
| A `@FormView` whose ViewModel isn't named `<View>Model`, on a view that doesn't extend `StackedView` | Rename the ViewModel, or make the view `StackedView<TheViewModel>`, so the generator can find it and add the `setX` actions |
| `setState` flags (loading, selected tab, expanded) | ViewModel fields and methods. Use `runBusyFuture` for loading. `IndexTrackingViewModel` already has the `setIndex` action and `currentIndex` state. |
| `Navigator.of(context).push(...)` or `showDialog(context: ...)` | `NavigationService` or `RouterService`, and `DialogService` or `BottomSheetService`, called from the ViewModel |
| Plugin or network calls in a view or ViewModel | A service with a fake |

Before:

```dart
TextField(controller: emailController),
ElevatedButton(
  onPressed: () {
    if (emailController.text.isEmpty) return;
    viewModel.signIn(emailController.text);
  },
  child: const Text('Sign in'),
),
```

After:

```dart
// View
TextField(onChanged: viewModel.setEmail),
if (viewModel.emailError != null) Text(viewModel.emailError!),
ElevatedButton(onPressed: viewModel.submit, child: const Text('Sign in')),

// ViewModel
String _email = '';
String? emailError;
void setEmail(String value) => _email = value;
Future<void> submit() async {
  emailError = _email.isEmpty ? 'Enter your email.' : null;
  rebuildUi();
  if (emailError != null) return;
  await runBusyFuture(_authService.signIn(_email));
}
```

## Things that behave differently in journeys

- **Public getters are read after every step.** Explore and journeys read every public getter to build the state. Keep getters cheap and free of side effects: no requests, analytics, logging, or `!` on values that may be null. A getter that throws shows as `{"\$threw": "..."}` and breaks nothing else. Mark getters agents shouldn't see with `@Hidden()`.
- **`main()` doesn't run.** See step 5.
- **Layout overflows fail journeys.** Journeys render with real fonts at the surface size in `test/harness.dart`. An overflow that only shows a yellow stripe in a debug run fails the journey. Fix the layout.
- **Time is fake.** Delays, timers and animations cost nothing. A journey that waits on a real stream or socket never sees it complete, so fake that service.
- **Network images** get a transparent placeholder.
- **Tabs:** `setIndex` on an `IndexTrackingViewModel` only changes `currentIndex`. Many older apps switch tabs in their own method, such as `handleNavigation(int)`, which also drives a nested navigator. Call that method in journeys. Tabs inside a router v2 `TabsRouter` can't be switched by name yet, so add a ViewModel method that switches them.
- **Nested screens:** a tab's or nested navigator's ViewModel usually shows up in `children` of the focused node, not as the focused node itself. Call its actions as `ChildViewModel.action`. Read its state from `currentNode().children`. `SKILL.md` has an example of an `until` that waits on a child.
- **Public non-data fields** show up in state as `{"\$unsupported": ...}`. Make services private (`_api`) or mark the field `@Hidden()`. Loggers are left out automatically.
- **Two new names** are exported from `package:stacked/stacked.dart`: `ViewModelRegistry` and `StackedFocus`. If the app declares classes with those names, add `hide ViewModelRegistry, StackedFocus` to its stacked imports.

## Done

- `lib/stacked.introspection.dart` is generated and committed.
- `test/harness.dart` boots the app: explore prints the first screen with `"ok":true`.
- Every service the driven screens use that touches the network or a plugin has a fake in a fixture set.
- At least one journey covers the most important path, and `stacked test` passes.
- `flutter test` passes for the whole project, and `flutter analyze` reports no new issues.

After this, follow "Done means" in `AGENTS.md` for every change.

''';

// --------------------------------------------------

// -------- AGENTSMdStk Template Data ----------

const String kAppMobileTemplateAGENTSMdStkPath = 'AGENTS.md.stk';

const String kAppMobileTemplateAGENTSMdStkContent = '''
# Agent guide

This is a Flutter app built with the Stacked framework. Before changing code, read `.claude/skills/stacked/SKILL.md`. It explains the architecture, the CLI and how to verify your work without a device.

If the app has no `test/harness.dart` or no `lib/stacked.introspection.dart` yet, or journeys can't boot it, follow `.claude/skills/stacked/existing-app.md` first.

## Commands

| What | Command |
|---|---|
| Scaffold a screen, service, dialog, sheet or widget (writes stubs to fill in) | `stacked create view <name>` (also `service`, `dialog`, `bottom_sheet`, `widget`) |
| Regenerate locator, router, forms and introspection | `stacked generate` |
| See the app's state, or drive it step by step | `stacked explore --compact -- @HomeViewModel <action> [json] ...` |
| Run journey tests (no device) | `stacked test` |
| Run every test: journeys, unit tests, goldens | `flutter test` |
| Static checks | `flutter analyze` |
| Add these docs and the test harness to an app that doesn't have them | `stacked skills --harness` |

## Where things live

- `lib/app/app.dart`: routes, services, dialogs and bottom sheets (`@StackedApp`)
- `lib/ui/views/<name>/`: a View and its ViewModel
- `lib/services/`: services, the only place for network, storage and platform calls
- `test/behavior/`: journeys, the main verification for every feature. Shared steps go in `test/behavior/steps.dart`.
- `test/fixtures/`: fake services and the named `Fixtures` sets
- `test/harness.dart`: how journeys boot the app. It must set up the locator the way `main()` does.
- `test/viewmodels/`, `test/services/`, `test/goldens/`: unit and golden tests
- `.claude/skills/stacked/`: `SKILL.md` for building and testing, and `existing-app.md` for adding agent testing to an older app
- Generated files (`*.locator.dart`, `*.router.dart`, `*.form.dart`, `lib/stacked.introspection.dart`): never edit them by hand

## Done means

1. `stacked test` passes, and every new or changed screen has a journey covering its main path.
2. Edge cases that matter (errors, empty data, validation) have fixtures and journeys.
3. `flutter test` passes for the whole project. Update goldens on purpose when a screen's look changed, and make sure no test uses a real network service.
4. `flutter analyze` reports no new issues.
5. No empty scaffolded test groups or `skip: true` journey stubs are left behind for the screens you built.

''';

// --------------------------------------------------

// -------- READMEMdStk Template Data ----------

const String kAppMobileTemplateREADMEMdStkPath = 'README.md.stk';

const String kAppMobileTemplateREADMEMdStkContent = '''
# {{packageName}}

{{packageDescription}}

## Golden Tests

Golden tests are already setup for this project. To run the tests and update the golden files, run:

```bash
flutter test --update-goldens
```

The golden test screenshots will be stored under `test/goldens/`.
```
''';

// --------------------------------------------------

// -------- Main Template Data ----------

const String kAppMobileTemplateMainPath = 'lib/main.dart.stk';

const String kAppMobileTemplateMainContent = '''
import 'package:flutter/material.dart';
import 'package:{{packageName}}/{{{relativeBottomSheetFilePath}}}';
import 'package:{{packageName}}/{{{relativeDialogFilePath}}}';
import 'package:{{packageName}}/{{{relativeLocatorFilePath}}}';
import 'package:{{packageName}}/{{{relativeRouterFilePath}}}';
import 'package:stacked_services/stacked_services.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupLocator();
  setupDialogUi();
  setupBottomSheetUi();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: Routes.startupView,
      onGenerateRoute: StackedRouter().onGenerateRoute,
      navigatorKey: StackedService.navigatorKey,
      navigatorObservers: [
        StackedService.routeObserver,
      ],
    );
  }
}

''';

// --------------------------------------------------

// -------- UiHelpers Template Data ----------

const String kAppMobileTemplateUiHelpersPath =
    'lib/ui/common/ui_helpers.dart.stk';

const String kAppMobileTemplateUiHelpersContent = '''
import 'dart:math';

import 'package:flutter/material.dart';

const double _tinySize = 5.0;
const double _smallSize = 10.0;
const double _mediumSize = 25.0;
const double _largeSize = 50.0;
const double _massiveSize = 120.0;

const Widget horizontalSpaceTiny = SizedBox(width: _tinySize);
const Widget horizontalSpaceSmall = SizedBox(width: _smallSize);
const Widget horizontalSpaceMedium = SizedBox(width: _mediumSize);
const Widget horizontalSpaceLarge = SizedBox(width: _largeSize);

const Widget verticalSpaceTiny = SizedBox(height: _tinySize);
const Widget verticalSpaceSmall = SizedBox(height: _smallSize);
const Widget verticalSpaceMedium = SizedBox(height: _mediumSize);
const Widget verticalSpaceLarge = SizedBox(height: _largeSize);
const Widget verticalSpaceMassive = SizedBox(height: _massiveSize);

Widget spacedDivider = const Column(
  children: <Widget>[
    verticalSpaceMedium,
    Divider(color: Colors.blueGrey, height: 5.0),
    verticalSpaceMedium,
  ],
);

Widget verticalSpace(double height) => SizedBox(height: height);

double screenWidth(BuildContext context) => MediaQuery.of(context).size.width;
double screenHeight(BuildContext context) => MediaQuery.of(context).size.height;

double screenHeightFraction(BuildContext context,
        {int dividedBy = 1, double offsetBy = 0, double max = 3000}) =>
    min((screenHeight(context) - offsetBy) / dividedBy, max);

double screenWidthFraction(BuildContext context,
        {int dividedBy = 1, double offsetBy = 0, double max = 3000}) =>
    min((screenWidth(context) - offsetBy) / dividedBy, max);

double halfScreenWidth(BuildContext context) =>
    screenWidthFraction(context, dividedBy: 2);

double thirdScreenWidth(BuildContext context) =>
    screenWidthFraction(context, dividedBy: 3);

double quarterScreenWidth(BuildContext context) =>
    screenWidthFraction(context, dividedBy: 4);

double getResponsiveHorizontalSpaceMedium(BuildContext context) =>
    screenWidthFraction(context, dividedBy: 10);
double getResponsiveSmallFontSize(BuildContext context) =>
    getResponsiveFontSize(context, fontSize: 14, max: 15);

double getResponsiveMediumFontSize(BuildContext context) =>
    getResponsiveFontSize(context, fontSize: 16, max: 17);

double getResponsiveLargeFontSize(BuildContext context) =>
    getResponsiveFontSize(context, fontSize: 21, max: 31);

double getResponsiveExtraLargeFontSize(BuildContext context) =>
    getResponsiveFontSize(context, fontSize: 25);

double getResponsiveMassiveFontSize(BuildContext context) =>
    getResponsiveFontSize(context, fontSize: 30);

double getResponsiveFontSize(BuildContext context,
    {double? fontSize, double? max}) {
  max ??= 100;

  var responsiveSize = min(
      screenWidthFraction(context, dividedBy: 10) * ((fontSize ?? 100) / 100),
      max);
  
  return responsiveSize;
}

''';

// --------------------------------------------------

// -------- AppStrings Template Data ----------

const String kAppMobileTemplateAppStringsPath =
    'lib/ui/common/app_strings.dart.stk';

const String kAppMobileTemplateAppStringsContent = '''
const String ksHomeBottomSheetTitle = 'Build Great Apps!';
const String ksHomeBottomSheetDescription =
    'Stacked is built to help you build better apps. Give us a chance and we\\'ll prove it to you. Check out stacked.filledstacks.com to learn more';

''';

// --------------------------------------------------

// -------- AppColors Template Data ----------

const String kAppMobileTemplateAppColorsPath =
    'lib/ui/common/app_colors.dart.stk';

const String kAppMobileTemplateAppColorsContent = '''
import 'package:flutter/material.dart';

const Color kcPrimaryColor = Color(0xFF9600FF);
const Color kcPrimaryColorDark = Color(0xFF300151);
const Color kcDarkGreyColor = Color(0xFF1A1B1E);
const Color kcMediumGrey = Color(0xFF474A54);
const Color kcLightGrey = Color.fromARGB(255, 187, 187, 187);
const Color kcVeryLightGrey = Color(0xFFE3E3E3);
const Color kcBackgroundColor = kcDarkGreyColor;

''';

// --------------------------------------------------

// -------- NoticeSheetModel Template Data ----------

const String kAppMobileTemplateNoticeSheetModelPath =
    'lib/ui/bottom_sheets/notice/notice_sheet_model.dart.stk';

const String kAppMobileTemplateNoticeSheetModelContent = '''
import 'package:stacked/stacked.dart';

class NoticeSheetModel extends BaseViewModel {}

''';

// --------------------------------------------------

// -------- NoticeSheet Template Data ----------

const String kAppMobileTemplateNoticeSheetPath =
    'lib/ui/bottom_sheets/notice/notice_sheet.dart.stk';

const String kAppMobileTemplateNoticeSheetContent = '''
import 'package:flutter/material.dart';
import 'package:{{packageName}}/ui/common/app_colors.dart';
import 'package:{{packageName}}/ui/common/ui_helpers.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

import 'notice_sheet_model.dart';

class NoticeSheet extends StackedView<NoticeSheetModel> {
  final Function(SheetResponse)? completer;
  final SheetRequest request;
  const NoticeSheet({
    Key? key,
    required this.completer,
    required this.request,
  }) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    NoticeSheetModel viewModel,
    Widget? child,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10),
          topRight: Radius.circular(10),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            request.title!,
            style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w900),
          ),
          verticalSpaceTiny,
          Text(
            request.description!,
            style: const TextStyle(fontSize: 14, color: kcMediumGrey),
            maxLines: 3,
            softWrap: true,
          ),
          verticalSpaceLarge,
        ],
      ),
    );
  }

  @override
  NoticeSheetModel viewModelBuilder(BuildContext context) =>
      NoticeSheetModel();
}

''';

// --------------------------------------------------

// -------- InfoAlertDialogModel Template Data ----------

const String kAppMobileTemplateInfoAlertDialogModelPath =
    'lib/ui/dialogs/info_alert/info_alert_dialog_model.dart.stk';

const String kAppMobileTemplateInfoAlertDialogModelContent = '''
import 'package:stacked/stacked.dart';

class InfoAlertDialogModel extends BaseViewModel {}

''';

// --------------------------------------------------

// -------- InfoAlertDialog Template Data ----------

const String kAppMobileTemplateInfoAlertDialogPath =
    'lib/ui/dialogs/info_alert/info_alert_dialog.dart.stk';

const String kAppMobileTemplateInfoAlertDialogContent = '''
import 'package:flutter/material.dart';
import 'package:{{packageName}}/ui/common/app_colors.dart';
import 'package:{{packageName}}/ui/common/ui_helpers.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

import 'info_alert_dialog_model.dart';

const double _graphicSize = 60;

class InfoAlertDialog extends StackedView<InfoAlertDialogModel> {
  final DialogRequest request;
  final Function(DialogResponse) completer;

  const InfoAlertDialog({
    Key? key,
    required this.request,
    required this.completer,
  }) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    InfoAlertDialogModel viewModel,
    Widget? child,
  ) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      backgroundColor: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        request.title!,
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w900),
                      ),
                      verticalSpaceTiny,
                      Text(
                        request.description!,
                        style:
                            const TextStyle(fontSize: 14, color: kcMediumGrey),
                        maxLines: 3,
                        softWrap: true,
                      ),
                    ],
                  ),
                ),
                Container(
                  width: _graphicSize,
                  height: _graphicSize,
                  decoration: const BoxDecoration(
                    color: Color(0xffF6E7B0),
                    borderRadius: BorderRadius.all(
                      Radius.circular(_graphicSize / 2),
                    ),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    '⭐️',
                    style: TextStyle(fontSize: 30),
                  ),
                )
              ],
            ),
            verticalSpaceMedium,
            GestureDetector(
              onTap: () => completer(DialogResponse(
                confirmed: true,
              )),
              child: Container(
                height: 50,
                width: double.infinity,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  'Got it',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  @override
  InfoAlertDialogModel viewModelBuilder(BuildContext context) =>
      InfoAlertDialogModel();
}

''';

// --------------------------------------------------

// -------- HomeViewV1 Template Data ----------

const String kAppMobileTemplateHomeViewV1Path =
    'lib/ui/views/home/home_view_v1.dart.stk';

const String kAppMobileTemplateHomeViewV1Content = '''
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:{{packageName}}/ui/common/app_colors.dart';
import 'package:{{packageName}}/ui/common/ui_helpers.dart';

import 'home_viewmodel.dart';

class HomeView extends StatelessWidget {
  const HomeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<HomeViewModel>.reactive(
      viewModelBuilder: () => HomeViewModel(),
      builder: (context, model, child) => Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25.0),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  verticalSpaceLarge,
                  Column(
                    children: [
                      const Text(
                        'Hello, STACKED!',
                        style: TextStyle(
                          fontSize: 35,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      verticalSpaceMedium,
                      MaterialButton(
                        color: Colors.black,
                        onPressed: model.incrementCounter,
                        child: Text(
                          model.counterLabel,
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      MaterialButton(
                        color: kcDarkGreyColor,
                        child: const Text(
                          'Show Dialog',
                          style: TextStyle(
                            color: Colors.white,
                          ),
                        ),
                        onPressed: model.showDialog,
                      ),
                      MaterialButton(
                        color: kcDarkGreyColor,
                        child: const Text(
                          'Show Bottom Sheet',
                          style: TextStyle(
                            color: Colors.white,
                          ),
                        ),
                        onPressed: model.showBottomSheet,
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
''';

// --------------------------------------------------

// -------- HomeView Template Data ----------

const String kAppMobileTemplateHomeViewPath =
    'lib/ui/views/home/home_view.dart.stk';

const String kAppMobileTemplateHomeViewContent = '''
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:{{packageName}}/ui/common/app_colors.dart';
import 'package:{{packageName}}/ui/common/ui_helpers.dart';

import 'home_viewmodel.dart';

class HomeView extends StackedView<HomeViewModel> {
  const HomeView({Key? key}) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    HomeViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                verticalSpaceLarge,
                Column(
                  children: [
                    const Text(
                      'Hello, STACKED!',
                      style: TextStyle(
                        fontSize: 35,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    verticalSpaceMedium,
                    MaterialButton(
                      color: Colors.black,
                      onPressed: viewModel.incrementCounter,
                      child: Text(
                        viewModel.counterLabel,
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    MaterialButton(
                      color: kcDarkGreyColor,
                      onPressed: viewModel.showDialog,
                      child: const Text(
                        'Show Dialog',
                        style: TextStyle(
                          color: Colors.white,
                        ),
                      ),
                    ),
                    MaterialButton(
                      color: kcDarkGreyColor,
                      onPressed: viewModel.showBottomSheet,
                      child: const Text(
                        'Show Bottom Sheet',
                        style: TextStyle(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  HomeViewModel viewModelBuilder(
    BuildContext context,
  ) => HomeViewModel();
}

''';

// --------------------------------------------------

// -------- HomeViewmodel Template Data ----------

const String kAppMobileTemplateHomeViewmodelPath =
    'lib/ui/views/home/home_viewmodel.dart.stk';

const String kAppMobileTemplateHomeViewmodelContent = '''
import 'package:{{packageName}}/{{{relativeBottomSheetFilePath}}}';
import 'package:{{packageName}}/{{{relativeDialogFilePath}}}';
import 'package:{{packageName}}/{{{relativeLocatorFilePath}}}';
import 'package:{{packageName}}/ui/common/app_strings.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

class HomeViewModel extends BaseViewModel {
  final _dialogService = locator<DialogService>();
  final _bottomSheetService = locator<BottomSheetService>();

  String get counterLabel => 'Counter is: \$_counter';

  int _counter = 0;

  void incrementCounter() {
    _counter++;
    rebuildUi();
  }

  void showDialog() {
    _dialogService.showCustomDialog(
      variant: DialogType.infoAlert,
      title: 'Stacked Rocks!',
      description: 'Give stacked \$_counter stars on Github',
    );
  }

  void showBottomSheet() {
    _bottomSheetService.showCustomSheet(
      variant: BottomSheetType.notice,
      title: ksHomeBottomSheetTitle,
      description: ksHomeBottomSheetDescription,
    );
  }
}

''';

// --------------------------------------------------

// -------- StartupViewmodel Template Data ----------

const String kAppMobileTemplateStartupViewmodelPath =
    'lib/ui/views/startup/startup_viewmodel.dart.stk';

const String kAppMobileTemplateStartupViewmodelContent = '''
import 'package:stacked/stacked.dart';
import 'package:{{packageName}}/{{{relativeLocatorFilePath}}}';
import 'package:{{packageName}}/{{{relativeRouterFilePath}}}';
import 'package:stacked_services/stacked_services.dart';

class StartupViewModel extends BaseViewModel {
  final _navigationService = locator<NavigationService>();

  // Place anything here that needs to happen before we get into the application
  Future runStartupLogic() async {
    await Future.delayed(const Duration(seconds: 3));

    // This is where you can make decisions on where your app should navigate when
    // you have custom startup logic

    _navigationService.replaceWithHomeView();
  }
}

''';

// --------------------------------------------------

// -------- StartupViewV1 Template Data ----------

const String kAppMobileTemplateStartupViewV1Path =
    'lib/ui/views/startup/startup_view_v1.dart.stk';

const String kAppMobileTemplateStartupViewV1Content = '''
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:stacked/stacked.dart';
import 'package:{{packageName}}/ui/common/ui_helpers.dart';

import 'startup_viewmodel.dart';

class StartupView extends StatelessWidget {
  const StartupView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<StartupViewModel>.reactive(
      builder: (context, model, child) => Scaffold(
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'STACKED',
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Text(
                    'Loading ...',
                    style: TextStyle(
                      fontSize: 16,
                    ),
                  ),
                  horizontalSpaceSmall,
                  SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      color: Colors.black,
                      strokeWidth: 6,
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
      onModelReady: (model) => SchedulerBinding.instance
          .addPostFrameCallback((timeStamp) => model.runStartupLogic()),
      viewModelBuilder: () => StartupViewModel(),
    );
  }
}
''';

// --------------------------------------------------

// -------- StartupView Template Data ----------

const String kAppMobileTemplateStartupViewPath =
    'lib/ui/views/startup/startup_view.dart.stk';

const String kAppMobileTemplateStartupViewContent = '''
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:stacked/stacked.dart';
import 'package:{{packageName}}/ui/common/ui_helpers.dart';

import 'startup_viewmodel.dart';

class StartupView extends StackedView<StartupViewModel> {
  const StartupView({Key? key}) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    StartupViewModel viewModel,
    Widget? child,
  ) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'STACKED',
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.w900),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Loading ...', style: TextStyle(fontSize: 16)),
                horizontalSpaceSmall,
                SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    color: Colors.black,
                    strokeWidth: 6,
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  StartupViewModel viewModelBuilder(
    BuildContext context,
  ) => StartupViewModel();

  @override
  void onViewModelReady(StartupViewModel viewModel) => SchedulerBinding.instance
      .addPostFrameCallback((timeStamp) => viewModel.runStartupLogic());
}

''';

// --------------------------------------------------

// -------- App Template Data ----------

const String kAppMobileTemplateAppPath = 'lib/app/app.dart.stk';

const String kAppMobileTemplateAppContent = '''
import 'package:{{packageName}}/{{{bottomSheetsPath}}}/notice/notice_sheet.dart';
import 'package:{{packageName}}/{{{dialogsPath}}}/info_alert/info_alert_dialog.dart';
import 'package:{{packageName}}/{{{viewImportPath}}}/home/home_view.dart';
import 'package:{{packageName}}/{{{viewImportPath}}}/startup/startup_view.dart';
import 'package:stacked/stacked_annotations.dart';
import 'package:stacked_services/stacked_services.dart';
// @stacked-import

@StackedApp(
  routes: [
    MaterialRoute(page: HomeView),
    MaterialRoute(page: StartupView),
    // @stacked-route
  ],
  dependencies: [
    LazySingleton(classType: BottomSheetService),
    LazySingleton(classType: DialogService),
    LazySingleton(classType: NavigationService),
    // @stacked-service
  ],
  bottomsheets: [
    StackedBottomsheet(classType: NoticeSheet),
    // @stacked-bottom-sheet
  ],
  dialogs: [
    StackedDialog(classType: InfoAlertDialog),
    // @stacked-dialog
  ],
)
class App {}

''';

// --------------------------------------------------

// -------- PubspecYamlStk Template Data ----------

const String kAppMobileTemplatePubspecYamlStkPath = 'pubspec.yaml.stk';

const String kAppMobileTemplatePubspecYamlStkContent = '''
name: {{packageName}}
description: {{packageDescription}}
publish_to: 'none'
version: 0.1.0

environment:
  sdk: '>=3.0.3 <4.0.0'

dependencies:
  flutter:
    sdk: flutter
  stacked: ^3.6.0-beta.1
  stacked_services: ^1.7.0-beta.1

dev_dependencies:
  build_runner: ^2.4.5
  flutter_test:
    sdk: flutter
  flutter_lints: ^2.0.0
  mockito: ^5.4.1
  stacked_generator: ^2.1.0-beta.1
  golden_toolkit: ^0.15.0
  stacked_test: ^0.1.0-beta.1

flutter:
  uses-material-design: true

''';

// --------------------------------------------------

// -------- SettingsJsonStk Template Data ----------

const String kAppMobileTemplateSettingsJsonStkPath =
    '.vscode/settings.json.stk';

const String kAppMobileTemplateSettingsJsonStkContent = '''
{
    "explorer.fileNesting.enabled": true,
    "explorer.fileNesting.patterns": {
        "*.dart": "\${capture}.mobile.dart, \${capture}.tablet.dart, \${capture}.desktop.dart, \${capture}.form.dart, \${capture}.g.dart, \${capture}.freezed.dart, \${capture}.logger.dart, \${capture}.locator.dart, \${capture}.router.dart, \${capture}.dialogs.dart, \${capture}.bottomsheets.dart"
    }
}

''';

// --------------------------------------------------

// -------- GenericModelTest Template Data ----------

const String kWidgetEmptyTemplateGenericModelTestPath =
    'test/widget_models/generic_model_test.dart.stk';

const String kWidgetEmptyTemplateGenericModelTestContent = '''
import 'package:flutter_test/flutter_test.dart';
import 'package:{{packageName}}/{{{relativeLocatorFilePath}}}';

import '{{{widgetTestHelpersImport}}}';

void main() {
  group('{{widgetModelName}} Tests -', () {
    setUp(() => registerServices());
    tearDown(() => locator.reset());
  });
}

''';

// --------------------------------------------------

// -------- GenericUseModel Template Data ----------

const String kWidgetEmptyTemplateGenericUseModelPath =
    'lib/ui/widgets/common/generic/generic_use_model.dart.stk';

const String kWidgetEmptyTemplateGenericUseModelContent = '''
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import '{{widgetModelFileName}}';

class {{widgetName}} extends StackedView<{{widgetModelName}}> {
  const {{widgetName}}({super.key});

  @override
  Widget builder(
    BuildContext context,
    {{widgetModelName}} viewModel,
    Widget? child,
  ) {
    return const SizedBox.shrink();
  }

  @override
  {{widgetModelName}} viewModelBuilder(
    BuildContext context,
  ) => {{widgetModelName}}();
}
''';

// --------------------------------------------------

// -------- Generic Template Data ----------

const String kWidgetEmptyTemplateGenericPath =
    'lib/ui/widgets/common/generic/generic.dart.stk';

const String kWidgetEmptyTemplateGenericContent = '''
import 'package:flutter/material.dart';

class {{widgetName}} extends StatelessWidget {
  const {{widgetName}}({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox.shrink();
  }
}

''';

// --------------------------------------------------

// -------- GenericModel Template Data ----------

const String kWidgetEmptyTemplateGenericModelPath =
    'lib/ui/widgets/common/generic/generic_model.dart.stk';

const String kWidgetEmptyTemplateGenericModelContent = '''
import 'package:stacked/stacked.dart';

class {{widgetModelName}} extends BaseViewModel {}
''';

// --------------------------------------------------

// -------- GenericDialogModelTest Template Data ----------

const String kDialogEmptyTemplateGenericDialogModelTestPath =
    'test/viewmodels/generic_dialog_model_test.dart.stk';

const String kDialogEmptyTemplateGenericDialogModelTestContent = '''
import 'package:flutter_test/flutter_test.dart';
import 'package:{{packageName}}/{{{relativeLocatorFilePath}}}';

import '{{{viewTestHelpersImport}}}';

void main() {
  group('{{dialogModelName}} Tests -', () {
    setUp(() => registerServices());
    tearDown(() => locator.reset());
  });
}

''';

// --------------------------------------------------

// -------- GenericDialogModel Template Data ----------

const String kDialogEmptyTemplateGenericDialogModelPath =
    'lib/ui/dialogs/generic/generic_dialog_model.dart.stk';

const String kDialogEmptyTemplateGenericDialogModelContent = '''
import 'package:stacked/stacked.dart';

class {{dialogModelName}} extends BaseViewModel {}

''';

// --------------------------------------------------

// -------- GenericDialogUseModel Template Data ----------

const String kDialogEmptyTemplateGenericDialogUseModelPath =
    'lib/ui/dialogs/generic/generic_dialog_use_model.dart.stk';

const String kDialogEmptyTemplateGenericDialogUseModelContent = '''
import 'package:flutter/material.dart';
import 'package:{{packageName}}/ui/common/app_colors.dart';
import 'package:{{packageName}}/ui/common/ui_helpers.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

import '{{dialogModelFilename}}';

const double _graphicSize = 60;

class {{dialogName}} extends StackedView<{{dialogModelName}}> {
  final DialogRequest request;
  final Function(DialogResponse) completer;

  const {{dialogName}}({
    Key? key,
    required this.request,
    required this.completer,
  }) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    {{dialogModelName}} viewModel,
    Widget? child,
  ) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      backgroundColor: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        request.title ?? 'Hello Stacked Dialog!!',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      if (request.description != null) ...[
                        verticalSpaceTiny,
                        Text(
                          request.description!,
                          style: const TextStyle(
                            fontSize: 14,
                            color: kcMediumGrey,
                          ),
                          maxLines: 3,
                          softWrap: true,
                        ),
                      ],
                    ],
                  ),
                ),
                Container(
                  width: _graphicSize,
                  height: _graphicSize,
                  decoration: const BoxDecoration(
                    color: Color(0xFFF6E7B0),
                    borderRadius: BorderRadius.all(
                      Radius.circular(_graphicSize / 2),
                    ),
                  ),
                  alignment: Alignment.center,
                  child: const Text('⭐️', style: TextStyle(fontSize: 30)),
                )
              ],
            ),
            verticalSpaceMedium,
            GestureDetector(
              onTap: () => completer(DialogResponse(confirmed: true)),
              child: Container(
                height: 50,
                width: double.infinity,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  'Got it',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  {{dialogModelName}} viewModelBuilder(BuildContext context) =>
      {{dialogModelName}}();
}

''';

// --------------------------------------------------

// -------- GenericDialog Template Data ----------

const String kDialogEmptyTemplateGenericDialogPath =
    'lib/ui/dialogs/generic/generic_dialog.dart.stk';

const String kDialogEmptyTemplateGenericDialogContent = '''
import 'package:flutter/material.dart';
import 'package:{{packageName}}/ui/common/app_colors.dart';
import 'package:{{packageName}}/ui/common/ui_helpers.dart';
import 'package:stacked_services/stacked_services.dart';

const double _graphicSize = 60;

class {{dialogName}} extends StatelessWidget {
  final DialogRequest request;
  final Function(DialogResponse) completer;

  const {{dialogName}}({
    Key? key,
    required this.request,
    required this.completer,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      backgroundColor: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        request.title ?? 'Hello Stacked Dialog!!',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      if (request.description != null) ...[
                        verticalSpaceTiny,
                        Text(
                          request.description!,
                          style: const TextStyle(
                            fontSize: 14,
                            color: kcMediumGrey,
                          ),
                          maxLines: 3,
                          softWrap: true,
                        ),
                      ],
                    ],
                  ),
                ),
                Container(
                  width: _graphicSize,
                  height: _graphicSize,
                  decoration: const BoxDecoration(
                    color: Color(0xFFF6E7B0),
                    borderRadius: BorderRadius.all(
                      Radius.circular(_graphicSize / 2),
                    ),
                  ),
                  alignment: Alignment.center,
                  child: const Text('⭐️', style: TextStyle(fontSize: 30)),
                )
              ],
            ),
            verticalSpaceMedium,
            GestureDetector(
              onTap: () => completer(DialogResponse(confirmed: true)),
              child: Container(
                height: 50,
                width: double.infinity,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  'Got it',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

''';

// --------------------------------------------------

// -------- GenericJourneyTest Template Data ----------

const String kViewEmptyTemplateGenericJourneyTestPath =
    'test/behavior/generic_journey_test.dart.stk';

const String kViewEmptyTemplateGenericJourneyTestContent = '''
import '../harness.dart';

void main() {
  journey('user opens {{viewName}}: describe what they do and see', () async {
    // Reach {{viewName}} from the start screen, then drive it:
    // await precondition('{{viewModelName}}');
    // await act('someAction', until: (n) => ...);
  }, skip: true);
}

''';

// --------------------------------------------------

// -------- GenericViewmodelTest Template Data ----------

const String kViewEmptyTemplateGenericViewmodelTestPath =
    'test/viewmodels/generic_viewmodel_test.dart.stk';

const String kViewEmptyTemplateGenericViewmodelTestContent = '''
import 'package:flutter_test/flutter_test.dart';
import 'package:{{packageName}}/{{{relativeLocatorFilePath}}}';

import '{{{viewTestHelpersImport}}}';

void main() {
  group('{{viewModelName}} Tests -', () {
    setUp(() => registerServices());
    tearDown(() => locator.reset());
  });
}

''';

// --------------------------------------------------

// -------- GenericViewmodel Template Data ----------

const String kViewEmptyTemplateGenericViewmodelPath =
    'lib/ui/views/generic/generic_viewmodel.dart.stk';

const String kViewEmptyTemplateGenericViewmodelContent = '''
import 'package:stacked/stacked.dart';

class {{viewModelName}} extends BaseViewModel {}
''';

// --------------------------------------------------

// -------- GenericView Template Data ----------

const String kViewEmptyTemplateGenericViewPath =
    'lib/ui/views/generic/generic_view.dart.stk';

const String kViewEmptyTemplateGenericViewContent = '''
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import '{{viewModelFileName}}';

class {{viewName}} extends StackedView<{{viewModelName}}> {
  const {{viewName}}({Key? key}) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    {{viewModelName}} viewModel,
    Widget? child,
  ) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: Container(
        padding: const EdgeInsets.only(left: 25.0, right: 25.0),
        child: const Center(child: Text("{{viewName}}")),
      ),
    );
  }

  @override
  {{viewModelName}} viewModelBuilder(
    BuildContext context,
  ) => {{viewModelName}}();
}
''';

// --------------------------------------------------

// -------- GenericViewV1 Template Data ----------

const String kViewEmptyTemplateGenericViewV1Path =
    'lib/ui/views/generic/generic_view_v1.dart.stk';

const String kViewEmptyTemplateGenericViewV1Content = '''
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import '{{viewModelFileName}}';

class {{viewName}} extends StatelessWidget {
  const {{viewName}}({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<{{viewModelName}}>.reactive(
      viewModelBuilder: () => {{viewModelName}}(),
      builder: (context, model, child) => Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        body: Container(
          padding: const EdgeInsets.only(left: 25.0, right: 25.0),
        ),
      ),
    );
  }
}
''';

// --------------------------------------------------

// -------- GenericViewmodelTest Template Data ----------

const String kViewWebTemplateGenericViewmodelTestPath =
    'test/viewmodels/generic_viewmodel_test.dart.stk';

const String kViewWebTemplateGenericViewmodelTestContent = '''
import 'package:flutter_test/flutter_test.dart';
import 'package:{{packageName}}/{{{relativeLocatorFilePath}}}';

import '{{{viewTestHelpersImport}}}';

void main() {
  group('{{viewModelName}} Tests -', () {
    setUp(() => registerServices());
    tearDown(() => locator.reset());
  });
}

''';

// --------------------------------------------------

// -------- GenericViewmodel Template Data ----------

const String kViewWebTemplateGenericViewmodelPath =
    'lib/ui/views/generic/generic_viewmodel.dart.stk';

const String kViewWebTemplateGenericViewmodelContent = '''
import 'package:stacked/stacked.dart';

class {{viewModelName}} extends BaseViewModel {
}
''';

// --------------------------------------------------

// -------- GenericViewMobile Template Data ----------

const String kViewWebTemplateGenericViewMobilePath =
    'lib/ui/views/generic/generic_view.mobile.dart.stk';

const String kViewWebTemplateGenericViewMobileContent = '''
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import '{{viewModelFileName}}';

class {{viewName}}Mobile extends ViewModelWidget<{{viewModelName}}> {
  const {{viewName}}Mobile({super.key});

  @override
  Widget build(BuildContext context, {{viewModelName}} viewModel) {
    return const Scaffold(
      body: Center(
        child: Text(
          'Hello, MOBILE UI - {{viewName}}!',
          style: TextStyle(
            fontSize: 35,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
    );
  }
}

''';

// --------------------------------------------------

// -------- GenericViewTablet Template Data ----------

const String kViewWebTemplateGenericViewTabletPath =
    'lib/ui/views/generic/generic_view.tablet.dart.stk';

const String kViewWebTemplateGenericViewTabletContent = '''
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import '{{viewModelFileName}}';

class {{viewName}}Tablet extends ViewModelWidget<{{viewModelName}}> {
  const {{viewName}}Tablet({super.key});

  @override
  Widget build(BuildContext context, {{viewModelName}} viewModel) {
    return const Scaffold(
      body: Center(
        child: Text(
          'Hello, TABLET UI - {{viewName}}!',
          style: TextStyle(
            fontSize: 35,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
    );
  }
}

''';

// --------------------------------------------------

// -------- GenericView Template Data ----------

const String kViewWebTemplateGenericViewPath =
    'lib/ui/views/generic/generic_view.dart.stk';

const String kViewWebTemplateGenericViewContent = '''
import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:stacked/stacked.dart';

import '{{viewFileNameWithoutExtension}}.desktop.dart';
import '{{viewFileNameWithoutExtension}}.tablet.dart';
import '{{viewFileNameWithoutExtension}}.mobile.dart';
import '{{viewModelFileName}}';

class {{viewName}} extends StackedView<{{viewModelName}}> {
  const {{viewName}}({super.key});

  @override
  Widget builder(
    BuildContext context,
    {{viewModelName}}  viewModel,
    Widget? child,
  ) {
    return ScreenTypeLayout.builder(
      mobile: (_) => const {{viewName}}Mobile(),
      tablet: (_) => const {{viewName}}Tablet(),
      desktop: (_) => const {{viewName}}Desktop(),
    );
  }

  @override
  {{viewModelName}} viewModelBuilder(
    BuildContext context,
  ) =>
  {{viewModelName}}();
}

''';

// --------------------------------------------------

// -------- GenericViewDesktop Template Data ----------

const String kViewWebTemplateGenericViewDesktopPath =
    'lib/ui/views/generic/generic_view.desktop.dart.stk';

const String kViewWebTemplateGenericViewDesktopContent = '''
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import '{{viewModelFileName}}';

class {{viewName}}Desktop extends ViewModelWidget<{{viewModelName}}> {
  const {{viewName}}Desktop({super.key});

  @override
  Widget build(BuildContext context, {{viewModelName}} viewModel) {
    return const Scaffold(
      body: Center(
        child: Text(
          'Hello, DESKTOP UI - {{viewName}}!',
          style: TextStyle(
            fontSize: 35,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
    );
  }
}

''';

// --------------------------------------------------

// -------- GenericServiceFixture Template Data ----------

const String kServiceEmptyTemplateGenericServiceFixturePath =
    'test/fixtures/generic_service_fixture.dart.stk';

const String kServiceEmptyTemplateGenericServiceFixtureContent = '''
import 'package:{{packageName}}/services/{{serviceFilename}}';

/// Journey fixture for {{serviceName}}. Implement only what your journeys use;
/// anything else throws when called.
class Fake{{serviceName}} implements {{serviceName}} {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

''';

// --------------------------------------------------

// -------- GenericServiceTest Template Data ----------

const String kServiceEmptyTemplateGenericServiceTestPath =
    'test/services/generic_service_test.dart.stk';

const String kServiceEmptyTemplateGenericServiceTestContent = '''
import 'package:flutter_test/flutter_test.dart';
import 'package:{{packageName}}/{{{relativeLocatorFilePath}}}';

import '{{{serviceTestHelpersImport}}}';

void main() {
  group('{{serviceName}}Test -', () {
    setUp(() => {{registerMocksFunction}}());
    tearDown(() => {{locatorName}}.reset());
  });
}

''';

// --------------------------------------------------

// -------- GenericService Template Data ----------

const String kServiceEmptyTemplateGenericServicePath =
    'lib/services/generic_service.dart.stk';

const String kServiceEmptyTemplateGenericServiceContent = '''
class {{serviceName}} {

}
''';

// --------------------------------------------------

// -------- GenericSheetModelTest Template Data ----------

const String kBottomSheetEmptyTemplateGenericSheetModelTestPath =
    'test/viewmodels/generic_sheet_model_test.dart.stk';

const String kBottomSheetEmptyTemplateGenericSheetModelTestContent = '''
import 'package:flutter_test/flutter_test.dart';
import 'package:{{packageName}}/{{{relativeLocatorFilePath}}}';

import '{{{viewTestHelpersImport}}}';

void main() {
  group('{{sheetModelName}} Tests -', () {
    setUp(() => registerServices());
    tearDown(() => locator.reset());
  });
}

''';

// --------------------------------------------------

// -------- GenericSheetModel Template Data ----------

const String kBottomSheetEmptyTemplateGenericSheetModelPath =
    'lib/ui/bottom_sheets/generic/generic_sheet_model.dart.stk';

const String kBottomSheetEmptyTemplateGenericSheetModelContent = '''
import 'package:stacked/stacked.dart';

class {{sheetModelName}} extends BaseViewModel {}

''';

// --------------------------------------------------

// -------- GenericSheetUseModel Template Data ----------

const String kBottomSheetEmptyTemplateGenericSheetUseModelPath =
    'lib/ui/bottom_sheets/generic/generic_sheet_use_model.dart.stk';

const String kBottomSheetEmptyTemplateGenericSheetUseModelContent = '''
import 'package:flutter/material.dart';
import 'package:{{packageName}}/ui/common/app_colors.dart';
import 'package:{{packageName}}/ui/common/ui_helpers.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

import '{{sheetModelFilename}}';

class {{sheetName}} extends StackedView<{{sheetModelName}}> {
  final Function(SheetResponse response)? completer;
  final SheetRequest request;
  const {{sheetName}}({
    Key? key,
    required this.completer,
    required this.request,
  }) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    {{sheetModelName}} viewModel,
    Widget? child,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10),
          topRight: Radius.circular(10),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            request.title ?? 'Hello Stacked Sheet!!',
            style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w900),
          ),
          if (request.description != null) ...[
            verticalSpaceTiny,
            Text(
              request.description!,
              style: const TextStyle(fontSize: 14, color: kcMediumGrey),
              maxLines: 3,
              softWrap: true,
            ),
          ],
          verticalSpaceLarge,
        ],
      ),
    );
  }

  @override
  {{sheetModelName}} viewModelBuilder(BuildContext context) =>
      {{sheetModelName}}();
}

''';

// --------------------------------------------------

// -------- GenericSheet Template Data ----------

const String kBottomSheetEmptyTemplateGenericSheetPath =
    'lib/ui/bottom_sheets/generic/generic_sheet.dart.stk';

const String kBottomSheetEmptyTemplateGenericSheetContent = '''
import 'package:flutter/material.dart';
import 'package:{{packageName}}/ui/common/app_colors.dart';
import 'package:{{packageName}}/ui/common/ui_helpers.dart';
import 'package:stacked_services/stacked_services.dart';

class {{sheetName}} extends StatelessWidget {
  final Function(SheetResponse response)? completer;
  final SheetRequest request;
  const {{sheetName}}({
    Key? key,
    required this.completer,
    required this.request,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10),
          topRight: Radius.circular(10),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            request.title ?? 'Hello Stacked Sheet!!',
            style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w900),
          ),
          if (request.description != null) ...[
            verticalSpaceTiny,
            Text(
              request.description!,
              style: const TextStyle(fontSize: 14, color: kcMediumGrey),
              maxLines: 3,
              softWrap: true,
            ),
          ],
          verticalSpaceLarge,
        ],
      ),
    );
  }
}

''';

// --------------------------------------------------
