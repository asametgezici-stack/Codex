import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:google_fonts/google_fonts.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import '../services/firestore_helper.dart';
import '../widgets/common/codex_cached_image.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

class CompleteProfileScreen extends StatefulWidget {
  final VoidCallback? onComplete;
  const CompleteProfileScreen({super.key, this.onComplete});

  @override
  State<CompleteProfileScreen> createState() => _CompleteProfileScreenState();
}

class _CompleteProfileScreenState extends State<CompleteProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _nameController = TextEditingController();
  final _locationController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  DateTime? _selectedBirthDate;
  bool _isLoading = false;
  bool _isGettingLocation = false;
  String? _selectedGender;
  bool _needsPassword = false;
  String? _photoUrl;
  String? _userEmail;

  @override
  void initState() {
    super.initState();
    _checkUserAndRequirements();
  }

  /// Email adını düzgün formata çevirir: "john.doe" -> "John Doe"
  String _formatEmailToName(String emailPart) {
    if (emailPart.isEmpty) return '';
    String cleaned = emailPart.replaceAll(RegExp(r'\d+$'), '');
    if (cleaned.isEmpty) cleaned = emailPart;
    cleaned = cleaned.replaceAll(RegExp(r'[._\-+]'), ' ');
    final words = cleaned.trim().split(RegExp(r'\s+'));
    final formatted = words
        .where((w) => w.isNotEmpty)
        .map((w) => w[0].toUpperCase() + w.substring(1).toLowerCase())
        .join(' ');
    return formatted.isNotEmpty ? formatted : emailPart;
  }

  Future<int> _getNextJoinIndex() async {
    try {
      final result = await FirebaseFunctions.instance
          .httpsCallable('allocateJoinIndex')
          .call();
      return (result.data['joinIndex'] as num).toInt();
    } catch (e) {
      debugPrint("getNextJoinIndex callable error: $e");
      return DateTime.now().millisecondsSinceEpoch;
    }
  }

  Future<void> _checkUserAndRequirements() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      _userEmail = user.email;

      // 1. Şifre kontrolü (Google/Apple ile girenlerde zorunlu değil)
      final hasPasswordProvider = user.providerData
          .any((userInfo) => userInfo.providerId == 'password');
      final isSocialUser = user.providerData
          .any((p) => p.providerId == 'google.com' || p.providerId == 'apple.com');

      Map<String, dynamic> data = {};
      Map<String, dynamic> privateData = {};
      try {
        final doc = await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .get()
            .timeout(const Duration(seconds: 8));

        if (doc.exists && doc.data() != null) {
          data = doc.data()!;
        }
        final privateDoc = await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .collection('private')
            .doc('account')
            .get()
            .timeout(const Duration(seconds: 8));
        privateData = privateDoc.data() ?? {};
      } catch (e) {
        debugPrint("⏳ CompleteProfileScreen doc fetch: $e");
      }

      // ─── 1. İSMİ ÇÖZÜMLE ───
      String resolvedName = '';
      final existingName = (data['name'] as String?)?.trim() ?? '';
      if (existingName.isNotEmpty &&
          existingName.toLowerCase() != 'user' &&
          !existingName.startsWith('user_') &&
          !existingName.startsWith('User_') &&
          existingName != 'Okur') {
        resolvedName = existingName;
      } else if (user.displayName != null && user.displayName!.trim().isNotEmpty) {
        final authName = user.displayName!.trim();
        if (authName.toLowerCase() != 'user' &&
            !authName.startsWith('user_') &&
            !authName.startsWith('User_')) {
          resolvedName = authName;
        }
      }
      if (resolvedName.isEmpty) {
        for (final p in user.providerData) {
          final pName = p.displayName?.trim() ?? '';
          if (pName.isNotEmpty &&
              pName.toLowerCase() != 'user' &&
              !pName.startsWith('user_') &&
              !pName.startsWith('User_')) {
            resolvedName = pName;
            break;
          }
        }
      }
      if (resolvedName.isEmpty && user.email != null && user.email!.isNotEmpty) {
        final emailPart = user.email!.split('@').first;
        resolvedName = _formatEmailToName(emailPart);
      }

      // ─── 2. USERNAME ÇÖZÜMLE ───
      String resolvedUsername = '';
      final existingUsername = (data['username'] as String?)?.trim() ?? '';
      if (existingUsername.isNotEmpty &&
          existingUsername != '@new_user' &&
          existingUsername != '@okur' &&
          !existingUsername.contains('user_')) {
        resolvedUsername = existingUsername.replaceAll('@', '');
      } else if (user.email != null && user.email!.isNotEmpty) {
        resolvedUsername = user.email!.split('@').first.toLowerCase();
      } else if (resolvedName.isNotEmpty) {
        resolvedUsername = resolvedName.toLowerCase().replaceAll(' ', '');
      }

      // ─── 3. PROFİL RESMİ ÇÖZÜMLE ───
      String resolvedPhoto = '';
      final existingPhoto = (data['profilePic'] as String?)?.trim() ?? '';
      if (existingPhoto.isNotEmpty && !existingPhoto.contains('picsum.photos')) {
        resolvedPhoto = existingPhoto;
      } else if (user.photoURL != null && user.photoURL!.isNotEmpty) {
        resolvedPhoto = user.photoURL!;
      } else {
        for (final p in user.providerData) {
          if (p.photoURL != null && p.photoURL!.isNotEmpty) {
            resolvedPhoto = p.photoURL!;
            break;
          }
        }
      }

      // ─── 4. KONUM ÇÖZÜMLE ───
      String resolvedLocation = '';
      final existingLoc = (data['location'] ?? data['city'] ?? '')?.toString().trim() ?? '';
      if (existingLoc.isNotEmpty &&
          existingLoc != 'Dünya' &&
          existingLoc != 'World' &&
          existingLoc != 'null') {
        resolvedLocation = existingLoc;
      }

      // ─── 5. CİNSİYET ÇÖZÜMLE ───
      String? resolvedGender;
      final storedGender = data['gender'] ?? privateData['gender'];
      if (storedGender != null) {
        final dbGender = storedGender as String?;
        const validGenders = ['Kadın', 'Erkek', 'Belirtmek İstemiyorum'];
        if (validGenders.contains(dbGender)) {
          resolvedGender = dbGender;
        }
      }

      // ─── 6. DOĞUM TARİHİ ÇÖZÜMLE ───
      DateTime? resolvedBirthDate;
      final storedBirthDate = privateData['birthDate'] ?? data['birthDate'];
      if (storedBirthDate != null) {
        try {
          resolvedBirthDate = DateTime.parse(storedBirthDate);
        } catch (_) {}
      }

      if (mounted) {
        setState(() {
          _needsPassword = !hasPasswordProvider && !isSocialUser;
          if (resolvedName.isNotEmpty) _nameController.text = resolvedName;
          if (resolvedUsername.isNotEmpty) _usernameController.text = resolvedUsername;
          if (resolvedLocation.isNotEmpty) _locationController.text = resolvedLocation;
          _selectedGender = resolvedGender;
          _selectedBirthDate = resolvedBirthDate;
          _photoUrl = resolvedPhoto.isNotEmpty ? resolvedPhoto : null;
        });
      }
    }
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _nameController.dispose();
    _locationController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  int? _getCalculatedAge() {
    if (_selectedBirthDate == null) return null;
    final now = DateTime.now();
    int age = now.year - _selectedBirthDate!.year;
    if (now.month < _selectedBirthDate!.month ||
        (now.month == _selectedBirthDate!.month &&
            now.day < _selectedBirthDate!.day)) {
      age--;
    }
    return age;
  }

  bool _isAgeValid() {
    final age = _getCalculatedAge();
    if (age == null) return false;
    return age >= 13;
  }

  Future<void> _getCurrentLocation() async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _isGettingLocation = true);
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(l10n.konumIzniReddedildi)),
            );
          }
          return;
        }
      }

      Position position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(accuracy: LocationAccuracy.medium),
      );

      if (!kIsWeb) {
        List<Placemark> placemarks = await placemarkFromCoordinates(
          position.latitude,
          position.longitude,
        );
        if (placemarks.isNotEmpty) {
          Placemark place = placemarks[0];
          String city = place.administrativeArea ?? place.locality ?? "";
          String country = place.country ?? "";
          String district = place.subAdministrativeArea ?? "";

          String formatted = "";
          if (district.isNotEmpty && city.isNotEmpty) {
            formatted = "$district, $city";
          } else if (city.isNotEmpty && country.isNotEmpty) {
            formatted = "$city, $country";
          } else if (city.isNotEmpty) {
            formatted = city;
          } else if (country.isNotEmpty) {
            formatted = country;
          }

          if (formatted.isNotEmpty) {
            setState(() {
              _locationController.text = formatted;
            });
          }
        }
      }
    } catch (e) {
      debugPrint("Konum alma hatası: $e");
    } finally {
      if (mounted) setState(() => _isGettingLocation = false);
    }
  }

  void _presentDatePicker() {
    showDatePicker(
      context: context,
      initialDate: _selectedBirthDate ?? DateTime.now().subtract(const Duration(days: 365 * 18)),
      firstDate: DateTime(1920),
      lastDate: DateTime.now().subtract(const Duration(days: 365 * 13)),
    ).then((pickedDate) {
      if (pickedDate == null) return;
      setState(() {
        _selectedBirthDate = pickedDate;
      });
    });
  }

  Future<void> _saveProfile() async {
    final l10n = AppLocalizations.of(context)!;
    final isValid = _formKey.currentState!.validate();

    final enteredName = _nameController.text.trim();
    final enteredUsername = _usernameController.text.trim().toLowerCase().replaceAll('@', '');
    final enteredLocation = _locationController.text.trim();

    if (enteredName.isEmpty || enteredName.length < 2) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.fillAllFields)),
      );
      return;
    }

    if (enteredUsername.isEmpty || enteredUsername.length < 3) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.usernameLengthError)),
      );
      return;
    }

    if (enteredLocation.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.fillAllFields)),
      );
      return;
    }

    if (_selectedGender == null || _selectedBirthDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.fillAllFields)),
      );
      return;
    }

    if (!_isAgeValid()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.ageRestrictionError),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (!isValid) return;

    setState(() => _isLoading = true);

    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;

      // 1. Şifre gerekiyorsa güncelle
      if (_needsPassword) {
        try {
          final credential = EmailAuthProvider.credential(
            email: user.email!,
            password: _passwordController.text.trim(),
          );
          await user.linkWithCredential(credential);
          await user.reload();
        } catch (e) {
          throw Exception(l10n.sifreOlusturulamadi(e.toString()));
        }
      }

      String finalUsername = '@$enteredUsername';
      String cleanName = enteredName;

      final int calculatedAge = _getCalculatedAge() ?? 18;

      // Şehir ve Ülke ayrıştırma
      String city = enteredLocation;
      String country = 'Türkiye';
      if (enteredLocation.contains(',')) {
        final parts = enteredLocation.split(',');
        city = parts[0].trim();
        country = parts.sublist(1).join(',').trim();
      }

      final firestore = FirebaseFirestore.instance;
      final userRef = firestore.collection('users').doc(user.uid);

      String finalPhoto = '';
      if (_photoUrl != null && _photoUrl!.isNotEmpty) {
        finalPhoto = _photoUrl!;
      } else if (user.photoURL != null && user.photoURL!.isNotEmpty) {
        finalPhoto = user.photoURL!;
      } else {
        for (final p in user.providerData) {
          if (p.photoURL != null && p.photoURL!.isNotEmpty) {
            finalPhoto = p.photoURL!;
            break;
          }
        }
      }

      final Map<String, dynamic> userData = {
        'name': cleanName,
        'name_lowercase': cleanName.toLowerCase(),
        'keywords': FirestoreHelper.generateKeywords(cleanName),
        'username': finalUsername,
        'profilePic': finalPhoto,
        'gender': _selectedGender,
        'age': calculatedAge,
        'location': enteredLocation,
        'city': city,
        'country': country,
        'isDeleted': false,
        'isProfileSetupDone': true,
      };

      bool needsJoinIndex = false;
      final userSnap = await userRef.get();
      final existingData = userSnap.data() ?? {};

      if (!existingData.containsKey('bio') || existingData['bio'] == null) {
        userData['bio'] = l10n.defaultBioReader;
      }
      if (!existingData.containsKey('coverPic') || existingData['coverPic'] == null) {
        userData['coverPic'] = '';
      }
      if (!existingData.containsKey('joinIndex') || existingData['joinIndex'] == null) {
        needsJoinIndex = true;
      }
      if (!existingData.containsKey('role') || existingData['role'] == null) {
        userData['role'] = 'user';
      }
      if (!existingData.containsKey('joinedAt') || existingData['joinedAt'] == null) {
        userData['joinedAt'] = FieldValue.serverTimestamp();
      }
      if (!existingData.containsKey('genres') || existingData['genres'] == null) {
        userData['genres'] = ['Genel'];
      }
      if (!existingData.containsKey('followerCount') || existingData['followerCount'] == null) {
        userData['followerCount'] = 0;
      }
      if (!userSnap.exists) {
        userData['codexCoins'] = 0;
      }
      if (!existingData.containsKey('stats') || existingData['stats'] == null) {
        userData['stats'] = {
          'followers': 0,
          'following': 0,
          'works': 0,
          'words': 0,
          'books': 0,
          'chapters': 0,
          'ratings': 0,
          'comments': 0,
          'valid_chapters': 0,
          'streak': 0,
          'library_count': 0,
          'written_words': 0,
          'earnedCoins': 0,
        };
      }

      userData['email'] = FieldValue.delete();
      userData['birthDate'] = FieldValue.delete();
      try {
        await userRef.set(userData, SetOptions(merge: true));
      } catch (e) {
        debugPrint("Error saving complete profile with initial fields: $e");
        userData.remove('role');
        await userRef.set(userData, SetOptions(merge: true));
      }
      await userRef.collection('private').doc('account').set({
        'email': user.email ?? '',
        'birthDate': _selectedBirthDate!.toIso8601String(),
      }, SetOptions(merge: true));

      if (needsJoinIndex) {
        final int nextIndex = await _getNextJoinIndex();
        await userRef.set({'joinIndex': nextIndex}, SetOptions(merge: true));
      }

      // Firebase Auth displayName ve photoURL güncelle
      try {
        await user.updateDisplayName(cleanName);
        if (finalPhoto.isNotEmpty && !finalPhoto.contains('picsum.photos')) {
          await user.updatePhotoURL(finalPhoto);
        }
      } catch (e) {
        debugPrint("FirebaseAuth display name update error: $e");
      }

      debugPrint("✅ CompleteProfileScreen: Profil kaydedildi (${user.uid}) -> $cleanName ($finalUsername)");

      // 3. Başarılı! MainScreen'e yönlendir
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.profilBasariylaTamamlandi)),
        );
        if (widget.onComplete != null) {
          widget.onComplete!();
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.error(e.toString()))),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktopWeb = kIsWeb || screenWidth >= 900;
    final calculatedAge = _getCalculatedAge();
    final t = context.folio;

    InputDecoration mobileDecoration(
      String label,
      IconData icon, {
      String? hint,
      String? prefixText,
      Widget? suffixIcon,
    }) {
      return InputDecoration(
        labelText: label,
        hintText: hint,
        prefixText: prefixText,
        prefixIcon: Icon(icon, color: t.signalCoral, size: 19),
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: t.surfaceElevated,
        labelStyle: FolioTypography.body(fontSize: 13.5, color: t.inkSecondary),
        hintStyle: FolioTypography.body(fontSize: 13.5, color: t.inkMuted),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          borderSide: BorderSide(
            color: t.borderSubtle,
            width: FolioMetrics.hairline,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          borderSide: BorderSide(
            color: t.borderSubtle,
            width: FolioMetrics.hairline,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          borderSide: BorderSide(color: t.signalCoral, width: 1.4),
        ),
      );
    }

    if (!kIsWeb && !isDesktopWeb) {
      return Scaffold(
        backgroundColor: t.bgCanvas,
        appBar: AppBar(
          backgroundColor: t.bgCanvas,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          title: Row(
            children: [
              Flexible(
                child: FolioMonoBadge(
                  label: folioUpper(context, l10n.completeRegistration),
                  backgroundColor: t.surfaceElevated,
                  textColor: t.inkPrimary,
                  borderColor: t.borderSubtle,
                  fontSize: 12,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 5,
                  ),
                ),
              ),
            ],
          ),
        ),
        body: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 36),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Contrast identity header card
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: t.contrastBlock,
                    borderRadius:
                        BorderRadius.circular(FolioMetrics.outerRadius),
                  ),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: t.signalCoral, width: 2.5),
                        ),
                        child: CodexAvatar(
                          imageUrl: _photoUrl,
                          name: _nameController.text.isNotEmpty
                              ? _nameController.text
                              : (_userEmail ?? 'U'),
                          radius: 38,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        l10n.oneLastStep,
                        textAlign: TextAlign.center,
                        style: FolioTypography.display(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: t.contrastInk,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        l10n.completeInfoToContinue,
                        textAlign: TextAlign.center,
                        style: FolioTypography.body(
                          fontSize: 13,
                          color: t.contrastInk.withValues(alpha: 0.72),
                        ),
                      ),
                      if (_userEmail != null && _userEmail!.isNotEmpty) ...[
                        const SizedBox(height: 10),
                        FolioMonoBadge(
                          label: _userEmail!,
                          backgroundColor:
                              t.contrastInk.withValues(alpha: 0.1),
                          textColor: t.contrastInk,
                          borderColor:
                              t.contrastInk.withValues(alpha: 0.2),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                FolioBentoCard(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TextFormField(
                        controller: _nameController,
                        style: FolioTypography.body(color: t.inkPrimary),
                        decoration: mobileDecoration(
                          '${l10n.fullName} *',
                          Icons.badge_outlined,
                          hint: 'Ahmet Yılmaz',
                        ),
                        textCapitalization: TextCapitalization.words,
                        validator: (value) {
                          if (value == null || value.trim().length < 2) {
                            return l10n.fillAllFields;
                          }
                          if (value.trim().toLowerCase() == 'user' ||
                              value.trim().startsWith('user_')) {
                            return l10n.fillAllFields;
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _usernameController,
                        style: FolioTypography.body(color: t.inkPrimary),
                        decoration: mobileDecoration(
                          '${l10n.chooseUsername} *',
                          Icons.alternate_email,
                          hint: l10n.usernameHint,
                          prefixText: '@',
                        ),
                        validator: (value) {
                          if (value == null || value.trim().length < 4) {
                            return l10n.usernameLengthError;
                          }
                          if (value.contains(' ')) {
                            return l10n.usernameSpaceError;
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _locationController,
                        style: FolioTypography.body(color: t.inkPrimary),
                        decoration: mobileDecoration(
                          '${l10n.location} *',
                          Icons.location_on_outlined,
                          hint: l10n.locationHint,
                          suffixIcon: _isGettingLocation
                              ? Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: SizedBox(
                                    width: 18,
                                    height: 18,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: t.signalCoral,
                                    ),
                                  ),
                                )
                              : IconButton(
                                  icon: Icon(
                                    Icons.my_location_rounded,
                                    color: t.signalCoral,
                                  ),
                                  tooltip: l10n.location,
                                  onPressed: _getCurrentLocation,
                                ),
                        ),
                        textCapitalization: TextCapitalization.words,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return l10n.fillAllFields;
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 14),
                      if (_needsPassword) ...[
                        TextFormField(
                          controller: _passwordController,
                          style: FolioTypography.body(color: t.inkPrimary),
                          decoration: mobileDecoration(
                            '${l10n.password} *',
                            Icons.lock_outline,
                          ),
                          obscureText: true,
                          validator: (value) {
                            if (value == null || value.length < 6) {
                              return l10n.passwordLengthError;
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          controller: _confirmPasswordController,
                          style: FolioTypography.body(color: t.inkPrimary),
                          decoration: mobileDecoration(
                            '${l10n.confirmPassword} *',
                            Icons.lock_outline,
                          ),
                          obscureText: true,
                          validator: (value) {
                            if (value != _passwordController.text) {
                              return l10n.passwordsDoNotMatch;
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 14),
                      ],
                      DropdownButtonFormField<String>(
                        initialValue: _selectedGender,
                        dropdownColor: t.surfaceCard,
                        style: FolioTypography.body(color: t.inkPrimary),
                        decoration: mobileDecoration(
                          '${l10n.gender} *',
                          Icons.people_outline,
                        ),
                        items: [
                          DropdownMenuItem(
                            value: 'Kadın',
                            child: Text(l10n.female),
                          ),
                          DropdownMenuItem(
                            value: 'Erkek',
                            child: Text(l10n.male),
                          ),
                          DropdownMenuItem(
                            value: 'Belirtmek İstemiyorum',
                            child: Text(l10n.preferNotToSay),
                          ),
                        ],
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return l10n.fillAllFields;
                          }
                          return null;
                        },
                        onChanged: (v) {
                          setState(() {
                            _selectedGender = v;
                          });
                        },
                      ),
                      const SizedBox(height: 14),
                      InkWell(
                        onTap: _presentDatePicker,
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.midRadius),
                        child: InputDecorator(
                          decoration: mobileDecoration(
                            '${l10n.birthDate} *',
                            Icons.cake_outlined,
                            suffixIcon: calculatedAge != null
                                ? Padding(
                                    padding: const EdgeInsets.only(right: 10),
                                    child: FolioMonoBadge(
                                      label: l10n.localeName == 'tr'
                                          ? '$calculatedAge YAŞ'
                                          : '$calculatedAge',
                                      backgroundColor: t.signalCoral
                                          .withValues(alpha: 0.14),
                                      textColor: t.signalCoral,
                                      borderColor: t.signalCoral
                                          .withValues(alpha: 0.35),
                                    ),
                                  )
                                : Icon(
                                    Icons.calendar_month_outlined,
                                    color: t.inkMuted,
                                  ),
                          ),
                          child: Text(
                            _selectedBirthDate == null
                                ? l10n.select
                                : "${_selectedBirthDate!.day.toString().padLeft(2, '0')}/${_selectedBirthDate!.month.toString().padLeft(2, '0')}/${_selectedBirthDate!.year}",
                            style: FolioTypography.body(
                              color: _selectedBirthDate == null
                                  ? t.inkMuted
                                  : t.inkPrimary,
                              fontWeight: _selectedBirthDate != null
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                FolioTactileButton(
                  label: l10n.completeRegistration,
                  expanded: true,
                  height: 52,
                  trailingArrow: true,
                  phase: _isLoading
                      ? FolioButtonPhase.loading
                      : FolioButtonPhase.idle,
                  onPressed: _isLoading ? null : _saveProfile,
                ),
              ],
            ),
          ),
        ),
      );
    }

    final formContent = Form(
      key: _formKey,
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Profil Avatarı & Hoşgeldiniz Alanı
            Center(
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        colors: [Colors.orange, Colors.deepOrange],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.orange.withValues(alpha: 0.3),
                          blurRadius: 16,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: CodexAvatar(
                      imageUrl: _photoUrl,
                      name: _nameController.text.isNotEmpty
                          ? _nameController.text
                          : (_userEmail ?? 'U'),
                      radius: 42,
                    ),
                  ),
                  if (_userEmail != null && _userEmail!.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.grey.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        _userEmail!,
                        style: TextStyle(
                          fontSize: 12,
                          color: Theme.of(context).textTheme.bodySmall?.color,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.oneLastStep,
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              l10n.completeInfoToContinue,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 24),

            // 1. Ad Soyad Alanı (Zorunlu)
            TextFormField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: '${l10n.fullName} *',
                hintText: 'Ahmet Yılmaz',
                prefixIcon: const Icon(Icons.badge_outlined),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
              ),
              textCapitalization: TextCapitalization.words,
              validator: (value) {
                if (value == null || value.trim().length < 2) {
                  return l10n.fillAllFields;
                }
                if (value.trim().toLowerCase() == 'user' || value.trim().startsWith('user_')) {
                  return l10n.fillAllFields;
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // 2. Kullanıcı Adı Alanı (Zorunlu)
            TextFormField(
              controller: _usernameController,
              decoration: InputDecoration(
                labelText: '${l10n.chooseUsername} *',
                hintText: l10n.usernameHint,
                prefixText: '@',
                prefixIcon: const Icon(Icons.alternate_email),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
              ),
              validator: (value) {
                if (value == null || value.trim().length < 4) {
                  return l10n.usernameLengthError;
                }
                if (value.contains(' ')) {
                  return l10n.usernameSpaceError;
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // 3. Konum Alanı (Zorunlu) + GPS Konum Al Butonu
            TextFormField(
              controller: _locationController,
              decoration: InputDecoration(
                labelText: '${l10n.location} *',
                hintText: l10n.locationHint,
                prefixIcon: const Icon(Icons.location_on_outlined),
                suffixIcon: _isGettingLocation
                    ? const Padding(
                        padding: EdgeInsets.all(12.0),
                        child: SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      )
                    : IconButton(
                        icon: const Icon(Icons.my_location, color: Colors.orange),
                        tooltip: l10n.location,
                        onPressed: _getCurrentLocation,
                      ),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
              ),
              textCapitalization: TextCapitalization.words,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return l10n.fillAllFields;
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Şifre Alanları (Eğer gerekiyorsa)
            if (_needsPassword) ...[
              TextFormField(
                controller: _passwordController,
                decoration: InputDecoration(
                  labelText: '${l10n.password} *',
                  prefixIcon: const Icon(Icons.lock_outline),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                ),
                obscureText: true,
                validator: (value) {
                  if (value == null || value.length < 6) {
                    return l10n.passwordLengthError;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _confirmPasswordController,
                decoration: InputDecoration(
                  labelText: '${l10n.confirmPassword} *',
                  prefixIcon: const Icon(Icons.lock_outline),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                ),
                obscureText: true,
                validator: (value) {
                  if (value != _passwordController.text) {
                    return l10n.passwordsDoNotMatch;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
            ],

            // 4. Cinsiyet Alanı (Zorunlu)
            DropdownButtonFormField<String>(
              initialValue: _selectedGender,
              decoration: InputDecoration(
                labelText: '${l10n.gender} *',
                prefixIcon: const Icon(Icons.people_outline),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
              ),
              items: [
                DropdownMenuItem(
                  value: 'Kadın',
                  child: Text(l10n.female),
                ),
                DropdownMenuItem(
                  value: 'Erkek',
                  child: Text(l10n.male),
                ),
                DropdownMenuItem(
                  value: 'Belirtmek İstemiyorum',
                  child: Text(l10n.preferNotToSay),
                ),
              ],
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return l10n.fillAllFields;
                }
                return null;
              },
              onChanged: (v) {
                setState(() {
                  _selectedGender = v;
                });
              },
            ),
            const SizedBox(height: 16),

            // 5. Doğum Tarihi & Yaş Alanı (Zorunlu)
            InkWell(
              onTap: _presentDatePicker,
              borderRadius: BorderRadius.circular(16),
              child: InputDecorator(
                decoration: InputDecoration(
                  labelText: '${l10n.birthDate} *',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                  prefixIcon: const Icon(Icons.cake_outlined),
                  suffixIcon: calculatedAge != null
                      ? Container(
                          margin: const EdgeInsets.only(right: 12),
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.orange.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.orange.withValues(alpha: 0.4)),
                          ),
                          child: Text(
                            l10n.localeName == 'tr' ? '$calculatedAge Yaş' : '$calculatedAge',
                            style: GoogleFonts.outfit(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                              color: Colors.orange.shade800,
                            ),
                          ),
                        )
                      : const Icon(Icons.calendar_month_outlined),
                ),
                child: Text(
                  _selectedBirthDate == null
                      ? l10n.select
                      : "${_selectedBirthDate!.day.toString().padLeft(2, '0')}/${_selectedBirthDate!.month.toString().padLeft(2, '0')}/${_selectedBirthDate!.year}",
                  style: TextStyle(
                    color: _selectedBirthDate == null ? Colors.grey : null,
                    fontWeight: _selectedBirthDate != null ? FontWeight.w600 : FontWeight.normal,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),

            if (_isLoading)
              const Center(child: CircularProgressIndicator())
            else
              ElevatedButton(
                onPressed: _saveProfile,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 52),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: Text(
                  l10n.completeRegistration,
                  style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
          ],
        ),
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.completeRegistration),
      ),
      body: isDesktopWeb
          ? Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(32),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: Card(
                    elevation: 6,
                    shadowColor: Colors.black.withValues(alpha: 0.1),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                    child: Padding(
                      padding: const EdgeInsets.all(36),
                      child: formContent,
                    ),
                  ),
                ),
              ),
            )
          : Padding(
              padding: const EdgeInsets.all(24.0),
              child: formContent,
            ),
    );
  }
}
