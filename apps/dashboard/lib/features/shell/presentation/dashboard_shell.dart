import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../core/providers.dart';
import '../../../core/session.dart';

class _NavItem {
  const _NavItem(this.label, this.icon, this.path);
  final String label;
  final IconData icon;
  final String path;
}

/// Side navigation (start side = right in RTL) + content area.
class DashboardShell extends ConsumerWidget {
  const DashboardShell({super.key, required this.location, required this.child});

  final String location;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionProvider).value;
    final items = [
      const _NavItem(NavStrings.trips, CupertinoIcons.airplane, Routes.trips),
      const _NavItem(NavStrings.supervisors, CupertinoIcons.person_2, Routes.supervisors),
      if (session?.canReviewPayments ?? false)
        const _NavItem(NavStrings.payments, CupertinoIcons.checkmark_seal, Routes.payments),
      _NavItem(NavStrings.balances, CupertinoIcons.money_dollar_circle, Routes.balances()),
      if (session?.canSeeFinance ?? false)
        const _NavItem(NavStrings.finance, CupertinoIcons.chart_bar_alt_fill, Routes.finance),
      const _NavItem(NavStrings.guides, CupertinoIcons.book, Routes.guides),
      const _NavItem(NavStrings.offers, CupertinoIcons.tag, Routes.offers),
      const _NavItem(NavStrings.settings, CupertinoIcons.settings, Routes.settings),
      if (session?.canManageStaff ?? false)
        const _NavItem(NavStrings.staff, CupertinoIcons.person_crop_circle_badge_checkmark, Routes.staff),
    ];
    final compact = MediaQuery.sizeOf(context).width < 900;

    return CupertinoPageScaffold(
      child: Row(
        children: [
          Container(
            width: compact ? 84 : 248,
            color: AppColors.primaryDark,
            child: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(AppDimens.spaceLg),
                    child: compact
                        ? const Icon(CupertinoIcons.airplane, color: AppColors.gold, size: 32)
                        : Text(
                            AppStrings.companyNameShort,
                            style: AppTextStyles.title.copyWith(color: AppColors.surface),
                          ),
                  ),
                  for (final item in items)
                    _NavTile(
                      item: item,
                      compact: compact,
                      selected: location.startsWith(item.path),
                      onTap: () => context.go(item.path),
                    ),
                  const Spacer(),
                  if (session != null && !compact)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: AppDimens.spaceLg),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(session.name ?? session.email,
                              style: AppTextStyles.body.copyWith(color: AppColors.surface),
                              overflow: TextOverflow.ellipsis),
                          Text(roleLabel(session.role),
                              style: AppTextStyles.body.copyWith(color: AppColors.gold, fontSize: 15)),
                        ],
                      ),
                    ),
                  _NavTile(
                    item: const _NavItem(AuthStrings.logout, CupertinoIcons.square_arrow_right, ''),
                    compact: compact,
                    selected: false,
                    onTap: () => ref.read(authProvider).signOut(),
                  ),
                  const SizedBox(height: AppDimens.spaceMd),
                ],
              ),
            ),
          ),
          Expanded(
            child: ColoredBox(color: AppColors.background, child: child),
          ),
        ],
      ),
    );
  }
}

class _NavTile extends StatelessWidget {
  const _NavTile({required this.item, required this.compact, required this.selected, required this.onTap});

  final _NavItem item;
  final bool compact;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.primaryDark : AppColors.surface;
    final tile = GestureDetector(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: 52),
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? AppColors.gold : null,
          borderRadius: BorderRadius.circular(AppDimens.radiusMd),
        ),
        child: compact
            ? Column(
                children: [
                  Icon(item.icon, color: color),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(item.label, maxLines: 1, style: AppTextStyles.tabLabel.copyWith(color: color)),
                  ),
                ],
              )
            : Row(
                children: [
                  Icon(item.icon, color: color),
                  const SizedBox(width: AppDimens.spaceMd),
                  Flexible(
                    child: Text(
                      item.label,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.button.copyWith(color: color),
                    ),
                  ),
                ],
              ),
      ),
    );
    return Semantics(button: true, selected: selected, label: item.label, child: tile);
  }
}

/// Scrollable page body with standard padding and max width.
class PageBody extends StatelessWidget {
  const PageBody({super.key, required this.children, this.maxWidth = 1200});

  final List<Widget> children;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppDimens.spaceXl),
      child: Align(
        alignment: AlignmentDirectional.topStart,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children),
        ),
      ),
    );
  }
}
