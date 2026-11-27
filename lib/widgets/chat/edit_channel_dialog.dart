import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:codex_app/services/channel_service.dart';
import 'package:codex_app/theme/channel_theme.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

class EditChannelDialog extends StatefulWidget {
  final String channelId;
  final String currentName;
  final String currentImage;
  final String currentDescription;

  const EditChannelDialog({
    super.key,
    required this.channelId,
    required this.currentName,
    required this.currentImage,
    required this.currentDescription,
  });

  @override
  State<EditChannelDialog> createState() => _EditChannelDialogState();
}

class _EditChannelDialogState extends State<EditChannelDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _imageController;
  late TextEditingController _descController;
  final ChannelService _channelService = ChannelService();

  dynamic _newImageFile; // Can be File or XFile
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.currentName);
    _imageController = TextEditingController(text: widget.currentImage);
    _descController = TextEditingController(text: widget.currentDescription);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _imageController.dispose();
    _descController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final pickedFile =
        await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _newImageFile = kIsWeb ? pickedFile : File(pickedFile.path);
      });
    }
  }

  Future<void> _saveChanges() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    try {
      String imageUrl = _imageController.text.trim();

      // Upload new image if picked
      if (_newImageFile != null) {
        final ref = FirebaseStorage.instance.ref().child('channel_images').child(
            '${widget.channelId}_${DateTime.now().millisecondsSinceEpoch}.jpg');
        
        if (kIsWeb) {
          final bytes = await (_newImageFile as XFile).readAsBytes();
          await ref.putData(bytes, SettableMetadata(contentType: 'image/jpeg'));
        } else {
          await ref.putFile(_newImageFile! as File);
        }
        imageUrl = await ref.getDownloadURL();
      }

      await _channelService.updateChannelDetails(
        channelId: widget.channelId,
        name: _nameController.text.trim(),
        imageUrl: imageUrl,
        description: _descController.text.trim(),
      );
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted)
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Error: $e")));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AlertDialog(
      backgroundColor: ChannelTheme.matteSurface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      title: Text(AppLocalizations.of(context)!.editChannel,
          style: GoogleFonts.outfit(color: Colors.white, fontWeight: FontWeight.bold)),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: GestureDetector(
                  onTap: _pickImage,
                  child: Stack(
                    children: [
                      Container(
                        width: 110,
                        height: 110,
                        decoration: BoxDecoration(
                          color: ChannelTheme.darkBackground,
                          shape: BoxShape.circle,
                          border: Border.all(color: ChannelTheme.accentColor.withOpacity(0.3), width: 2),
                          image: DecorationImage(
                            image: _newImageFile != null
                                ? (kIsWeb 
                                    ? NetworkImage((_newImageFile as XFile).path) 
                                    : FileImage(_newImageFile! as File)) as ImageProvider
                                : NetworkImage(widget.currentImage),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Positioned(
                        right: 4,
                        bottom: 4,
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: const BoxDecoration(
                              color: ChannelTheme.accentColor,
                              shape: BoxShape.circle),
                          child: const Icon(Icons.camera_alt_rounded,
                              size: 18, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _nameController,
                style: GoogleFonts.outfit(color: Colors.white),
                decoration: ChannelTheme.inputDecoration(
                  label: AppLocalizations.of(context)!.channelName,
                  icon: Icons.tag_rounded,
                ),
                validator: (val) => val!.isEmpty
                    ? AppLocalizations.of(context)!.required
                    : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _imageController,
                style: GoogleFonts.outfit(color: Colors.white),
                decoration: ChannelTheme.inputDecoration(
                  label: l10n.imageUrlOptional,
                  icon: Icons.link_rounded,
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descController,
                style: GoogleFonts.outfit(color: Colors.white),
                decoration: ChannelTheme.inputDecoration(
                  label: AppLocalizations.of(context)!.channelDescription,
                  icon: Icons.description_rounded,
                ),
                maxLines: 3,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(AppLocalizations.of(context)!.cancel, style: GoogleFonts.outfit(color: Colors.white54))),
        if (_isLoading)
          const Center(child: CircularProgressIndicator(color: ChannelTheme.accentColor))
        else
          TextButton(
              onPressed: _saveChanges,
              child: Text(AppLocalizations.of(context)!.save, style: GoogleFonts.outfit(color: ChannelTheme.accentColor, fontWeight: FontWeight.bold))),
      ],
    );
  }
}
