import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lagan_mobprog/screens/home_screen.dart';
import 'package:lagan_mobprog/screens/newsfeed_screen.dart';
import 'package:lagan_mobprog/screens/sign_in/sign_in_screen.dart';
import 'package:material_ui/material_ui.dart';

import 'screens/notification/notification_screen.dart';
import 'screens/sign_up/sign_up_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(412, 715),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: "Facebook Replication",
          initialRoute: "/sign_in",
          routes: {
            "/home": (context) => const HomeScreen(),
            "/detail": (context) => const NewsfeedScreen(),
            "/notifications": (context) => const NotificationScreen(),
            '/sign_in': (context) => const SignInScreen(),
            '/sign_up': (context) => const SignUpScreen(),
          },
        );
      },
    );
  }
}
