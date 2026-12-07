import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:confetti/confetti.dart';

/// Gift data model
class GiftItem {
  final String id;
  final String emoji;
  final String name;
  final String nameEn;
  final int cost;
  final Color color;

  const GiftItem({
    required this.id,
    required this.emoji,
    required this.name,
    required this.nameEn,
    required this.cost,
    required this.color,
  });

  String localizedName(String localeName) =>
      localeName.startsWith('tr') ? name : nameEn;

  String localizedTitle(AppLocalizations l10n) => switch (id) {
        'coffee' => l10n.giftItemCoffee,
        'heart' => l10n.giftItemHeart,
        'star' => l10n.giftItemStar,
        'crown' => l10n.giftItemCrown,
        'rocket' => l10n.giftItemRocket,
        'diamond' => l10n.giftItemDiamond,
        'unicorn' => l10n.giftItemUnicorn,
        'treasure' => l10n.giftItemTreasure,
        _ => nameEn,
      };
}

/// Predefined gift items
const List<GiftItem> availableGifts = [
  GiftItem(id: 'coffee', emoji: '☕', name: 'Coffee', nameEn: 'Coffee', cost: 5, color: Color(0xFF8B4513)),
  GiftItem(id: 'heart', emoji: '❤️', name: 'Heart', nameEn: 'Heart', cost: 10, color: Color(0xFFE91E63)),
  GiftItem(id: 'star', emoji: '⭐', name: 'Star', nameEn: 'Star', cost: 15, color: Color(0xFFFFD700)),
  GiftItem(id: 'crown', emoji: '👑', name: 'Crown', nameEn: 'Crown', cost: 25, color: Color(0xFFFFD700)),
  GiftItem(id: 'rocket', emoji: '🚀', name: 'Rocket', nameEn: 'Rocket', cost: 50, color: Color(0xFF3F51B5)),
  GiftItem(id: 'diamond', emoji: '💎', name: 'Diamond', nameEn: 'Diamond', cost: 100, color: Color(0xFF00BCD4)),
  GiftItem(id: 'unicorn', emoji: '🦄', name: 'Unicorn', nameEn: 'Unicorn', cost: 200, color: Color(0xFFE040FB)),
  GiftItem(id: 'treasure', emoji: '💰', name: 'Treasure', nameEn: 'Treasure', cost: 500, color: Color(0xFFFFD700)),
];

/// Animated Gift Selection Sheet
class AnimatedGiftSheet extends StatefulWidget {
  final int userBalance;
  final Function(GiftItem gift) onGiftSelected;

  const AnimatedGiftSheet({
    super.key,
    required this.userBalance,
    required this.onGiftSelected,
  });

  @override
  State<AnimatedGiftSheet> createState() => _AnimatedGiftSheetState();
}

