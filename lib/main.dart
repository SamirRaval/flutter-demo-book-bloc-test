import 'package:flutter/material.dart';
import 'package:flutter_demo_book/core/app_router.dart';
import 'package:flutter_demo_book/core/injection.dart';
import 'package:flutter_demo_book/features/ip_info/presentation/ip_info_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  initDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      // home: const MyHomePage(title: 'Flutter Demo Home Page'),
      // home: IpInfoPage(),
      routerConfig: AppRouter.router,
    );
  }
}
