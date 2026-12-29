import 'package:appyou/you_code.dart';
import 'package:flutter/material.dart';
import 'loginscreen.dart';
import 'package:provider/provider.dart';
void main()
{
  runApp(App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: MultiProvider(
        providers: [
         ChangeNotifierProvider<YouCode>(
         create: (a)=>YouCode()
         ),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          home: LoginScreen (),
        ),
      ),
    );
  }
}
