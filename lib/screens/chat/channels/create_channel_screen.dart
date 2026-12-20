import 'dart:io' as io;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/services/channel_service.dart';
import 'package:codex_app/services/image_compression_service.dart';
import 'package:codex_app/theme/channel_theme.dart';
import 'package:codex_app/theme/mobile_folio_theme.dart';
import 'package:codex_app/widgets/common/codex_cached_image.dart';
import 'package:codex_app/widgets/mobile/folio_bento.dart';
import 'package:codex_app/widgets/mobile/folio_buttons.dart';
import 'package:codex_app/widgets/skeleton/skeleton_loaders.dart';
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
  String _selectedCategory = 'general';
  bool _isMature = false;
  bool _isVip = false;
  int _ownedClubCount = 0;
  int _maxClubsAllowed = 3;
  bool _hasUnlimitedSlots = false;

  // Member Selection (BILLING-SAFE: one-shot get in initState, ZERO live users stream!)
  final _searchController = TextEditingController();
  String _searchQuery = "";
  final Set<String> _selectedUserIds = {};
  final Map<String, dynamic> _selectedUsers = {}; // id -> data map
  late final Future<QuerySnapshot<Map<String, dynamic>>> _usersFuture;

  @override
  void initState() {
    super.initState();
    _usersFuture = FirebaseFirestore.instance
        .collection('users')
        .limit(20)
        .get();
    _loadCreationQuota();
  }

  Future<void> _loadCreationQuota() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;
    try {
      final results = await Future.wait([
        FirebaseFirestore.instance.collection('users').doc(uid).get(),
        FirebaseFirestore.instance
            .collection('channels')
            .where('ownerId', isEqualTo: uid)
            .limit(10)
            .get(),
      ]);
      final uData =
          (results[0] as DocumentSnapshot<Map<String, dynamic>>).data();
      final ownedDocs =
          (results[1] as QuerySnapshot<Map<String, dynamic>>).docs;
      final isAdmin = uData?['isAdmin'] == true || uData?['role'] == 'admin';
      final isPro = ChannelService.isActivePremiumData(uData);
      final extraSlots = ((uData?['extraClubSlots'] as num?)?.toInt() ?? 0)
          .clamp(0, 20);
      if (!mounted) return;
      setState(() {
        _ownedClubCount = ownedDocs.length;
        _hasUnlimitedSlots = isAdmin || isPro;
        _maxClubsAllowed = 3 + extraSlots;
      });
    } catch (_) {}
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    _searchController.dispose();
    super.dispose();
  }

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
        // Upload compressed channel image if selected
        imageUrl = await ImageCompressionService.uploadImage(
          file: _imageFile,
          storagePath:
              'channel_images/${userId}_${DateTime.now().millisecondsSinceEpoch}.jpg',
          preset: ImageUploadPreset.avatar,
        );
      } else {
        // Select random image
        imageUrl = (_randomImages..shuffle()).first;
      }

      // Anti-spam club creation quota: max 3 clubs (+ extraClubSlots) unless Premium/Admin
      final results = await Future.wait([
        FirebaseFirestore.instance.collection('users').doc(userId).get(),
        FirebaseFirestore.instance
            .collection('channels')
            .where('ownerId', isEqualTo: userId)
            .limit(10)
            .get(),
      ]);
      final uData =
          (results[0] as DocumentSnapshot<Map<String, dynamic>>).data();
      final existingChannels =
          results[1] as QuerySnapshot<Map<String, dynamic>>;
      final isAdmin = uData?['isAdmin'] == true || uData?['role'] == 'admin';
      final isPro = ChannelService.isActivePremiumData(uData);
      final extraSlots =
          ((uData?['extraClubSlots'] as num?)?.toInt() ?? 0).clamp(0, 20);
      final maxAllowed = 3 + extraSlots;

      if (!isAdmin && !isPro && existingChannels.docs.length >= maxAllowed) {
        if (!mounted) return;
        final isTr = Localizations.localeOf(context).languageCode == 'tr';
        throw Exception(
          isTr
              ? 'En fazla $maxAllowed kitap kulübü oluşturabilirsiniz. Sınırsız kulüp için Codex Pro\'ya geçin.'
              : 'You can create up to $maxAllowed book clubs. Upgrade to Codex Pro for unlimited clubs.',
        );
      }

      // Create Book Club
      await _channelService.createChannel(
        name: _nameController.text.trim(),
        description: _descController.text.trim(),
        imageUrl: imageUrl,
        ownerId: userId,
        initialMembers: _selectedUserIds.toList(),
        type: 'general',
        category: _selectedCategory,
        isPublic: true,
        isMature: _isMature,
        isVip: _isVip,
      );

      if (mounted) {
        Navigator.pop(context); // Return to list
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context)!.error(e.toString()))),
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
    final t = context.folio;
    final currentUserId = FirebaseAuth.instance.currentUser?.uid;

    return Scaffold(
      backgroundColor: t.bgCanvas,
      appBar: AppBar(
        backgroundColor: t.bgCanvas,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 62,
        leadingWidth: 64,
        leading: Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Center(
            child: FolioIconButton(
              icon: Icons.arrow_back_rounded,
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
        title: Text(
          l10n.createChannelTitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: FolioTypography.display(color: t.inkPrimary, fontSize: 20),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 36),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: GestureDetector(
                  onTap: _pickImage,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        width: 124,
                        height: 124,
                        decoration: BoxDecoration(
                          color: t.surfaceCard,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: _imageFile != null ? t.signalCoral : t.borderSubtle,
                            width: _imageFile != null ? 1.5 : FolioMetrics.hairline,
                          ),
                          image: _imageFile != null
                              ? DecorationImage(
                                  image: (kIsWeb
                                      ? NetworkImage((_imageFile as XFile).path)
                                      : FileImage(_imageFile! as io.File)) as ImageProvider,
                                  fit: BoxFit.cover,
                                )
                              : null,
                        ),
                        child: _imageFile == null
                            ? Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.add_a_photo_rounded,
                                    size: 30,
                                    color: t.signalCoral,
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    l10n.addImage,
                                    style: FolioTypography.mono(
                                      color: t.inkSecondary,
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              )
                            : null,
                      ),
                      Positioned(
                        right: -6,
                        bottom: -6,
                        child: Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            color: t.contrastBlock,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: t.bgCanvas, width: 2),
                          ),
                          child: Icon(
                            Icons.edit_rounded,
                            size: 16,
                            color: t.contrastInk,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 22),

              FolioBentoCard(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    TextFormField(
                      controller: _nameController,
                      style: FolioTypography.body(color: t.inkPrimary, fontSize: 15),
                      decoration: ChannelTheme.inputDecoration(
                        label: l10n.channelName,
                        hint: l10n.channelNameHint,
                        icon: Icons.tag_rounded,
                        context: context,
                      ),
                      validator: (v) => v!.isEmpty ? l10n.fillAllFields : null,
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _descController,
                      maxLines: 3,
                      maxLength: 500,
                      style: FolioTypography.body(color: t.inkPrimary, fontSize: 14.5),
                      decoration: ChannelTheme.inputDecoration(
                        label: l10n.channelDesc,
                        icon: Icons.info_outline_rounded,
                        context: context,
                      ),
                      validator: (v) => v!.isEmpty ? l10n.fillAllFields : null,
                    ),
                    const SizedBox(height: 12),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        l10n.clubV2CategoryLabel,
                        style: FolioTypography.mono(
                          color: t.inkMuted,
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 7,
                      runSpacing: 7,
                      children: [
                        ('general', l10n.clubV2CatGeneral),
                        ('fantasy', l10n.clubV2CatFantasy),
                        ('romance', l10n.clubV2CatRomance),
                        ('scifi', l10n.clubV2CatSciFi),
                        ('mystery', l10n.clubV2CatMystery),
                        ('writers', l10n.clubV2CatWriters),
                      ].map((entry) {
                        final active = _selectedCategory == entry.$1;
                        return ChoiceChip(
                          label: Text(
                            entry.$2,
                            style: FolioTypography.body(
                              fontSize: 12,
                              fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                              color: active ? Colors.white : t.inkSecondary,
                            ),
                          ),
                          selected: active,
                          selectedColor: t.signalCoral,
                          backgroundColor: t.surfaceElevated,
                          side: BorderSide(
                            color: active ? t.signalCoral : t.borderSubtle,
                            width: 0.8,
                          ),
                          onSelected: (_) =>
                              setState(() => _selectedCategory = entry.$1),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 12),
                    Divider(color: t.borderSubtle, height: 1),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                      activeThumbColor: t.signalCoral,
                      title: Text(
                        Localizations.localeOf(context).languageCode == 'tr'
                            ? 'VIP Kulüp (Aboneler / Codex Pro)'
                            : 'VIP Club (Subscribers / Codex Pro)',
                        style: FolioTypography.body(
                          color: t.inkPrimary,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      value: _isVip,
                      onChanged: (v) => setState(() => _isVip = v),
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                      activeThumbColor: t.statusDanger,
                      title: Text(
                        Localizations.localeOf(context).languageCode == 'tr'
                            ? '+18 Yetişkin Kulübü'
                            : '+18 Mature Book Club',
                        style: FolioTypography.body(
                          color: t.inkPrimary,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      value: _isMature,
                      onChanged: (v) => setState(() => _isMature = v),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: FolioMonoBadge(
                        label: _hasUnlimitedSlots
                            ? 'SLOTS: $_ownedClubCount / ∞'
                            : 'SLOTS: $_ownedClubCount / $_maxClubsAllowed',
                        backgroundColor: t.surfaceElevated,
                        textColor: t.inkSecondary,
                        borderColor: t.borderSubtle,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),

              FolioSectionHeader(
                title: l10n.addMembers,
                padding: const EdgeInsets.only(bottom: 10),
              ),

              if (_selectedUserIds.isNotEmpty) ...[
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _selectedUsers.values.map((user) {
                    return Chip(
                      backgroundColor: t.surfaceCard,
                      side: BorderSide(color: t.borderSubtle),
                      avatar: CodexAvatar(
                        imageUrl: user['profilePic']?.toString(),
                        name: (user['name'] ?? '').toString(),
                        radius: 12,
                      ),
                      label: Text(
                        user['name'] ?? AppLocalizations.of(context)!.user,
                        style: FolioTypography.body(
                          color: t.inkPrimary,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      deleteIconColor: t.inkMuted,
                      onDeleted: () => _toggleUserSelection(user['uid'], user),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 12),
              ],

              FolioBentoCard(
                padding: const EdgeInsets.all(14),
                child: Column(
                  children: [
                    TextField(
                      controller: _searchController,
                      style: FolioTypography.body(color: t.inkPrimary, fontSize: 13.5),
                      onChanged: (v) => setState(() => _searchQuery = v),
                      decoration: ChannelTheme.inputDecoration(
                        label: l10n.searchUser,
                        icon: Icons.search_rounded,
                        context: context,
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 210,
                      child: FutureBuilder<QuerySnapshot<Map<String, dynamic>>>(
                        future: _usersFuture,
                        builder: (context, snapshot) {
                          if (!snapshot.hasData) {
                            return const NotificationListSkeleton(count: 4);
                          }
                          final users = snapshot.data!.docs.where((doc) {
                            if (doc.id == currentUserId) return false;
                            final data = doc.data();
                            final name =
                                (data['name'] ?? "").toString().toLowerCase();
                            final username =
                                (data['username'] ?? "").toString().toLowerCase();
                            final query = _searchQuery.toLowerCase();
                            return query.isEmpty ||
                                name.contains(query) ||
                                username.contains(query);
                          }).toList();

                          if (users.isEmpty) {
                            return Center(
                              child: Text(
                                l10n.userNotFound,
                                style: FolioTypography.body(
                                  color: t.inkMuted,
                                  fontSize: 14,
                                ),
                              ),
                            );
                          }

                          return ListView.builder(
                            itemCount: users.length,
                            itemBuilder: (context, index) {
                              final userData =
                                  Map<String, dynamic>.from(users[index].data());
                              final otherUserId = users[index].id;
                              final isSelected =
                                  _selectedUserIds.contains(otherUserId);
                              userData['uid'] = otherUserId;

                              return ListTile(
                                contentPadding:
                                    const EdgeInsets.symmetric(horizontal: 6),
                                leading: CodexAvatar(
                                  imageUrl: userData["profilePic"]?.toString(),
                                  name: (userData["name"] ?? '').toString(),
                                  radius: 19,
                                ),
                                title: Text(
                                  userData["name"] ?? l10n.unknown,
                                  style: FolioTypography.body(
                                    color: isSelected ? t.inkPrimary : t.inkSecondary,
                                    fontSize: 14,
                                    fontWeight: isSelected
                                        ? FontWeight.w700
                                        : FontWeight.w500,
                                  ),
                                ),
                                trailing: Icon(
                                  isSelected
                                      ? Icons.check_circle_rounded
                                      : Icons.add_circle_outline_rounded,
                                  color: isSelected ? t.signalCoral : t.inkMuted,
                                ),
                                onTap: () =>
                                    _toggleUserSelection(otherUserId, userData),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              FolioTactileButton(
                label: l10n.createChannel,
                expanded: true,
                height: 52,
                phase: _isLoading
                    ? FolioButtonPhase.loading
                    : FolioButtonPhase.idle,
                onPressed: _isLoading ? null : _createChannel,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
