import 'package:contact_bloc_go_router/models/contact.dart';
import 'package:contact_bloc_go_router/screens/contacts_screen.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';

import '../screens/contact_detail_screen.dart';
import '../screens/search_screen.dart';
import '../widgets/scaffold_with_nav_bar.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();
final contactNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'contacts');
final searchNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'search');

final router =
    GoRouter(navigatorKey: rootNavigatorKey, initialLocation: '/', routes: [
  StatefulShellRoute.indexedStack(
    builder: (context, state, navigationShell) {
      return ScaffoldWithNavBar(navigationShell: navigationShell);
    },
    branches: [
      StatefulShellBranch(
        navigatorKey: contactNavigatorKey,
        routes: [
          GoRoute(
            path: '/',
            builder: (context, state) => ContactsScreen(),
            routes: [
              GoRoute(
                  path: 'details/:id',
                  builder: (context, state) {
                    final id = state.pathParameters['id']!;
                    Contact contact;
                    return ContactDetailScreen(contactId: id);
                  }),
            ],
          ),
        ],
      ),
      StatefulShellBranch(navigatorKey: searchNavigatorKey, routes: [
        GoRoute(
          path: '/search',
          builder: (context, state) => SearchScreen(),
        ),
      ])
    ],
  ),
]);
