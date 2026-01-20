import 'package:amazon_clone/constants/global_variables.dart';
import 'package:amazon_clone/features/admin/screens/admin_screen.dart';
import 'package:amazon_clone/features/auth/screens/auth_screen.dart';
import 'package:amazon_clone/features/auth/services/auth_service.dart';
import 'package:amazon_clone/widgets/bottom_bar.dart';
import 'package:amazon_clone/providers/user_provider.dart';
import 'package:amazon_clone/router.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) {
          return UserProvider();
        },)
      ],
      child:  const MainApp()
      )
      );
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
} 

class _MainAppState extends State<MainApp> {
  final AuthService authService=AuthService();
  


  @override
  void initState() {
    super.initState();
    authService.getUserData(context: context);
  }


  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().user;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title:'Amazon Clone',
      theme:ThemeData(
        colorScheme: ColorScheme.light(
          primary: GlobalVariables.secondaryColor,
          
        ),
        scaffoldBackgroundColor: GlobalVariables.backgroundColor,
        appBarTheme: AppBarTheme(
          elevation: 0,
          iconTheme: IconThemeData(
            color: Colors.black
          ),
        ),
      ),

      onGenerateRoute: (settings) => generateRoute(settings),
      
      home: user.token.isNotEmpty 
      ? user.type=="user"
        ? BottomBar() 
        : AdminScreen()  
      : AuthScreen(),
    );
  }
}
