import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

import '../../../app/routes.dart';
import '../../../core/providers.dart';
import '../../../core/widgets.dart';
import '../../auth/access_code_login.dart';
import '../../push/push_service.dart';
import '../pilgrim_providers.dart';
import 'memories_screen.dart';
import 'pilgrim_widgets.dart';
import '../../../core/telemetry.dart';

/// Asks, then ends the session: forgets this device's push token first
/// (it needs the signed-in user), then signs out.
Future<void> confirmLogout(BuildContext context, WidgetRef ref) async {
  final ok = await showCupertinoDialog<bool>(
    context: context,
    builder: (ctx) => CupertinoAlertDialog(
      content: Text(LoginStrings.confirmLogout, style: AppTextStyles.body),
      actions: [
        CupertinoDialogAction(onPressed: () => Navigator.of(ctx).pop(false), child: const Text(CommonStrings.cancel)),
        CupertinoDialogAction(
          isDestructiveAction: true,
          onPressed: () => Navigator.of(ctx).pop(true),
          child: const Text(LoginStrings.logout),
        ),
      ],
    ),
  );
  if (ok != true) return;
  await ref.read(pushServiceProvider).endSession();
  await ref.read(accessCodeLoginProvider).signOut();
  ref.read(analyticsProvider).logout();
}

/// حسابي: my data, payments, memories + certificate (after the trip), family link, logout.
class PilgrimAccountScreen extends ConsumerWidget {
  const PilgrimAccountScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final now = ref.watch(clockProvider)();
    final pilgrims = ref.watch(myPilgrimsProvider).value ?? const <Pilgrim>[];
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text(PilgrimModeStrings.accountTitle)),
      child: SafeArea(
        child: PilgrimDataBody(
          builder: (booking, trip) => ListView(
            padding: const EdgeInsets.all(AppDimens.spaceMd),
            children: [
              _BalanceCard(booking: booking),
              const SizedBox(height: AppDimens.spaceMd),
              _Row(
                icon: CupertinoIcons.person_2_fill,
                label: PilgrimModeStrings.myData,
                onTap: () => context.go(Routes.pilgrimData),
              ),
              _Row(
                icon: CupertinoIcons.creditcard_fill,
                label: PilgrimModeStrings.payments,
                onTap: () => context.go(Routes.pilgrimPayments),
              ),
              _Row(
                icon: CupertinoIcons.photo_on_rectangle,
                label: PilgrimModeStrings.memories,
                onTap: memoriesOpen(trip, now) ? () => context.go(Routes.pilgrimMemories) : null,
              ),
              _Row(
                icon: CupertinoIcons.rosette,
                label: PilgrimModeStrings.certificate,
                onTap: CertificateRules.isReady(trip)
                    ? () => context.go(
                        pilgrims.length == 1 ? Routes.pilgrimCertificate(pilgrims.single.id) : Routes.pilgrimMemories,
                      )
                    : null,
              ),
              const SizedBox(height: AppDimens.spaceMd),
              InfoCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(PilgrimModeStrings.familyLink, style: AppTextStyles.title),
                    Text(PilgrimModeStrings.familyLinkHint, style: AppTextStyles.secondary),
                    const SizedBox(height: AppDimens.spaceSm),
                    BigButton(
                      label: PilgrimModeStrings.familyLink,
                      icon: CupertinoIcons.share,
                      onPressed: () {
                        ref.read(analyticsProvider).event(AnalyticsEvents.familyLinkShared);
                        ref.read(shareProvider)(
                          ShareParams(
                            text: PilgrimModeStrings.familyShare(trip.name, AppLinks.familyPage(booking.familyToken)),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppDimens.spaceXl),
              BigButton(
                label: LoginStrings.logout,
                icon: CupertinoIcons.square_arrow_right,
                filled: false,
                onPressed: () => confirmLogout(context, ref),
              ),
              const SizedBox(height: AppDimens.spaceSm),
              const PrivacyPolicyLink(),
              const SizedBox(height: AppDimens.spaceLg),
              const Center(child: EnvironmentBadge()),
            ],
          ),
        ),
      ),
    );
  }
}

