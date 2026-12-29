import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/app_data.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../widgets/ecard_face.dart';

class ECardsScreen extends StatefulWidget {
  const ECardsScreen({super.key, this.initialCardId});

  final String? initialCardId;

  @override
  State<ECardsScreen> createState() => _ECardsScreenState();
}

class _ECardsScreenState extends State<ECardsScreen> {
  late final PageController _pageController;
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    final initialIndex = AppData.eCards.indexWhere(
      (card) => card.id == widget.initialCardId,
    );
    _currentIndex = initialIndex < 0 ? 0 : initialIndex;
    _pageController = PageController(
      viewportFraction: 0.88,
      initialPage: _currentIndex,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final card = AppData.eCards[_currentIndex];
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          padding: const EdgeInsets.only(top: 14, bottom: 36),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: AppTopBar(
                  title: 'e-Cards',
                  subtitle: '${AppData.eCards.length} active digital cards',
                  onBack: () => navigateBack(context),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                height: 218,
                child: Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: PageView.builder(
                    controller: _pageController,
                    padEnds: false,
                    clipBehavior: Clip.none,
                    physics: const BouncingScrollPhysics(),
                    itemCount: AppData.eCards.length,
                    onPageChanged: (index) =>
                        setState(() => _currentIndex = index),
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: Container(
                          height: 204,
                          margin: const EdgeInsets.only(top: 2, bottom: 12),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(24),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.ink.withValues(alpha: 0.18),
                                blurRadius: 26,
                                offset: const Offset(0, 14),
                              ),
                            ],
                          ),
                          child: ECardFace(
                            item: AppData.eCards[index],
                            scale: 1.24,
                            radius: 24,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (var i = 0; i < AppData.eCards.length; i++)
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeOut,
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      width: i == _currentIndex ? 20 : 7,
                      height: 7,
                      decoration: BoxDecoration(
                        color: i == _currentIndex
                            ? AppColors.ink
                            : const Color(0xFFD4D4D1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 22),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEFEFD),
                        borderRadius: BorderRadius.circular(26),
                        border: Border.all(color: const Color(0xFFEFEFEC)),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.ink.withValues(alpha: 0.045),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                'Card details',
                                style: appText(
                                  size: 14,
                                  weight: FontWeight.w700,
                                  letterSpacing: -0.2,
                                ),
                              ),
                              const Spacer(),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 9,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFE8F4ED),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      width: 5,
                                      height: 5,
                                      decoration: const BoxDecoration(
                                        color: AppColors.success,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      'Active',
                                      style: appText(
                                        size: 9.8,
                                        weight: FontWeight.w600,
                                        color: AppColors.success,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          _CardDetailRow(
                            label: 'Card number',
                            value: card.number,
                            trailing: Pressable(
                              onTap: () async {
                                await Clipboard.setData(
                                  ClipboardData(text: card.number),
                                );
                                if (!context.mounted) return;
                                showAppSnack(
                                  context,
                                  'Card number copied',
                                  icon: Icons.copy_rounded,
                                );
                              },
                              semanticLabel: 'Copy card number',
                              child: const Icon(
                                Icons.copy_rounded,
                                size: 15,
                                color: AppColors.muted,
                              ),
                            ),
                          ),
                          const _DetailDivider(),
                          _CardDetailRow(
                            label: 'Plan group',
                            value: card.group,
                          ),
                          const _DetailDivider(),
                          _CardDetailRow(label: 'Member', value: card.holder),
                          const _DetailDivider(),
                          _CardDetailRow(
                            label: 'Member since',
                            value: card.memberSince,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: AppPrimaryButton(
                            label: 'Add to Wallet',
                            icon: Icons.account_balance_wallet_rounded,
                            onTap: () => showAppSnack(
                              context,
                              '${card.tier} e-Card added to your wallet',
                              icon: Icons.account_balance_wallet_rounded,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        CircleIconButton(
                          icon: Icons.ios_share_rounded,
                          size: 52,
                          iconSize: 19,
                          background: Colors.white,
                          borderColor: const Color(0xFFE8E8E4),
                          semanticLabel: 'Share e-Card',
                          onTap: () => showAppSnack(
                            context,
                            'e-Card details ready to share',
                            icon: Icons.ios_share_rounded,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Center(
                      child: Text(
                        'Present this card at any Harmony Health partner clinic.',
                        textAlign: TextAlign.center,
                        style: appText(
                          size: 10.5,
                          weight: FontWeight.w500,
                          color: AppColors.muted,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CardDetailRow extends StatelessWidget {
  const _CardDetailRow({
    required this.label,
    required this.value,
    this.trailing,
  });

  final String label;
  final String value;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: appText(
            size: 11,
            weight: FontWeight.w500,
            color: AppColors.muted,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: appText(
            size: 11.5,
            weight: FontWeight.w600,
            color: AppColors.ink,
          ),
        ),
        if (trailing != null) ...[const SizedBox(width: 8), trailing!],
      ],
    );
  }
}

class _DetailDivider extends StatelessWidget {
  const _DetailDivider();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 11),
      child: Divider(height: 1),
    );
  }
}
