import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../theme/mobile_folio_theme.dart';

/// Signature navigation bar for Kinetic Folio: **"Split Kinetic Capsule"**.
///
/// - Left high-contrast capsule houses primary workflow tabs (`0..3`); the active
///   tab smoothly expands its label inside a sharp pill while inactive tabs
///   contract into clean geometric icons with micro-tilt feedback and light haptics.
/// - Separated by a `10dp` gap on the right sits an independent circular Profile
///   & Audio Status Hub (`index == items.length - 1`), keeping all 5 destinations
///   distinctly balanced for one-handed reach.
class SplitKineticNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<BottomNavigationBarItem> items;
  final bool isDark;
  final bool isAudioPlaying;
  final String? profileInitials;
  final String? profileAvatarUrl;

  const SplitKineticNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.items,
    required this.isDark,
    this.isAudioPlaying = false,
    this.profileInitials,
    this.profileAvatarUrl,
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();

    final t = context.folio;
    final bottomInset = MediaQuery.of(context).padding.bottom;
    final int profileIndex = items.length > 1 ? items.length - 1 : -1;
    final int primaryCount = profileIndex > 0 ? profileIndex : items.length;
    final bool profileSelected = profileIndex >= 0 && currentIndex == profileIndex;

    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: EdgeInsets.fromLTRB(16, 0, 16, 14 + bottomInset),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: Container(
                height: 62,
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
                decoration: BoxDecoration(
                  color: t.contrastBlock,
                  borderRadius: BorderRadius.circular(FolioMetrics.capsuleRadius),
                  border: Border.all(
                    color: isDark
                        ? t.borderSubtle.withValues(alpha: 0.7)
                        : const Color(0xFF262624),
                    width: FolioMetrics.hairline,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: isDark ? 0.55 : 0.16),
                      blurRadius: 24,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(primaryCount, (index) {
                    final item = items[index];
                    final isSelected = index == currentIndex;
                    return _KineticNavPillItem(
                      icon: _resolveIcon(item, isSelected),
                      label: item.label ?? '',
                      isSelected: isSelected,
                      isDark: isDark,
                      onTap: () {
                        HapticFeedback.selectionClick();
                        onTap(index);
                      },
                    );
                  }),
                ),
              ),
            ),
            if (profileIndex >= 0) ...[
              const SizedBox(width: 10),
              _ProfileAudioHubButton(
                icon: _resolveIcon(items[profileIndex], profileSelected),
                tooltip: items[profileIndex].label ?? '',
                isSelected: profileSelected,
                isAudioPlaying: isAudioPlaying,
                isDark: isDark,
                initials: profileInitials,
                avatarUrl: profileAvatarUrl,
                onTap: () {
                  HapticFeedback.selectionClick();
                  onTap(profileIndex);
                },
              ),
            ],
          ],
        ),
      ),
    );
  }

  static IconData _resolveIcon(BottomNavigationBarItem item, bool isSelected) {
    if (isSelected && item.activeIcon is Icon) {
      return (item.activeIcon as Icon).icon ?? Icons.circle;
    }
    if (item.icon is Icon) {
      return (item.icon as Icon).icon ?? Icons.circle;
    }
    return Icons.circle;
  }
}

class _KineticNavPillItem extends StatefulWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final bool isDark;
  final VoidCallback onTap;

  const _KineticNavPillItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.isDark,
    required this.onTap,
  });

  @override
  State<_KineticNavPillItem> createState() => _KineticNavPillItemState();
}

