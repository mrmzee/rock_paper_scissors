import 'package:flutter/material.dart';
import 'package:rock_paper_scissors/core/l10n/l10n.dart';
import 'package:rock_paper_scissors/core/theme/app_spacing.dart';
import 'package:rock_paper_scissors/core/theme/game_colors.dart';
import 'package:rock_paper_scissors/features/game/domain/entities/match.dart';
import 'package:rock_paper_scissors/features/game/domain/entities/round.dart';
import 'package:rock_paper_scissors/features/game/domain/entities/round_outcome.dart';
import 'package:rock_paper_scissors/features/game/presentation/mappers/match_sides.dart';
import 'package:rock_paper_scissors/features/game/presentation/mappers/move_asset.dart';
import 'package:rock_paper_scissors/features/game/presentation/widgets/hand_art.dart';

/// The hands of every round in [match]: player on top, opponent below, ringed
/// with the color of the outcome.
class RoundRecap extends StatelessWidget {
  const RoundRecap({super.key, required this.match});

  final Match match;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        Text(
          context.l10n.roundByRound,
          style: theme.textTheme.titleSmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        // One line that shrinks, so long matches do not push the buttons away.
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final (index, round) in match.history.indexed)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.xxs,
                  ),
                  child: _RoundChip(
                    match: match,
                    round: round,
                    number: index + 1,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _RoundChip extends StatelessWidget {
  const _RoundChip({
    required this.match,
    required this.round,
    required this.number,
  });

  final Match match;
  final Round round;
  final int number;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final colors = GameColors.of(context);
    final color = switch (round.outcome) {
      RoundOutcome.win => colors.win,
      RoundOutcome.loss => colors.loss,
      RoundOutcome.draw => colors.draw,
    };

    return Semantics(
      label: context.l10n.recapSemantics(
        number,
        match.playerName(context),
        round.playerMove.label(context),
        match.opponentName(context),
        round.opponentMove.label(context),
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: scheme.surface,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(color: color, width: 3),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xs),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              HandArt(move: round.playerMove, size: 28),
              const SizedBox(height: AppSpacing.xxs),
              HandArt(move: round.opponentMove, size: 28, flipped: true),
            ],
          ),
        ),
      ),
    );
  }
}
