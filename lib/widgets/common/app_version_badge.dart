import 'package:flutter/material.dart';
import 'package:codex_app/services/app_version_service.dart';
import 'package:codex_app/theme/mobile_folio_theme.dart';

/// Subtle, unobtrusive dynamic version label automatically read from
/// `pubspec.yaml` via `package_info_plus`. Tapping toggles build number.
class AppVersionBadge extends StatefulWidget {
  final bool showBuildByDefault;
  final AlignmentGeometry alignment;
  final EdgeInsetsGeometry padding;
  final Color? color;
  final double fontSize;

  const AppVersionBadge({
    super.key,
    this.showBuildByDefault = false,
    this.alignment = Alignment.center,
    this.padding = const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    this.color,
    this.fontSize = 10.5,
  });

  @override
  State<AppVersionBadge> createState() => _AppVersionBadgeState();
}

class _AppVersionBadgeState extends State<AppVersionBadge> {
  AppVersionInfo? _info;
  late bool _showBuild;

  @override
  void initState() {
    super.initState();
    _showBuild = widget.showBuildByDefault;
    _info = AppVersionService.instance.cached;
    if (_info == null) {
      AppVersionService.instance.load().then((value) {
        if (mounted) setState(() => _info = value);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final info = _info;
    if (info == null || info.shortLabel.isEmpty) {
      return const SizedBox.shrink();
    }
    final t = context.folio;
    final label = _showBuild ? info.fullLabel : info.shortLabel;
    final textColor =
        widget.color ?? t.inkMuted.withValues(alpha: 0.72);

    return Align(
      alignment: widget.alignment,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => setState(() => _showBuild = !_showBuild),
        child: Tooltip(
          message: info.fullLabel,
          child: Padding(
            padding: widget.padding,
            child: Text(
              label,
              style: FolioTypography.mono(
                fontSize: widget.fontSize,
                fontWeight: FontWeight.w600,
                color: textColor,
                letterSpacing: 0.4,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
