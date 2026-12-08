import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../update/update_screen.dart';

class TabItem {
  const TabItem(this.icon, this.label);

  final IconData icon;
  final String label;
}

/// Bottom tab bar for a mode (one go_router branch per tab, each keeping
/// its own stack). Shows the optional-update prompt once per launch.
class TabShell extends StatelessWidget {
  const TabShell({super.key, required this.shell, required this.items});

  final StatefulNavigationShell shell;
  final List<TabItem> items;

  @override
  Widget build(BuildContext context) {
    return UpdatePromptGate(
      child: Column(
        children: [
          // The tab bar below takes the bottom inset.
          Expanded(
            child: MediaQuery.removePadding(context: context, removeBottom: true, child: shell),
          ),
          CupertinoTabBar(
            currentIndex: shell.currentIndex,
            height: 64,
            iconSize: 28,
            activeColor: AppColors.primary,
            inactiveColor: AppColors.textSecondary,
            onTap: (i) => shell.goBranch(i, initialLocation: i == shell.currentIndex),
            items: [for (final t in items) BottomNavigationBarItem(icon: Icon(t.icon), label: t.label)],
          ),
        ],
      ),
    );
  }
}

abstract final class ModeTabs {
  static const guest = [
    TabItem(CupertinoIcons.airplane, MobileTabStrings.trips),
    TabItem(CupertinoIcons.tag_fill, MobileTabStrings.offers),
    TabItem(CupertinoIcons.book_fill, MobileTabStrings.guide),
    TabItem(CupertinoIcons.person_crop_circle, MobileTabStrings.login),
  ];

  /// CLAUDE.md: الرئيسية · رحلتي · أوراقي · دليلك · حسابي.
  static const pilgrim = [
    TabItem(CupertinoIcons.house_fill, MobileTabStrings.home),
    TabItem(CupertinoIcons.airplane, MobileTabStrings.myTrip),
    TabItem(CupertinoIcons.doc_text_fill, MobileTabStrings.myDocuments),
    TabItem(CupertinoIcons.book_fill, MobileTabStrings.guide),
    TabItem(CupertinoIcons.person_crop_circle_fill, MobileTabStrings.account),
  ];

  /// CLAUDE.md: التجمعات · الفوج · الرحلة · حسابي.
  static const supervisor = [
    TabItem(CupertinoIcons.person_3_fill, MobileTabStrings.gatherings),
    TabItem(CupertinoIcons.group_solid, MobileTabStrings.group),
    TabItem(CupertinoIcons.flag_fill, MobileTabStrings.trip),
    TabItem(CupertinoIcons.person_crop_circle_fill, MobileTabStrings.account),
  ];
}
