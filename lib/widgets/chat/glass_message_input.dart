import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../theme/mobile_folio_theme.dart';

class GlassMessageInput extends StatefulWidget {
  final TextEditingController controller;
  final bool isUploading;
  final bool isEditing;
  final bool isRecording;
  final int recordingSeconds;
  final List<double> liveAmplitudes;
  final Map<String, dynamic>? replyMessage;
  final String currentUserId;
  final String otherUserName;
  final VoidCallback onPickImage;
  final VoidCallback? onOpenAttachments;
  final VoidCallback? onStartVoiceRecording;
  final VoidCallback? onStopAndSendVoice;
  final VoidCallback? onCancelVoiceRecording;
  final VoidCallback onSendMessage;
  final VoidCallback onCancelReplyOrEdit;
  final Function(String) onChanged;

  const GlassMessageInput({
    super.key,
    required this.controller,
    required this.isUploading,
    required this.isEditing,
    this.isRecording = false,
    this.recordingSeconds = 0,
    this.liveAmplitudes = const [],
    this.replyMessage,
    required this.currentUserId,
    required this.otherUserName,
    required this.onPickImage,
    this.onOpenAttachments,
    this.onStartVoiceRecording,
    this.onStopAndSendVoice,
    this.onCancelVoiceRecording,
    required this.onSendMessage,
    required this.onCancelReplyOrEdit,
    required this.onChanged,
  });

  /// Safely deletes a temporary recorded `.m4a` voice file after upload completes or cancels.
  static Future<void> cleanupTempVoiceFile(String? path) async {
    if (path == null || path.isEmpty) return;
    try {
      final file = File(path);
      if (await file.exists()) {
        await file.delete();
      }
    } catch (_) {}
  }

  @override
  State<GlassMessageInput> createState() => _GlassMessageInputState();
}

class _GlassMessageInputState extends State<GlassMessageInput> {
  static const double _cancelThresholdPx = -88.0;
  static const double _lockThresholdPx = -54.0;

  bool _hasText = false;
  bool _isHoldRecording = false;
  bool _isVoiceLocked = false;
  double _slideCancelOffset = 0.0;
  double _swipeLockOffset = 0.0;

  @override
  void initState() {
    super.initState();
    _hasText = widget.controller.text.trim().isNotEmpty;
    widget.controller.addListener(_syncTextState);
  }

