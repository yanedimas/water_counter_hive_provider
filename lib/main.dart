import 'package:contact_bloc_go_router/bloc/contact_bloc.dart';
import 'package:contact_bloc_go_router/router/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ContactBloc(),
      child: MaterialApp.router(
        routerConfig: router,
      ),
    );
  }
}