class _AnimatedGiftSheetState extends State<AnimatedGiftSheet>
    with TickerProviderStateMixin {
  GiftItem? _selectedGift;
  late AnimationController _bounceController;
  late Animation<double> _bounceAnimation;

  @override
  void initState() {
    super.initState();
    _bounceController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _bounceAnimation = Tween<double>(begin: 1.0, end: 1.15).animate(
      CurvedAnimation(parent: _bounceController, curve: Curves.elasticOut),
    );
  }

  @override
  void dispose() {
    _bounceController.dispose();
    super.dispose();
  }

  void _selectGift(GiftItem gift) {
    if (gift.cost > widget.userBalance) return;
    
    HapticFeedback.mediumImpact();
    setState(() => _selectedGift = gift);
    _bounceController.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      height: MediaQuery.of(context).size.height * 0.55,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Theme.of(context).scaffoldBackgroundColor,
            Theme.of(context).scaffoldBackgroundColor.withValues(alpha: 0.95),
          ],
        ),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          // Handle
          Container(
            margin: const EdgeInsets.only(top: 12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[400],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          
          // Header
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.pink.shade300, Colors.orange.shade300],
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.card_giftcard, color: Colors.white),
                ),
                const SizedBox(width: 12),
                Text(l10n.sendGift, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.amber.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      const Text('🪙', style: TextStyle(fontSize: 16)),
                      const SizedBox(width: 4),
                      Text(
                        '${widget.userBalance}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          // Gifts grid
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                childAspectRatio: 0.85,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: availableGifts.length,
              itemBuilder: (context, index) {
                final gift = availableGifts[index];
                final isSelected = _selectedGift?.id == gift.id;
                final canAfford = widget.userBalance >= gift.cost;

                return GestureDetector(
                  onTap: () => _selectGift(gift),
                  child: AnimatedBuilder(
                    animation: _bounceAnimation,
                    builder: (context, child) {
                      return Transform.scale(
                        scale: isSelected ? _bounceAnimation.value : 1.0,
                        child: _buildGiftTile(gift, isSelected, canAfford),
                      );
                    },
                  ),
                );
              },
            ),
          ),
          
          // Selected gift preview & send button
          if (_selectedGift != null)
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    _selectedGift!.color.withValues(alpha: 0.1),
                    _selectedGift!.color.withValues(alpha: 0.05),
                  ],
                ),
              ),
              child: Row(
                children: [
                  // Preview
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          _selectedGift!.color.withValues(alpha: 0.3),
                          _selectedGift!.color.withValues(alpha: 0.1),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: _selectedGift!.color, width: 2),
                    ),
                    child: Center(
                      child: Text(
                        _selectedGift!.emoji,
                        style: const TextStyle(fontSize: 32),
                      ),
                    ),
                  ),
                  
                  const SizedBox(width: 16),
                  
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _selectedGift!.name,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        Row(
                          children: [
                            const Text('🪙', style: TextStyle(fontSize: 14)),
                            const SizedBox(width: 4),
                            Text(
                              '${_selectedGift!.cost} Coin',
                              style: TextStyle(color: Colors.grey[600]),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  
                  ElevatedButton(
                    onPressed: () => widget.onGiftSelected(_selectedGift!),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _selectedGift!.color,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: Text(l10n.send),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildGiftTile(GiftItem gift, bool isSelected, bool canAfford) {
    return Opacity(
      opacity: canAfford ? 1.0 : 0.4,
      child: Container(
        decoration: BoxDecoration(
          gradient: isSelected
              ? LinearGradient(
                  colors: [gift.color.withValues(alpha: 0.3), gift.color.withValues(alpha: 0.1)],
                )
              : null,
          color: isSelected ? null : Colors.grey.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? gift.color : Colors.transparent,
            width: 2,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: gift.color.withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(gift.emoji, style: const TextStyle(fontSize: 28)),
            const SizedBox(height: 4),
            Text(
              gift.localizedTitle(AppLocalizations.of(context)!),
              style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 2),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('🪙', style: TextStyle(fontSize: 10)),
                Text(
                  '${gift.cost}',
                  style: TextStyle(fontSize: 10, color: Colors.grey[600]),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Full-screen Gift Animation Overlay
class GiftAnimationOverlay extends StatefulWidget {
  final GiftItem gift;
  final VoidCallback onComplete;

  const GiftAnimationOverlay({
    super.key,
    required this.gift,
    required this.onComplete,
  });

  @override
  State<GiftAnimationOverlay> createState() => _GiftAnimationOverlayState();
}

class _GiftAnimationOverlayState extends State<GiftAnimationOverlay>
    with TickerProviderStateMixin {
  late AnimationController _scaleController;
  late AnimationController _floatController;
  late Animation<double> _scaleAnimation;
  late Animation<Offset> _floatAnimation;
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    
    _confettiController = ConfettiController(duration: const Duration(seconds: 2));
    
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    
    _floatController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    
    _scaleAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: 1.3), weight: 40),
      TweenSequenceItem(tween: Tween(begin: 1.3, end: 0.9), weight: 20),
      TweenSequenceItem(tween: Tween(begin: 0.9, end: 1.0), weight: 40),
    ]).animate(CurvedAnimation(parent: _scaleController, curve: Curves.easeOut));
    
    _floatAnimation = Tween<Offset>(
      begin: const Offset(0, 0),
      end: const Offset(0, -1.5),
    ).animate(CurvedAnimation(parent: _floatController, curve: Curves.easeOut));
    
    _startAnimation();
  }

  void _startAnimation() async {
    HapticFeedback.heavyImpact();
    await _scaleController.forward();
    _confettiController.play();
    await Future.delayed(const Duration(milliseconds: 500));
    await _floatController.forward();
    await Future.delayed(const Duration(milliseconds: 500));
    widget.onComplete();
  }

  @override
  void dispose() {
    _scaleController.dispose();
    _floatController.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black54,
      child: Stack(
        children: [
          // Gift animation
          Center(
            child: SlideTransition(
              position: _floatAnimation,
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            widget.gift.color.withValues(alpha: 0.5),
                            widget.gift.color.withValues(alpha: 0.0),
                          ],
                        ),
                      ),
                      child: Text(
                        widget.gift.emoji,
                        style: const TextStyle(fontSize: 100),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      decoration: BoxDecoration(
                        color: widget.gift.color,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        AppLocalizations.of(context)!.giftItemSentOverlay(
                          widget.gift.localizedTitle(
                            AppLocalizations.of(context)!,
                          ),
                        ),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          
          // Confetti
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirection: pi / 2,
              maxBlastForce: 5,
              minBlastForce: 2,
              emissionFrequency: 0.05,
              numberOfParticles: 20,
              gravity: 0.2,
              colors: [
                widget.gift.color,
                Colors.pink,
                Colors.orange,
                Colors.yellow,
                Colors.purple,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