  @override
  void didUpdateWidget(covariant GlassMessageInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_syncTextState);
      widget.controller.addListener(_syncTextState);
    }
    if (oldWidget.isRecording && !widget.isRecording) {
      _isHoldRecording = false;
      _isVoiceLocked = false;
      _slideCancelOffset = 0.0;
      _swipeLockOffset = 0.0;
    }
    _syncTextState();
  }

  @override
  void dispose() {
    widget.controller.removeListener(_syncTextState);
    super.dispose();
  }

  void _syncTextState() {
    final next = widget.controller.text.trim().isNotEmpty;
    if (next != _hasText && mounted) {
      setState(() => _hasText = next);
    }
  }

  void _startLockedRecording() {
    if (widget.isUploading || widget.isRecording) return;
    setState(() {
      _isHoldRecording = false;
      _isVoiceLocked = true;
      _slideCancelOffset = 0.0;
      _swipeLockOffset = 0.0;
    });
    widget.onStartVoiceRecording?.call();
  }

  void _handleMicLongPressStart(LongPressStartDetails _) {
    if (widget.isUploading || widget.isRecording) return;
    HapticFeedback.mediumImpact();
    setState(() {
      _isHoldRecording = true;
      _isVoiceLocked = false;
      _slideCancelOffset = 0.0;
      _swipeLockOffset = 0.0;
    });
    widget.onStartVoiceRecording?.call();
  }

  void _handleMicLongPressMoveUpdate(LongPressMoveUpdateDetails details) {
    if (!_isHoldRecording || _isVoiceLocked || !widget.isRecording) return;
    final dx = details.offsetFromOrigin.dx.clamp(-140.0, 0.0);
    final dy = details.offsetFromOrigin.dy.clamp(-95.0, 0.0);

    if (dx <= _cancelThresholdPx) {
      HapticFeedback.heavyImpact();
      setState(() {
        _isHoldRecording = false;
        _isVoiceLocked = false;
        _slideCancelOffset = 0.0;
        _swipeLockOffset = 0.0;
      });
      widget.onCancelVoiceRecording?.call();
      return;
    }

    if (dy <= _lockThresholdPx) {
      HapticFeedback.mediumImpact();
      setState(() {
        _isHoldRecording = false;
        _isVoiceLocked = true;
        _slideCancelOffset = 0.0;
        _swipeLockOffset = 0.0;
      });
      return;
    }

    setState(() {
      _slideCancelOffset = dx;
      _swipeLockOffset = dy;
    });
  }

  void _handleMicLongPressEnd(LongPressEndDetails _) {
    if (!_isHoldRecording) return;
    final shouldSend = !_isVoiceLocked && widget.isRecording;
    setState(() {
      _isHoldRecording = false;
      _slideCancelOffset = 0.0;
      _swipeLockOffset = 0.0;
    });
    if (shouldSend) {
      widget.onStopAndSendVoice?.call();
    }
  }

  String _formatRecTime(int seconds) {
    final m = seconds ~/ 60;
    final s = seconds % 60;
    return '$m:${s.toString().padLeft(2, '0')}';
  }

  String _replyPreview(Map<String, dynamic> reply, AppLocalizations l10n) {
    final rType = reply['type']?.toString() ?? 'text';
    if (rType == 'image') return '📷 ${l10n.photoMessage}';
    if (rType == 'audio') return '🎤 ${l10n.audioMessage}';
    if (rType == 'story') {
      return '📖 ${reply['storyTitle'] ?? reply['content'] ?? ''}';
    }
    if (rType == 'quote') {
      return '❝ ${reply['quoteText'] ?? reply['content'] ?? ''}';
    }
    if (rType == 'teaser') return '✨ ${l10n.codyTitle}';
    return reply['content']?.toString() ?? '';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final bool showSend = _hasText || widget.isEditing;
    final double cancelProgress =
        (_slideCancelOffset / _cancelThresholdPx).clamp(0.0, 1.0);
    final double lockProgress =
        (_swipeLockOffset / _lockThresholdPx).clamp(0.0, 1.0);

    return Container(
      decoration: BoxDecoration(
        color: t.bgCanvas,
        border: Border(
          top: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.replyMessage != null || widget.isEditing)
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
                decoration: BoxDecoration(
                  color: t.surfaceCard,
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  border: Border.all(
                    color: t.borderSubtle,
                    width: FolioMetrics.hairline,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 3,
                      height: 32,
                      decoration: BoxDecoration(
                        color: widget.isEditing ? t.petrolTeal : t.signalCoral,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Icon(
                      widget.isEditing
                          ? Icons.edit_outlined
                          : Icons.reply_rounded,
                      color: widget.isEditing ? t.petrolTeal : t.signalCoral,
                      size: 18,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.isEditing
                                ? l10n.editMessage
                                : '${l10n.replyMessage}: ${widget.replyMessage!['senderId'] == widget.currentUserId ? l10n.you : widget.otherUserName}',
                            style: FolioTypography.body(
                              color: t.inkPrimary,
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          if (!widget.isEditing &&
                              widget.replyMessage != null) ...[
                            const SizedBox(height: 2),
                            Text(
                              _replyPreview(widget.replyMessage!, l10n),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: FolioTypography.body(
                                color: t.inkSecondary,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.close_rounded,
                          color: t.inkMuted, size: 18),
                      onPressed: widget.onCancelReplyOrEdit,
                      visualDensity: VisualDensity.compact,
                    ),
                  ],
                ),
              ),
            ),
          if (widget.isRecording)
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 9, 12, 12),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Swipe-up lock / slide-left cancel gesture hint banner
                  Padding(
                    padding: const EdgeInsets.only(bottom: 7),
                    child: Row(
                      children: [
                        Transform.translate(
                          offset: Offset(_slideCancelOffset * 0.25, 0),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 9, vertical: 4),
                            decoration: BoxDecoration(
                              color: Color.lerp(
                                t.surfaceCard,
                                t.statusDanger.withValues(alpha: 0.18),
                                cancelProgress,
                              ),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: Color.lerp(
                                  t.borderSubtle,
                                  t.statusDanger,
                                  cancelProgress,
                                )!,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.chevron_left_rounded,
                                  size: 15,
                                  color: cancelProgress > 0.35
                                      ? t.statusDanger
                                      : t.inkMuted,
                                ),
                                Text(
                                  l10n.cancel,
                                  style: FolioTypography.mono(
                                    color: cancelProgress > 0.35
                                        ? t.statusDanger
                                        : t.inkMuted,
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const Spacer(),
                        Transform.translate(
                          offset: Offset(0, _swipeLockOffset * 0.25),
                          child: GestureDetector(
                            onTap: _isVoiceLocked
                                ? null
                                : () {
                                    HapticFeedback.selectionClick();
                                    setState(() {
                                      _isVoiceLocked = true;
                                      _isHoldRecording = false;
                                      _swipeLockOffset = 0;
                                    });
                                  },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 9, vertical: 4),
                              decoration: BoxDecoration(
                                color: (_isVoiceLocked || lockProgress > 0.4)
                                    ? t.signalCoral.withValues(alpha: 0.16)
                                    : t.surfaceCard,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: (_isVoiceLocked || lockProgress > 0.4)
                                      ? t.signalCoral
                                      : t.borderSubtle,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    _isVoiceLocked
                                        ? Icons.lock_rounded
                                        : Icons.lock_open_rounded,
                                    size: 13,
                                    color:
                                        (_isVoiceLocked || lockProgress > 0.4)
                                            ? t.signalCoral
                                            : t.inkSecondary,
                                  ),
                                  const SizedBox(width: 4),
                                  Icon(
                                    _isVoiceLocked
                                        ? Icons.check_rounded
                                        : Icons.keyboard_arrow_up_rounded,
                                    size: 14,
                                    color:
                                        (_isVoiceLocked || lockProgress > 0.4)
                                            ? t.signalCoral
                                            : t.inkMuted,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: widget.onCancelVoiceRecording,
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: t.statusDanger.withValues(alpha: 0.14),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: t.statusDanger.withValues(alpha: 0.4),
                            ),
                          ),
                          child: Icon(
                            Icons.delete_outline_rounded,
                            color: t.statusDanger,
                            size: 20,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: GestureDetector(
                          onHorizontalDragUpdate: (details) {
                            if ((details.primaryDelta ?? 0) < 0) {
                              setState(() {
                                _slideCancelOffset = (_slideCancelOffset +
                                        details.primaryDelta!)
                                    .clamp(-140.0, 0.0);
                              });
                              if (_slideCancelOffset <= _cancelThresholdPx) {
                                HapticFeedback.heavyImpact();
                                _slideCancelOffset = 0.0;
                                widget.onCancelVoiceRecording?.call();
                              }
                            }
                          },
                          onHorizontalDragEnd: (_) {
                            if (mounted && _slideCancelOffset != 0.0) {
                              setState(() => _slideCancelOffset = 0.0);
                            }
                          },
                          child: Transform.translate(
                            offset: Offset(_slideCancelOffset * 0.35, 0),
                            child: Container(
                              height: 44,
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 14),
                              decoration: BoxDecoration(
                                color: t.surfaceCard,
                                borderRadius: BorderRadius.circular(22),
                                border: Border.all(
                                  color: cancelProgress > 0.4
                                      ? t.statusDanger
                                      : t.signalCoral.withValues(alpha: 0.5),
                                ),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 9,
                                    height: 9,
                                    decoration: BoxDecoration(
                                      color: t.statusDanger,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    _formatRecTime(widget.recordingSeconds),
                                    style: FolioTypography.mono(
                                      color: t.inkPrimary,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: List.generate(16, (i) {
                                        final amp =
                                            i < widget.liveAmplitudes.length
                                                ? widget.liveAmplitudes[widget
                                                        .liveAmplitudes.length -
                                                    1 -
                                                    i]
                                                : 0.2;
                                        return AnimatedContainer(
                                          duration:
                                              const Duration(milliseconds: 120),
                                          width: 2.5,
                                          height: (amp.clamp(0.15, 1.0) * 22)
                                              .clamp(4.0, 22.0),
                                          decoration: BoxDecoration(
                                            color: cancelProgress > 0.4
                                                ? t.statusDanger
                                                : t.signalCoral,
                                            borderRadius:
                                                BorderRadius.circular(2),
                                          ),
                                        );
                                      }),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      GestureDetector(
                        onTap: widget.onStopAndSendVoice,
                        child: Container(
                          height: 46,
                          width: 46,
                          decoration: BoxDecoration(
                            color: t.signalCoral,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.arrow_upward_rounded,
                            color: Colors.white,
                            size: 22,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            )
          else
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 9, 12, 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: t.surfaceCard,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: t.borderSubtle,
                          width: FolioMetrics.hairline,
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          IconButton(
                            onPressed: widget.isUploading
                                ? null
                                : (widget.onOpenAttachments ??
                                    widget.onPickImage),
                            icon: Icon(
                              Icons.add_circle_outline_rounded,
                              color: widget.isUploading
                                  ? t.inkMuted
                                  : t.signalCoral,
                              size: 23,
                            ),
                          ),
                          Expanded(
                            child: TextField(
                              controller: widget.controller,
                              onChanged: widget.onChanged,
                              textCapitalization: TextCapitalization.sentences,
                              style: FolioTypography.body(
                                color: t.inkPrimary,
                                fontSize: 14.5,
                              ),
                              decoration: InputDecoration(
                                hintText: l10n.writeMessage,
                                hintStyle: FolioTypography.body(
                                  color: t.inkMuted,
                                  fontSize: 14.5,
                                ),
                                border: InputBorder.none,
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 2,
                                  vertical: 11,
                                ),
                              ),
                              minLines: 1,
                              maxLines: 5,
                            ),
                          ),
                          if (!_hasText)
                            IconButton(
                              onPressed:
                                  widget.isUploading ? null : widget.onPickImage,
                              icon: Icon(
                                Icons.photo_camera_outlined,
                                color: widget.isUploading
                                    ? t.inkMuted
                                    : t.inkSecondary,
                                size: 21,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: showSend
                        ? widget.onSendMessage
                        : (widget.isUploading ? null : _startLockedRecording),
                    onLongPressStart:
                        (!showSend && !widget.isUploading)
                            ? _handleMicLongPressStart
                            : null,
                    onLongPressMoveUpdate:
                        (!showSend && !widget.isUploading)
                            ? _handleMicLongPressMoveUpdate
                            : null,
                    onLongPressEnd:
                        (!showSend && !widget.isUploading)
                            ? _handleMicLongPressEnd
                            : null,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      height: 46,
                      width: 46,
                      decoration: BoxDecoration(
                        color: widget.isEditing
                            ? t.petrolTeal
                            : (showSend ? t.signalCoral : t.contrastBlock),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: showSend ? t.signalCoral : t.borderSubtle,
                          width: 1.2,
                        ),
                      ),
                      child: Icon(
                        widget.isEditing
                            ? Icons.check_rounded
                            : (showSend
                                ? Icons.arrow_upward_rounded
                                : Icons.mic_rounded),
                        color: showSend ? Colors.white : t.contrastInk,
                        size: 22,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
