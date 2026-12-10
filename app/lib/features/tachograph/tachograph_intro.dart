/// The first state of the "Tachograph over Bluetooth" screen: what the app
/// does, which tachograph the driver has, and how to pair it step by step —
/// the steps differ between VDO and Stoneridge (E14.1).
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tachogo/core/l10n/l10n.dart';
import 'package:tachogo/core/theme/app_colors.dart';
import 'package:tachogo/core/theme/app_tokens.dart';
import 'package:tachogo/core/theme/app_typography.dart';
import 'package:tachogo/core/widgets/sections.dart';
import 'package:tachogo/core/widgets/segmented_tabs.dart';
import 'package:tachogo/tachograph/tachograph_platform.dart';
import 'package:tachogo/tachograph/tachograph_profile.dart';

/// Какой тахограф водитель выбрал на первом экране: по нему — шаги
/// сопряжения и подсказки в ошибках, пока устройство не узнали по имени.
final NotifierProvider<TachographMakerChoice, TachographMaker>
tachographMakerChoiceProvider =
    NotifierProvider<TachographMakerChoice, TachographMaker>(
      TachographMakerChoice.new,
    );

/// The maker the driver picked on the first screen.
class TachographMakerChoice extends Notifier<TachographMaker> {
  @override
  TachographMaker build() => TachographMaker.vdo;

  TachographMaker get maker => state;

  set maker(TachographMaker value) => state = value;
}

/// Чьи шаги сопряжения показывать для [device]: узнали по имени — его,
/// нет — выбранные водителем ([chosen]).
TachographMaker pairingMaker(FoundDevice? device, TachographMaker chosen) {
  if (device == null) return chosen;
  return switch (TachographProfiles.forDevice(device).maker) {
    TachographMaker.unknown => chosen,
    final maker => maker,
  };
}

/// Шаги подключения тахографа [maker] — в порядке его руководства.
List<String> tachographSteps(AppLocalizations l, TachographMaker maker) =>
    switch (maker) {
      TachographMaker.stoneridge => [
        l.tachoStepCard,
        l.tachoSeStepConsent,
        l.tachoSeStepBluetooth,
        l.tachoSeStepPair,
        l.tachoSeStepConnect,
      ],
      TachographMaker.vdo || TachographMaker.unknown => [
        l.tachoStepCard,
        l.tachoStepConsent,
        l.tachoStepPair,
        l.tachoStepConnect,
      ],
    };

/// How to connect: what the app does, the maker switch and the steps.
class TachographIntro extends ConsumerWidget {
  const new({super.key});

  /// Производители на переключателе: незнакомый Smart 2 — шаги VDO.
  static const List<TachographMaker> makers = [
    TachographMaker.vdo,
    TachographMaker.stoneridge,
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final maker = ref.watch(tachographMakerChoiceProvider);
    final steps = tachographSteps(l, maker);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TachoNote(l.tachoLead, top: AppSpacing.s12),
        SectionTitle(l.tachoMakerTitle),
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.screenPadding,
          ),
          child: SegmentedTabs<TachographMaker>(
            options: [
              for (final m in makers)
                (value: m, label: m.brand, detail: m.model),
            ],
            value: maker,
            onChanged: (m) =>
                ref.read(tachographMakerChoiceProvider.notifier).maker = m,
          ),
        ),
        const SizedBox(height: AppSpacing.betweenCardsMax),
        CardGroup(
          children: [
            for (final (i, step) in steps.indexed)
              _StepRow(number: i + 1, text: step),
          ],
        ),
        if (maker == TachographMaker.stoneridge) TachoNote(l.tachoUnverified),
      ],
    );
  }
}

/// A numbered step: "1  Insert the driver card…".
class _StepRow extends StatelessWidget {
  const new({required this.number, required this.text});

  final int number;
  final String text;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: CardRow(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 28,
            child: Text(
              '$number',
              style: AppTextStyles.value.copyWith(
                color: context.colors.textSecondary,
              ),
            ),
          ),
          Expanded(child: Text(text, style: AppTextStyles.body)),
        ],
      ),
    ),
  );
}

/// A secondary paragraph under the cards.
class TachoNote extends StatelessWidget {
  const new(this.text, {this.top = AppSpacing.beforeSectionMin, super.key});

  final String text;
  final double top;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.fromLTRB(
      AppSpacing.textInset,
      top,
      AppSpacing.textInset,
      0,
    ),
    child: Text(
      text,
      style: AppTextStyles.caption.copyWith(
        color: context.colors.textSecondary,
        height: 1.45,
      ),
    ),
  );
}
