import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/services/channel_service.dart';
import 'package:codex_app/theme/channel_theme.dart';
import 'package:google_fonts/google_fonts.dart';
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

  String _selectedType = 'text'; // 'text', 'broadcast', 'voice'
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
        type: _selectedType,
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
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Error: $e")));
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    // Basic L10n fallback or use english strings if l10n unavailable
    // Assuming context has l10n access

    return AlertDialog(
      backgroundColor: ChannelTheme.matteSurface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      title: Text(AppLocalizations.of(context)!.createTextChannel,
          style: GoogleFonts.outfit(color: Colors.white, fontWeight: FontWeight.bold)),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _nameController,
              style: GoogleFonts.outfit(color: Colors.white),
              decoration: ChannelTheme.inputDecoration(
                label: AppLocalizations.of(context)!.channelName,
                icon: Icons.tag_rounded,
              ),
              validator: (val) => val == null || val.isEmpty
                  ? AppLocalizations.of(context)!.required
                  : null,
            ),
            const SizedBox(height: 16),
            // Category Selection
            StreamBuilder<QuerySnapshot>(
              stream: _channelService.streamCategories(widget.channelId),
              builder: (context, snapshot) {
                List<DropdownMenuItem<String>> categoryItems = [
                  DropdownMenuItem(
                      value: null,
                      child: Text(AppLocalizations.of(context)!.localeName == 'tr' ? "Kategori Yok" : "No Category")),
                ];

                if (snapshot.hasData) {
                  categoryItems.addAll(snapshot.data!.docs.map((doc) {
                    final data = doc.data() as Map<String, dynamic>;
                    return DropdownMenuItem(
                      value: doc.id,
                      child: Text(data['name'] ?? 'Category'),
                    );
                  }));
                }

                return DropdownButtonFormField<String?>(
                  value: _selectedCategoryId,
                  dropdownColor: ChannelTheme.matteSurface,
                  style: GoogleFonts.outfit(color: Colors.white),
                  decoration: ChannelTheme.inputDecoration(
                    label: AppLocalizations.of(context)!.localeName == 'tr' ? "Kategori" : "Category",
                    icon: Icons.category_rounded,
                  ),
                  items: categoryItems,
                  onChanged: (val) {
                    setState(() => _selectedCategoryId = val);
                  },
                );
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _selectedType,
              dropdownColor: ChannelTheme.matteSurface,
              style: GoogleFonts.outfit(color: Colors.white),
              decoration: ChannelTheme.inputDecoration(
                label: AppLocalizations.of(context)!.channelType,
                icon: Icons.layers_rounded,
              ),
              items: [
                DropdownMenuItem(
                    value: 'text',
                    child: Text(AppLocalizations.of(context)!.textChannel)),
                DropdownMenuItem(
                    value: 'broadcast',
                    child: Text(AppLocalizations.of(context)!.broadcastRoom)),
                DropdownMenuItem(
                    value: 'voice',
                    child: Text(l10n.voiceRoomFree)),
              ],
              onChanged: (val) {
                if (val != null) {
                  setState(() {
                    _selectedType = val;
                    if (val == 'voice') {
                      _maxCapacity = 5;
                    }
                  });
                }
              },
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              title: Text(AppLocalizations.of(context)!.localeName == 'tr' ? "Şifre Koru" : "Password Protect",
                  style: GoogleFonts.outfit(color: Colors.white, fontSize: 14)),
              value: _isPasswordProtected,
              activeColor: ChannelTheme.accentColor,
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
                style: GoogleFonts.outfit(color: Colors.white),
                decoration: ChannelTheme.inputDecoration(
                  label: AppLocalizations.of(context)!.password,
                  icon: Icons.lock_rounded,
                ),
              ),
              const SizedBox(height: 16),
            ],
            if (_selectedType == 'voice') ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: ChannelTheme.accentColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: ChannelTheme.accentColor.withOpacity(0.3)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.info_outline, color: ChannelTheme.accentColor, size: 20),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        "Voice rooms are limited to 5 members in free mode.",
                        style: GoogleFonts.outfit(color: Colors.white70, fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            if (_selectedType != 'voice') ...[
              const SizedBox(height: 16),
              // Capacity Slider
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(AppLocalizations.of(context)!.roomCapacity,
                      style: GoogleFonts.outfit(color: Colors.white38, fontSize: 13)),
                  Text(
                      _maxCapacity == 0
                           ? AppLocalizations.of(context)!.unlimited
                          : "$_maxCapacity",
                      style: GoogleFonts.outfit(
                          color: ChannelTheme.accentColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 14)),
                ],
              ),
              const SizedBox(height: 8),
              SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  activeTrackColor: ChannelTheme.accentColor,
                  inactiveTrackColor: Colors.white10,
                  thumbColor: ChannelTheme.accentColor,
                  overlayColor: ChannelTheme.accentColor.withOpacity(0.1),
                ),
                child: Slider(
                  value: _maxCapacity.toDouble(),
                  min: 0,
                  max: 99,
                  divisions: 99,
                  label: _maxCapacity == 0
                      ? AppLocalizations.of(context)!.unlimited
                      : "$_maxCapacity",
                  onChanged: (val) {
                    setState(() => _maxCapacity = val.toInt());
                  },
                ),
              ),
            ]
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(AppLocalizations.of(context)!.cancel,
              style: GoogleFonts.outfit(color: Colors.white54)),
        ),
        if (_isLoading)
          const Center(child: CircularProgressIndicator(color: ChannelTheme.accentColor))
        else
          TextButton(
            onPressed: _createRoom,
            child: Text(AppLocalizations.of(context)!.create,
                style: GoogleFonts.outfit(
                    color: ChannelTheme.accentColor, fontWeight: FontWeight.bold)),
          ),
      ],
    );
  }
}