/// A tappable row; without [onTap] it is shown dimmed with "بعد الرحلة".
class _Row extends StatelessWidget {
  const _Row({required this.icon, required this.label, this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimens.spaceSm),
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Semantics(
          button: enabled,
          enabled: enabled,
          label: label,
          child: Opacity(
            opacity: enabled ? 1 : 0.55,
            child: InfoCard(
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: AppDimens.minTapTarget),
                child: Row(
                  children: [
                    Icon(icon, color: AppColors.gold, size: 28),
                    const SizedBox(width: AppDimens.spaceMd),
                    Expanded(child: Text(label, style: AppTextStyles.title)),
                    if (enabled)
                      const Icon(CupertinoIcons.chevron_left, color: AppColors.primary)
                    else
                      Text(PilgrimModeStrings.afterTrip, style: AppTextStyles.secondary),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BalanceCard extends StatelessWidget {
  const _BalanceCard({required this.booking});

  final Booking booking;

  @override
  Widget build(BuildContext context) {
    final remaining = booking.remainingAmount;
    return InfoCard(
      child: Column(
        children: [
          _MoneyRow(label: PilgrimModeStrings.total, amount: booking.total),
          _MoneyRow(label: PilgrimModeStrings.paid, amount: booking.paid, color: AppColors.success),
          if (remaining < 0)
            _MoneyRow(label: PaymentStrings.overpaid, amount: -remaining, color: AppColors.success)
          else
            _MoneyRow(
              label: PilgrimModeStrings.remaining,
              amount: remaining,
              color: remaining > 0 ? AppColors.warning : AppColors.success,
            ),
        ],
      ),
    );
  }
}

class _MoneyRow extends StatelessWidget {
  const _MoneyRow({required this.label, required this.amount, this.color});

  final String label;
  final int amount;
  final Color? color;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: AppDimens.spaceXs),
    child: Row(
      children: [
        Expanded(child: Text(label, style: AppTextStyles.body)),
        Text(Fmt.money(amount), style: AppTextStyles.title.copyWith(color: color)),
      ],
    ),
  );
}

/// بياناتي: every pilgrim of the booking.
class PilgrimDataScreen extends ConsumerWidget {
  const PilgrimDataScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pilgrims = ref.watch(myPilgrimsProvider);
    final trip = ref.watch(myTripProvider).value;
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text(PilgrimModeStrings.myData)),
      child: SafeArea(
        child: AsyncBody(
          value: pilgrims,
          onRetry: () => ref.invalidate(myPilgrimsProvider),
          data: (list) => list.isEmpty
              ? const MessageView(icon: CupertinoIcons.person_2, message: PilgrimModeStrings.noPilgrims)
              : ListView(
                  padding: const EdgeInsets.all(AppDimens.spaceMd),
                  children: [
                    for (final p in list)
                      Padding(
                        padding: const EdgeInsets.only(bottom: AppDimens.spaceMd),
                        child: InfoCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(p.fullNameAr, style: AppTextStyles.title),
                              Directionality(
                                textDirection: TextDirection.ltr,
                                child: Text(p.fullNameEn, style: AppTextStyles.secondary),
                              ),
                              const SizedBox(height: AppDimens.spaceXs),
                              InfoRow(
                                icon: CupertinoIcons.calendar,
                                label: PilgrimStrings.birthDate,
                                value: Fmt.date(p.birthDate),
                              ),
                              if ((p.phone ?? '').isNotEmpty)
                                InfoRow(icon: CupertinoIcons.phone_fill, label: PilgrimStrings.phone, value: p.phone!),
                              InfoRow(
                                icon: CupertinoIcons.book_fill,
                                label: PilgrimStrings.passportNumber,
                                value: p.passportNumber,
                              ),
                              InfoRow(
                                icon: CupertinoIcons.calendar_badge_minus,
                                label: PilgrimStrings.passportExpiry,
                                value: Fmt.date(p.passportExpiry),
                              ),
                              if (trip != null && PassportRules.expiresTooSoon(p.passportExpiry, trip.endDate))
                                Row(
                                  children: [
                                    const Icon(CupertinoIcons.exclamationmark_triangle_fill, color: AppColors.warning),
                                    const SizedBox(width: AppDimens.spaceXs),
                                    Expanded(
                                      child: Text(
                                        PilgrimModeStrings.passportExpiresSoon,
                                        style: AppTextStyles.body.copyWith(color: AppColors.warning),
                                      ),
                                    ),
                                  ],
                                ),
                              if (p.emergencyContact != null)
                                InfoRow(
                                  icon: CupertinoIcons.heart_fill,
                                  label: PilgrimModeStrings.emergencyContact,
                                  value:
                                      '${p.emergencyContact!.name} (${p.emergencyContact!.relation}) ${p.emergencyContact!.phone}',
                                ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
        ),
      ),
    );
  }
}

/// المدفوعات: total / paid / remaining and every payment with its receipt.
class PilgrimPaymentsScreen extends ConsumerWidget {
  const PilgrimPaymentsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final payments = ref.watch(myPaymentsProvider).value ?? const <Payment>[];
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text(PilgrimModeStrings.payments)),
      child: SafeArea(
        child: PilgrimDataBody(
          builder: (booking, _) => ListView(
            padding: const EdgeInsets.all(AppDimens.spaceMd),
            children: [
              _BalanceCard(booking: booking),
              const SectionTitle(icon: CupertinoIcons.list_bullet, title: PilgrimModeStrings.history),
              if (payments.isEmpty) Text(PilgrimModeStrings.noPayments, style: AppTextStyles.secondary),
              for (final p in payments)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppDimens.spaceSm),
                  child: _PaymentCard(payment: p),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PaymentCard extends StatelessWidget {
  const _PaymentCard({required this.payment});

  final Payment payment;

  @override
  Widget build(BuildContext context) {
    final p = payment;
    final (icon, word, color) = switch (p.status) {
      PaymentStatus.pending => (CupertinoIcons.clock_fill, PilgrimModeStrings.paymentPending, AppColors.warning),
      PaymentStatus.approved => (
        CupertinoIcons.checkmark_circle_fill,
        PilgrimModeStrings.paymentApproved,
        AppColors.success,
      ),
      PaymentStatus.rejected => (
        CupertinoIcons.xmark_circle_fill,
        PilgrimModeStrings.paymentRejected,
        AppColors.danger,
      ),
    };
    final method = switch (p.method) {
      PaymentMethod.cash => PaymentStrings.methodCash,
      PaymentMethod.transfer => PaymentStrings.methodTransfer,
      PaymentMethod.other => PaymentStrings.methodOther,
    };
    final receiptVersion = '${(p.updatedAt ?? p.createdAt)?.millisecondsSinceEpoch ?? 0}';
    return InfoCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(Fmt.money(p.amount), style: AppTextStyles.title)),
              Icon(icon, color: color, size: 24),
              const SizedBox(width: AppDimens.spaceXs),
              Text(word, style: AppTextStyles.navTitle.copyWith(color: color)),
            ],
          ),
          Text('${Fmt.date(p.paidAt)} · $method', style: AppTextStyles.secondary),
          if (p.status == PaymentStatus.rejected && (p.rejectReason ?? '').isNotEmpty)
            Text('${PilgrimModeStrings.rejectedBecause}: ${p.rejectReason}', style: AppTextStyles.body),
          if (p.receiptPath.isNotEmpty) ...[
            const SizedBox(height: AppDimens.spaceSm),
            BigButton(
              label: PilgrimModeStrings.receipt,
              icon: CupertinoIcons.doc_richtext,
              filled: false,
              onPressed: () =>
                  PhotoViewer.open(context, [(p.receiptPath, receiptVersion)], title: PilgrimModeStrings.receipt),
            ),
          ],
        ],
      ),
    );
  }
}
