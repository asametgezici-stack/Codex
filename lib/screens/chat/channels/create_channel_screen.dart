import 'dart:io' as io;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/services/channel_service.dart';
import 'package:codex_app/theme/channel_theme.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CreateChannelScreen extends StatefulWidget {
  const CreateChannelScreen({super.key});

  @override
  State<CreateChannelScreen> createState() => _CreateChannelScreenState();
}

class _CreateChannelScreenState extends State<CreateChannelScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descController = TextEditingController();
  final ChannelService _channelService = ChannelService();

  dynamic _imageFile; // Can be File or XFile
  bool _isLoading = false;
  // String _selectedChannelType = 'general'; // Removed

  // Member Selection
  final _searchController = TextEditingController();
  String _searchQuery = "";
  final Set<String> _selectedUserIds = {};
  final Map<String, dynamic> _selectedUsers = {}; // id -> data map

  Future<void> _pickImage() async {
    final pickedFile =
        await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _imageFile = kIsWeb ? pickedFile : io.File(pickedFile.path);
      });
    }
  }

  // Random images for channels
  final List<String> _randomImages = [
    'https://images.unsplash.com/photo-1522071820081-009f0129c71c?auto=format&fit=crop&w=500&q=80',
    'https://images.unsplash.com/photo-1521737604893-d14cc237f11d?auto=format&fit=crop&w=500&q=80',
    'https://images.unsplash.com/photo-1493246507139-91e8fad9978e?auto=format&fit=crop&w=500&q=80',
    'https://images.unsplash.com/photo-1510511459019-5dda7724fd82?auto=format&fit=crop&w=500&q=80',
    'https://images.unsplash.com/photo-1524178232363-1fb2b075b655?auto=format&fit=crop&w=500&q=80',
    'https://images.unsplash.com/photo-1511632765486-a01980e01a18?auto=format&fit=crop&w=500&q=80',
    'https://images.unsplash.com/photo-1551818255-e6e10975bc17?auto=format&fit=crop&w=500&q=80',
    'https://images.unsplash.com/photo-1461749280684-dccba630e2f6?auto=format&fit=crop&w=500&q=80',
  ];

  Future<void> _createChannel() async {
      final l10n = AppLocalizations.of(context)!;
    if (_isLoading) return; // Prevent double taps
    if (!_formKey.currentState!.validate()) return;

    // Removing mandatory image check
    /* 
    if (_imageFile == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.pleaseSelectAChannel)),
      );
      return;
    }
    */

    setState(() => _isLoading = true);

    try {
      final userId = FirebaseAuth.instance.currentUser!.uid;
      String imageUrl;

      if (_imageFile != null) {
        // Upload Image if selected
        final ref = FirebaseStorage.instance
            .ref()
            .child('channel_images')
            .child('${DateTime.now().millisecondsSinceEpoch}.jpg');
        if (kIsWeb) {
          final bytes = await (_imageFile as XFile).readAsBytes();
          await ref.putData(bytes, SettableMetadata(contentType: 'image/jpeg'));
        } else {
          await ref.putFile(_imageFile! as io.File);
        }
        imageUrl = await ref.getDownloadURL();
      } else {
        // Select random image
        imageUrl = (_randomImages..shuffle()).first;
      }

      // Check if user already has a channel
      final existingChannels = await FirebaseFirestore.instance
          .collection('channels')
          .where('ownerId', isEqualTo: userId)
          .limit(1)
          .get();

      if (existingChannels.docs.isNotEmpty) {
        throw Exception(AppLocalizations.of(context)!.localeName == 'tr' 
            ? "Zaten bir kanalınız var. Sadece bir kanal oluşturabilirsiniz." 
            : "You already have a channel. You can only create one.");
      }

      // Create Channel
      await _channelService.createChannel(
        name: _nameController.text.trim(),
        description: _descController.text.trim(),
        imageUrl: imageUrl,
        ownerId: userId,
        initialMembers: _selectedUserIds.toList(),
        type: 'general', // Default to general
      );

      if (mounted) {
        Navigator.pop(context); // Return to list
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _toggleUserSelection(String userId, Map<String, dynamic> userData) {
    setState(() {
      if (_selectedUserIds.contains(userId)) {
        _selectedUserIds.remove(userId);
        _selectedUsers.remove(userId);
      } else {
        _selectedUserIds.add(userId);
        _selectedUsers[userId] = userData;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final currentUserId = FirebaseAuth.instance.currentUser?.uid;

    return Scaffold(
      backgroundColor: ChannelTheme.darkBackground,
      appBar: AppBar(
        title: Text(l10n.createChannelTitle,
            style: GoogleFonts.outfit(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image Picker
              Center(
                child: GestureDetector(
                  onTap: _pickImage,
                  child: Container(
                    width: 140,
                    height: 140,
                    decoration: BoxDecoration(
                      color: ChannelTheme.matteSurface,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white10, width: 2),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.3),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        )
                      ],
                      image: _imageFile != null
                          ? DecorationImage(
                              image: (kIsWeb
                                  ? NetworkImage((_imageFile as XFile).path)
                                  : FileImage(_imageFile! as io.File)) as ImageProvider,
                              fit: BoxFit.cover)
                          : null,
                    ),
                    child: _imageFile == null
                        ? Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.add_a_photo_rounded,
                                  size: 32, color: ChannelTheme.accentColor),
                              const SizedBox(height: 8),
                              Text(l10n.addImage ?? "Select", 
                                style: GoogleFonts.outfit(color: Colors.white24, fontSize: 12, fontWeight: FontWeight.bold))
                            ],
                          )
                        : null,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Name Field
              TextFormField(
                controller: _nameController,
                style: GoogleFonts.outfit(color: Colors.white),
                decoration: ChannelTheme.inputDecoration(
                  label: l10n.channelName,
                  hint: l10n.channelNameHint,
                  icon: Icons.tag_rounded,
                ),
                validator: (v) => v!.isEmpty ? l10n.fillAllFields : null,
              ),
              const SizedBox(height: 20),

              // Description Field
              TextFormField(
                controller: _descController,
                maxLines: 3,
                style: GoogleFonts.outfit(color: Colors.white),
                decoration: ChannelTheme.inputDecoration(
                  label: l10n.channelDesc,
                  icon: Icons.info_outline_rounded,
                ),
                validator: (v) => v!.isEmpty ? l10n.fillAllFields : null,
              ),
              const SizedBox(height: 30),

              // Member Selection Section
              Text("${l10n.addMembers} (${_selectedUserIds.length})",
                  style: GoogleFonts.outfit(
                      color: ChannelTheme.accentColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 18)),
              const SizedBox(height: 10),

              // Selected Members Chips
              if (_selectedUserIds.isNotEmpty)
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _selectedUsers.values.map((user) {
                    return Chip(
                      avatar: CircleAvatar(
                        backgroundImage: NetworkImage(user['profilePic'] ??
                            'https://picsum.photos/50'),
                      ),
                      label: Text(user['name'] ?? 'User'),
                      onDeleted: () => _toggleUserSelection(
                          user['uid'], user), // Use map logic update
                    );
                  }).toList(),
                ),

              const SizedBox(height: 10),

              // Search Bar
              TextField(
                controller: _searchController,
                style: GoogleFonts.outfit(color: Colors.white, fontSize: 13),
                onChanged: (v) => setState(() => _searchQuery = v),
                decoration: ChannelTheme.inputDecoration(
                  label: l10n.searchUser,
                  icon: Icons.search_rounded,
                ),
              ),

              const SizedBox(height: 10),

              // User List (Limited height)
              SizedBox(
                height: 200,
                child: StreamBuilder<QuerySnapshot>(
                  stream: FirebaseFirestore.instance
                      .collection('users')
                      .limit(20)
                      .snapshots(),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData)
                      return const Center(child: CircularProgressIndicator());
                    final users = snapshot.data!.docs.where((doc) {
                      if (doc.id == currentUserId) return false;
                      final data = doc.data() as Map<String, dynamic>;
                      final name =
                          (data['name'] ?? "").toString().toLowerCase();
                      final username =
                          (data['username'] ?? "").toString().toLowerCase();
                      final query = _searchQuery.toLowerCase();
                      return query.isEmpty ||
                          name.contains(query) ||
                          username.contains(query);
                    }).toList();

                    if (users.isEmpty)
                      return Center(child: Text(l10n.userNotFound, 
                        style: GoogleFonts.outfit(color: Colors.white24, fontSize: 16)));

                    return ListView.builder(
                      itemCount: users.length,
                      itemBuilder: (context, index) {
                        final userData =
                            users[index].data() as Map<String, dynamic>;
                        final otherUserId = users[index].id;
                        final isSelected =
                            _selectedUserIds.contains(otherUserId);
                        // Store uid for chip removal
                        userData['uid'] = otherUserId;

                        return ListTile(
                          leading: CircleAvatar(
                            radius: 20,
                            backgroundImage: NetworkImage(
                                userData["profilePic"] ??
                                    "https://picsum.photos/150"),
                          ),
                          title: Text(userData["name"] ?? l10n.unknown, 
                            style: GoogleFonts.outfit(color: isSelected ? Colors.white : Colors.white70, fontWeight: isSelected ? FontWeight.bold : FontWeight.w500)),
                          trailing: Icon(
                            isSelected
                                ? Icons.check_circle_rounded
                                : Icons.add_circle_outline_rounded,
                            color: isSelected ? ChannelTheme.accentColor : Colors.white10,
                          ),
                          onTap: () =>
                              _toggleUserSelection(otherUserId, userData),
                        );
                      },
                    );
                  },
                ),
              ),

              const SizedBox(height: 30),

              // Create Button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _createChannel,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ChannelTheme.accentColor,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                    elevation: 10,
                    shadowColor: ChannelTheme.accentColor.withValues(alpha: 0.4),
                  ),
                  child: _isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : Text(l10n.createChannel,
                          style: GoogleFonts.outfit(
                              fontSize: 16,
                              fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 30), // Bottom padding
            ],
          ),
        ),
      ),
    );
  }
}
