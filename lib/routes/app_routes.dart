import 'package:flutter/material.dart';

import '../screens/login_screen.dart';
import '../screens/register_screen.dart';
import '../screens/dashboard_screen.dart';
import '../screens/add_book_screen.dart';
import '../screens/books_screen.dart';

class AppRoutes {
  static Map<String, WidgetBuilder> routes = {
    "/": (context) => const LoginScreen(),
    "/register": (context) => const RegisterScreen(),
    "/dashboard": (context) => const DashboardScreen(),
    "/add-book": (context) => const AddBookScreen(),
    "/books": (context) => const BooksScreen(),
  };
}