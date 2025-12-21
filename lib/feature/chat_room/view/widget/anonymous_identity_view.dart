import 'package:flutter/material.dart';
import 'package:rumour/core/theme/text_styles.dart';

class AnonymousIdentityView extends StatelessWidget {
  final String alias;
  final VoidCallback onContinue;

  const AnonymousIdentityView({
    super.key,
    required this.alias,
    required this.onContinue,
  });

  @override
  Widget build(BuildContext context) {

    return SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: SafeArea(
        child: Column(
          children: [
            const Spacer(),
            _identityCard(context),
            const SizedBox(height: 32),
            _continueButton(context),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _identityCard(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 28),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: colors.surfaceDim
      ),
      child: Column(
        children: [
          Text(
            'For this room, you are',
            style: CustomTextStyles.m3LabelLarge.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          _gradientAliasText(context),
          const SizedBox(height: 16),
          Text(
            'This is your anonymous identifier, visible only to others in this room.',
            textAlign: TextAlign.center,
            style: CustomTextStyles.m3LabelLarge.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _gradientAliasText(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return ShaderMask(
      shaderCallback: (bounds) {
        return LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [colors.secondary, colors.primary],
        ).createShader(Rect.fromLTWH(0, 0, bounds.width, bounds.height));
      },
      blendMode: BlendMode.srcIn,
      child: Text(
        alias,
        textAlign: TextAlign.center,
        style: CustomTextStyles.m3DisplayLarge,
      ),
    );
  }

  Widget _continueButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: onContinue,
          child: Text(
            'Acknowledge and continue',
          ),
        ),
      ),
    );
  }
}
