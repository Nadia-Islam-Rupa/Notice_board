import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:notice_board/app/router/pages.dart';
import 'package:notice_board/features/notices/presentation/screens/notices_screen.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_router.g.dart';

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

/// Application router configuration (single-screen Notice 101 app).
@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  return GoRouter(
    initialLocation: PAGES.notices.screenPath,
    debugLogDiagnostics: true,
    navigatorKey: rootNavigatorKey,
    routes: [
      GoRoute(
        path: PAGES.notices.screenPath,
        name: PAGES.notices.screenName,
        builder: (context, state) => const NoticesScreen(),
      ),
    ],
  );
}