class _KineticNavPillItemState extends State<_KineticNavPillItem> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    final Color activeBg = t.surfaceCard;
    final Color activeFg = t.inkPrimary;
    final Color inactiveFg = t.contrastInk.withValues(alpha: 0.70);

    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: widget.onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedScale(
        scale: _isPressed ? 0.92 : 1.0,
        duration: const Duration(milliseconds: 140),
        curve: Curves.easeOutCubic,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 260),
          curve: Curves.easeOutCubic,
          height: 50,
          constraints: const BoxConstraints(minWidth: 48),
          padding: EdgeInsets.symmetric(
            horizontal: widget.isSelected ? 14 : 11,
          ),
          decoration: BoxDecoration(
            color: widget.isSelected ? activeBg : Colors.transparent,
            borderRadius: BorderRadius.circular(25),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedRotation(
                turns: widget.isSelected ? 0.0 : -0.02,
                duration: const Duration(milliseconds: 240),
                curve: Curves.easeOutBack,
                child: Icon(
                  widget.icon,
                  size: widget.isSelected ? 21 : 20,
                  color: widget.isSelected ? t.signalCoral : inactiveFg,
                ),
              ),
              AnimatedSize(
                duration: const Duration(milliseconds: 240),
                curve: Curves.easeOutCubic,
                child: widget.isSelected && widget.label.isNotEmpty
                    ? Padding(
                        padding: const EdgeInsets.only(left: 7),
                        child: Text(
                          widget.label.toUpperCase(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: FolioTypography.mono(
                            color: activeFg,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.4,
                          ),
                        ),
                      )
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileAudioHubButton extends StatefulWidget {
  final IconData icon;
  final String tooltip;
  final bool isSelected;
  final bool isAudioPlaying;
  final bool isDark;
  final String? initials;
  final String? avatarUrl;
  final VoidCallback onTap;

  const _ProfileAudioHubButton({
    required this.icon,
    required this.tooltip,
    required this.isSelected,
    required this.isAudioPlaying,
    required this.isDark,
    required this.onTap,
    this.initials,
    this.avatarUrl,
  });

  @override
  State<_ProfileAudioHubButton> createState() => _ProfileAudioHubButtonState();
}

class _ProfileAudioHubButtonState extends State<_ProfileAudioHubButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    final Color ringColor = widget.isSelected
        ? t.signalCoral
        : (widget.isAudioPlaying ? t.petrolTeal : t.borderSubtle);

    return Tooltip(
      message: widget.tooltip,
      child: GestureDetector(
        onTapDown: (_) => setState(() => _isPressed = true),
        onTapUp: (_) => setState(() => _isPressed = false),
        onTapCancel: () => setState(() => _isPressed = false),
        onTap: widget.onTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedScale(
          scale: _isPressed ? 0.90 : 1.0,
          duration: const Duration(milliseconds: 140),
          curve: Curves.easeOutBack,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                width: 62,
                height: 62,
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: t.surfaceCard,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: ringColor,
                    width: widget.isSelected ? 2.2 : 1.3,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: widget.isDark ? 0.45 : 0.12),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: ClipOval(
                  child: Container(
                    color: t.surfaceElevated,
                    alignment: Alignment.center,
                    child: (widget.avatarUrl != null &&
                            widget.avatarUrl!.trim().isNotEmpty)
                        ? Image.network(
                            widget.avatarUrl!,
                            fit: BoxFit.cover,
                            width: 54,
                            height: 54,
                            errorBuilder: (_, __, ___) => _fallbackAvatar(t),
                          )
                        : _fallbackAvatar(t),
                  ),
                ),
              ),
              if (widget.isAudioPlaying)
                Positioned(
                  right: 1,
                  top: 1,
                  child: Container(
                    width: 14,
                    height: 14,
                    decoration: BoxDecoration(
                      color: t.petrolTeal,
                      shape: BoxShape.circle,
                      border: Border.all(color: t.bgCanvas, width: 2),
                    ),
                    child: const Icon(
                      Icons.graphic_eq_rounded,
                      size: 8,
                      color: Colors.white,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _fallbackAvatar(FolioTokens t) {
    if (widget.initials != null && widget.initials!.trim().isNotEmpty) {
      return Text(
        widget.initials!.trim().toUpperCase(),
        style: FolioTypography.mono(
          color: widget.isSelected ? t.signalCoral : t.inkPrimary,
          fontSize: 13,
          fontWeight: FontWeight.w700,
        ),
      );
    }
    return Icon(
      widget.icon,
      size: 22,
      color: widget.isSelected ? t.signalCoral : t.inkPrimary,
    );
  }
}
