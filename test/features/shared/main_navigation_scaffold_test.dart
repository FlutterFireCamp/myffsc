import 'package:bloc_test/bloc_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sizer/sizer.dart';

import 'package:myffsc/core/core.dart';
import 'package:myffsc/features/auth/domain/entities/user_entity.dart';
import 'package:myffsc/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:myffsc/features/auth/presentation/bloc/auth_event.dart';
import 'package:myffsc/features/auth/presentation/bloc/auth_state.dart';
import 'package:myffsc/features/forms/presentation/widgets/action_button.dart';
import 'package:myffsc/features/forms/presentation/widgets/expandable_fab.dart';
import 'package:myffsc/features/podium/domain/entities/podium_user_entity.dart';
import 'package:myffsc/features/podium/presentation/bloc/podium_bloc.dart';
import 'package:myffsc/features/podium/presentation/bloc/podium_event.dart';
import 'package:myffsc/features/podium/presentation/bloc/podium_state.dart';
import 'package:myffsc/features/podium/presentation/pages/podium_page.dart';
import 'package:myffsc/features/podium/presentation/widgets/current_user_rank_card.dart';
import 'package:myffsc/features/shared/presentation/pages/main_navigation_scaffold.dart';

class MockAuthBloc extends MockBloc<AuthEvent, AuthState> implements AuthBloc {}

class MockPodiumBloc extends MockBloc<PodiumEvent, PodiumState>
    implements PodiumBloc {}

class MockCampConfigService extends Mock implements CampConfigService {}

const user = UserEntity(
  id: 'me',
  name: 'Alpha',
  email: 'alpha@example.com',
  role: 'student',
  level: 1,
  status: 'accepted',
  totalPoints: 120,
);

const leaderboard = LeaderboardData(
  topUsers: [
    PodiumUserEntity(id: 'a', name: 'A', totalPoints: 300, level: 2, rank: 1),
  ],
  totalParticipants: 40,
  currentUserRank: 12,
);

void main() {
  late MockAuthBloc authBloc;
  late MockPodiumBloc podiumBloc;
  late MockCampConfigService campConfig;

  setUp(() {
    authBloc = MockAuthBloc();
    podiumBloc = MockPodiumBloc();
    campConfig = MockCampConfigService();
    when(() => authBloc.state).thenReturn(const AuthenticatedState(user));
    when(
      () => podiumBloc.state,
    ).thenReturn(const PodiumLoadedState(data: leaderboard));
    sl.registerSingleton<CampConfigService>(campConfig);
  });

  tearDown(() => sl.reset());

  Future<void> pumpApp(
    WidgetTester tester, {
    required String location,
    required bool campEnded,
    List<String> branchPaths = const [
      '/home',
      '/tests',
      '/programs',
      '/news',
      '/podium',
    ],
  }) async {
    tester.view.physicalSize = const Size(720, 1600);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);

    when(() => campConfig.isCampEnded).thenReturn(campEnded);
    when(
      () => campConfig.isCampEndedStream,
    ).thenAnswer((_) => const Stream<bool>.empty());

    final router = GoRouter(
      initialLocation: location,
      routes: [
        StatefulShellRoute.indexedStack(
          builder: (_, _, shell) =>
              MainNavigationScaffold(navigationShell: shell),
          branches: [
            for (final path in branchPaths)
              StatefulShellBranch(
                routes: [
                  GoRoute(
                    name: path == '/podium' ? RouteNames.podium : path,
                    path: path,
                    builder: (_, _) => path == '/podium'
                        ? const PodiumPage()
                        : const SizedBox.expand(),
                  ),
                ],
              ),
          ],
        ),
      ],
    );

    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider<AuthBloc>.value(value: authBloc),
          BlocProvider<PodiumBloc>.value(value: podiumBloc),
        ],
        child: Sizer(
          builder: (_, _, _) => MaterialApp.router(routerConfig: router),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  for (final campEnded in [false, true]) {
    final camp = campEnded ? 'terminé' : 'actif';

    testWidgets('Podium, camp $camp : carte visible, aucun FAB', (
      tester,
    ) async {
      await pumpApp(tester, location: '/podium', campEnded: campEnded);

      expect(find.byType(CurrentUserRankCard), findsOneWidget);
      expect(find.text('120 pts'), findsOneWidget);
      expect(find.byType(FloatingActionButton), findsNothing);
    });
  }

  testWidgets('Podium remains without a FAB when branch order changes', (
    tester,
  ) async {
    await pumpApp(
      tester,
      location: '/podium',
      campEnded: false,
      branchPaths: ['/podium', '/home', '/tests', '/programs', '/news'],
    );

    expect(find.byType(FloatingActionButton), findsNothing);
  });

  testWidgets('Accueil, camp actif : le FAB se déploie', (tester) async {
    await pumpApp(tester, location: '/home', campEnded: false);

    expect(find.byType(ExpandableFab), findsOneWidget);
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
    expect(find.byType(ActionButton).hitTestable(), findsNWidgets(4));
  });

  testWidgets('Accueil, camp terminé : FAB de certificat', (tester) async {
    await pumpApp(tester, location: '/home', campEnded: true);

    expect(find.byTooltip('Portail de vérification'), findsOneWidget);
  });
}
