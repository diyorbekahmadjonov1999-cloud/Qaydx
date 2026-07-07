import 'package:flutter/cupertino.dart';
import 'package:hive/hive.dart';

class AppSearchBar extends StatelessWidget {
  const AppSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 55,
      margin: EdgeInsets.symmetric(horizontal: 16,vertical: 12),
      padding: EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Color(0xFF1A2235),
        borderRadius: BorderRadius.circular(18),
      )

    );
  }
}
