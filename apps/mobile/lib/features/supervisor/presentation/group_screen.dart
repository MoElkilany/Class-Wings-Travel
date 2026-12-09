import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets.dart';
import '../../pilgrim/presentation/pilgrim_widgets.dart' show callNumber, whatsappNumber;
import '../domain/supervisor_logic.dart';
import '../supervisor_providers.dart';
import 'supervisor_widgets.dart';

/// الفوج: every pilgrim of the trip with their phone and emergency contact.
class GroupScreen extends ConsumerStatefulWidget {
  const GroupScreen({super.key});

  @override
  ConsumerState<GroupScreen> createState() => _GroupScreenState();
}

class _GroupScreenState extends ConsumerState<GroupScreen> {
  var _query = '';

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text(SupervisorModeStrings.groupTitle)),
      child: SafeArea(
        child: SupervisorTripBody(
          builder: (trip) {
            final pilgrims = ref.watch(tripPilgrimsProvider).value ?? const <Pilgrim>[];
            final shown = [for (final p in pilgrims) if (SupervisorLogic.matches(p, _query)) p];
            return ListView(
              padding: const EdgeInsets.all(AppDimens.spaceMd),
              children: [
                Text('${trip.name} · ${SupervisorModeStrings.pilgrimsCount(pilgrims.length)}', style: AppTextStyles.secondary),
                const SizedBox(height: AppDimens.spaceSm),
                CupertinoSearchTextField(
                  placeholder: SupervisorModeStrings.search,
                  style: AppTextStyles.body,
                  onChanged: (v) => setState(() => _query = v),
                ),
                const SizedBox(height: AppDimens.spaceMd),
                if (pilgrims.isEmpty)
                  Text(SupervisorModeStrings.noPilgrims, style: AppTextStyles.secondary, textAlign: TextAlign.center)
                else if (shown.isEmpty)
                  Text(SupervisorModeStrings.noMatch, style: AppTextStyles.secondary, textAlign: TextAlign.center),
                for (final p in shown) _PilgrimCard(pilgrim: p),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _PilgrimCard extends ConsumerWidget {
  const _PilgrimCard({required this.pilgrim});

  final Pilgrim pilgrim;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = pilgrim;
    final phone = p.phone?.trim() ?? '';
    final contact = p.emergencyContact;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimens.spaceSm),
      child: InfoCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                PilgrimAvatar(pilgrim: p),
                const SizedBox(width: AppDimens.spaceSm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(p.fullNameAr, style: AppTextStyles.title),
                      Text(p.fullNameEn, style: AppTextStyles.secondary, textDirection: TextDirection.ltr),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimens.spaceSm),
            _NumberLine(label: SupervisorModeStrings.phone, number: phone),
            if (contact != null && contact.phone.trim().isNotEmpty) ...[
              const SizedBox(height: AppDimens.spaceSm),
              _NumberLine(
                label: '${SupervisorModeStrings.emergencyContact}: ${contact.name} (${contact.relation})',
                number: contact.phone.trim(),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// "label", the number, and call + WhatsApp buttons (or "مفيش رقم").
class _NumberLine extends ConsumerWidget {
  const _NumberLine({required this.label, required this.number});

  final String label;
  final String number;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.secondary),
        if (number.isEmpty)
          Text(SupervisorModeStrings.noPhone, style: AppTextStyles.body)
        else ...[
          Directionality(
            textDirection: TextDirection.ltr,
            child: Text(number, style: AppTextStyles.navTitle),
          ),
          const SizedBox(height: AppDimens.spaceXs),
          Wrap(
            spacing: AppDimens.spaceSm,
            runSpacing: AppDimens.spaceSm,
            children: [
              SmallAction(
                label: PilgrimModeStrings.call,
                icon: CupertinoIcons.phone_fill,
                onPressed: () => callNumber(context, ref, number),
              ),
              SmallAction(
                label: PilgrimModeStrings.whatsapp,
                icon: CupertinoIcons.chat_bubble_2_fill,
                onPressed: () => whatsappNumber(context, ref, number),
              ),
            ],
          ),
        ],
      ],
    );
  }
}
