import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:codex_app/services/channel_service.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_buttons.dart';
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
        l10n.editChannel,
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
              Center(
                child: GestureDetector(
                  onTap: _pickImage,
                  child: Stack(
                    children: [
                      Container(
                        width: 104,
                        height: 104,
                        decoration: BoxDecoration(
                          color: t.surfaceElevated,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: t.signalCoral.withValues(alpha: 0.45),
                            width: 2,
                          ),
                          image: DecorationImage(
                            image: _newImageFile != null
                                ? (kIsWeb
                                    ? NetworkImage((_newImageFile as XFile).path)
                                    : FileImage(_newImageFile! as File))
                                    as ImageProvider
                                : NetworkImage(widget.currentImage),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Positioned(
                        right: 2,
                        bottom: 2,
                        child: Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: t.signalCoral,
                            shape: BoxShape.circle,
                            border: Border.all(color: t.surfaceCard, width: 2),
                          ),
                          child: const Icon(
                            Icons.camera_alt_rounded,
                            size: 16,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _nameController,
                style: FolioTypography.body(color: t.inkPrimary),
                decoration: deco(l10n.channelName, Icons.tag_rounded),
                validator: (val) => val!.isEmpty ? l10n.required : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _imageController,
                style: FolioTypography.body(color: t.inkPrimary),
                decoration: deco(l10n.imageUrlOptional, Icons.link_rounded),
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _descController,
                style: FolioTypography.body(color: t.inkPrimary),
                decoration: deco(
                  l10n.channelDescription,
                  Icons.description_rounded,
                ),
                maxLines: 3,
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
          label: l10n.save,
          height: 40,
          phase: _isLoading ? FolioButtonPhase.loading : FolioButtonPhase.idle,
          onPressed: _isLoading ? null : _saveChanges,
        ),
      ],
    );
  }
}
