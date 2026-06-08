import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'data/database/app_database.dart';
import 'data/dao/item_dao.dart';
import 'data/dao/user_dao.dart';
import 'data/dao/order_dao.dart';
import 'data/dao/favorite_dao.dart';
import 'data/repositories/item_repository.dart';
import 'data/repositories/user_repository.dart';
import 'data/repositories/order_repository.dart';
import 'data/repositories/favorite_repository.dart';
import 'providers/cart_provider.dart';
import 'providers/product_provider.dart';
import 'providers/user_provider.dart';
import 'providers/order_provider.dart';
import 'providers/favorite_provider.dart';
import 'providers/settings_provider.dart';
import 'presentation/screens/login_screen.dart';
import 'presentation/screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ✅ تم إزالة deleteDatabase - لا نريد مسح البيانات في كل مرة!

  final db = await AppDatabase.instance.database;
  final prefs = await SharedPreferences.getInstance();

  // ✅ التحقق من تسجيل الدخول المحفوظ
  final isLoggedIn = prefs.getBool('is_logged_in') ?? false;
  final savedEmail = prefs.getString('user_email');
  final savedPassword = prefs.getString('user_password');

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(
          create: (_) => ProductProvider(ItemRepository(ItemDao(db))),
        ),
        ChangeNotifierProvider(
          create: (_) => UserProvider(UserRepository(UserDao(db))),
        ),
        ChangeNotifierProvider(
          create: (_) => OrderProvider(OrderRepository(OrderDao(db))),
        ),
        ChangeNotifierProvider(
          create: (_) => FavoriteProvider(FavoriteRepository(FavoriteDao(db))),
        ),
        ChangeNotifierProvider(
          create: (_) => SettingsProvider(prefs),
        ),
      ],
      child: MyApp(
        initialLoggedIn: isLoggedIn,
        savedEmail: savedEmail,
        savedPassword: savedPassword,
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  final bool initialLoggedIn;
  final String? savedEmail;
  final String? savedPassword;

  const MyApp({
    super.key,
    required this.initialLoggedIn,
    this.savedEmail,
    this.savedPassword,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<SettingsProvider>(
      builder: (context, settingsProvider, child) {
        return MaterialApp(
          title: 'Argent - Silver Jewelry',
          debugShowCheckedModeBanner: false,
          theme: settingsProvider.isDarkMode
              ? ThemeData.dark().copyWith(
            colorScheme: ColorScheme.dark(
              primary: Colors.purple,
              secondary: Colors.purpleAccent,
            ),
            scaffoldBackgroundColor: Colors.grey[900],
            appBarTheme: const AppBarTheme(
              backgroundColor: Colors.purple,
              foregroundColor: Colors.white,
            ),
            cardColor: Colors.grey[850],
          )
              : ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.purple,
              brightness: Brightness.light,
            ),
            useMaterial3: true,
          ),
          locale: settingsProvider.locale,
          supportedLocales: const [
            Locale('en', 'US'),
            Locale('tr', 'TR'),
            Locale('ar', 'SA'),
          ],
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: initialLoggedIn
              ? HomeScreen(
            savedEmail: savedEmail,
            savedPassword: savedPassword,
          )
              : const LoginScreen(),
        );
      },
    );
  }
}