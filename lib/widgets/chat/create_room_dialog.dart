import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/services/channel_service.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_buttons.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

class CreateRoomDialog extends StatefulWidget {
  final String channelId;

  const CreateRoomDialog({super.key, required this.channelId});

  @override
  State<CreateRoomDialog> createState() => _CreateRoomDialogState();
}

class _CreateRoomDialogState extends State<CreateRoomDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _passwordController = TextEditingController();
  final ChannelService _channelService = ChannelService();

  String _selectedType = 'text'; // 'text', 'broadcast'
  String? _selectedCategoryId; // Added category selection
  int _maxCapacity = 0; // 0 = unlimited
  bool _isPasswordProtected = false;
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _createRoom() async {
    if (!_formKey.currentState!.validate()) return;

    // Validate password if locked
    if (_isPasswordProtected && _passwordController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(AppLocalizations.of(context)!.passwordRequired)));
      return;
    }

    setState(() => _isLoading = true);

    try {
      await _channelService.createRoom(
        channelId: widget.channelId,
        name: _nameController.text.trim(),
        type: _isPasswordProtected ? 'locked' : _selectedType,
        password:
            _isPasswordProtected ? _passwordController.text.trim() : null,
        categoryId: _selectedCategoryId,
        maxCapacity: _maxCapacity,
      );
      if (mounted) {
        Navigator.pop(context); // Close dialog
      }
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l10n.error(e.toString()))));
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    InputDecoration deco(String label, IconData icon) => InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: t.signalCoral, size: 19),
          filled: true,
          fillColor: t.surfaceElevated,
          labelStyle: FolioTypography.body(fontSize: 13.5, color: t.inkSecondary),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
            borderSide: BorderSide(color: t.borderSubtle),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
            borderSide: BorderSide(color: t.borderSubtle),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
            borderSide: BorderSide(color: t.signalCoral, width: 1.4),
          ),
        );

    return AlertDialog(
      backgroundColor: t.surfaceCard,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
        side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
      ),
      title: Text(
        l10n.createTextChannel,
        style: FolioTypography.display(
          color: t.inkPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w800,
        ),
      ),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _nameController,
                style: FolioTypography.body(color: t.inkPrimary),
                decoration: deco(l10n.channelName, Icons.tag_rounded),
                validator: (val) =>
                    val == null || val.isEmpty ? l10n.required : null,
              ),
              const SizedBox(height: 14),
              // Category Selection
              StreamBuilder<QuerySnapshot>(
                stream: _channelService.streamCategories(widget.channelId),
                builder: (context, snapshot) {
                  List<DropdownMenuItem<String>> categoryItems = [
                    DropdownMenuItem(
                      value: null,
                      child: Text(
                        l10n.chatRoomNoCategory,
                      ),
                    ),
                  ];

                  if (snapshot.hasData) {
                    categoryItems.addAll(snapshot.data!.docs.map((doc) {
                      final data = doc.data() as Map<String, dynamic>;
                      return DropdownMenuItem(
                        value: doc.id,
                        child: Text(data['name'] ?? l10n.category),
                      );
                    }));
                  }

                  return DropdownButtonFormField<String?>(
                    initialValue: _selectedCategoryId,
                    dropdownColor: t.surfaceCard,
                    style: FolioTypography.body(color: t.inkPrimary),
                    decoration: deco(
                      l10n.kategori,
                      Icons.category_rounded,
                    ),
                    items: categoryItems,
                    onChanged: (val) {
                      setState(() => _selectedCategoryId = val);
                    },
                  );
                },
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<String>(
                initialValue: _selectedType,
                dropdownColor: t.surfaceCard,
                style: FolioTypography.body(color: t.inkPrimary),
                decoration: deco(l10n.channelType, Icons.layers_rounded),
                items: [
                  DropdownMenuItem(
                    value: 'text',
                    child: Text(l10n.textChannel),
                  ),
                  DropdownMenuItem(
                    value: 'broadcast',
                    child: Text(l10n.broadcastRoom),
                  ),
                ],
                onChanged: (val) {
                  if (val != null) {
                    setState(() {
                      _selectedType = val;
                    });
                  }
                },
              ),
              const SizedBox(height: 12),
              SwitchListTile(
                title: Text(
                  l10n.chatRoomPasswordProtect,
                  style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
                ),
                value: _isPasswordProtected,
                activeThumbColor: t.signalCoral,
                contentPadding: EdgeInsets.zero,
                onChanged: (val) {
                  setState(() => _isPasswordProtected = val);
                },
              ),
              if (_isPasswordProtected) ...[
                const SizedBox(height: 8),
                TextFormField(
                  controller: _passwordController,
                  obscureText: true,
                  style: FolioTypography.body(color: t.inkPrimary),
                  decoration: deco(l10n.password, Icons.lock_rounded),
                ),
                const SizedBox(height: 14),
              ],
              const SizedBox(height: 12),
              // Capacity Slider
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    l10n.roomCapacity,
                    style: FolioTypography.body(
                      color: t.inkMuted,
                      fontSize: 13,
                    ),
                  ),
                  Text(
                    _maxCapacity == 0 ? l10n.unlimited : "$_maxCapacity",
                    style: FolioTypography.mono(
                      color: t.signalCoral,
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  activeTrackColor: t.signalCoral,
                  inactiveTrackColor: t.borderSubtle,
                  thumbColor: t.signalCoral,
                  overlayColor: t.signalCoral.withValues(alpha: 0.12),
                ),
                child: Slider(
                  value: _maxCapacity.toDouble(),
                  min: 0,
                  max: 99,
                  divisions: 99,
                  label: _maxCapacity == 0 ? l10n.unlimited : "$_maxCapacity",
                  onChanged: (val) {
                    setState(() => _maxCapacity = val.toInt());
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      actionsPadding: const EdgeInsets.fromLTRB(20, 0, 20, 18),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(
            l10n.cancel,
            style: FolioTypography.body(color: t.inkMuted),
          ),
        ),
        FolioTactileButton(
          label: l10n.create,
          height: 40,
          phase: _isLoading ? FolioButtonPhase.loading : FolioButtonPhase.idle,
          onPressed: _isLoading ? null : _createRoom,
        ),
      ],
    );
  }
}
