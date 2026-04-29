import 'package:flutter/material.dart';
import '../values/values/style.dart';
import '../values/values/style.dart' as AppTextStyle;

class BaseAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBack;

  const BaseAppBar({super.key, required this.title, this.showBack = true});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title, style: AppTextStyle.SemiBold),
      centerTitle: true,
      leading: showBack
          ? IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.pop(context),
            )
          : null,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
