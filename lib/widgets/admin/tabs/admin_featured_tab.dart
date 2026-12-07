import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../skeleton/skeleton_loaders.dart';

class AdminFeaturedTab extends StatefulWidget {
  final bool isFixingData;
  final Function(String, List<String>) onCleanup;
  final Function(String, String, List<dynamic>) onToggle;

  const AdminFeaturedTab({
    super.key,
    required this.isFixingData,
    required this.onCleanup,
    required this.onToggle,
  });

  @override
  State<AdminFeaturedTab> createState() => _AdminFeaturedTabState();
}

class _AdminFeaturedTabState extends State<AdminFeaturedTab> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  String _bookSearchQuery = "";
  String _selectedLanguage = "tr";

  final List<Map<String, String>> _languages = [
    {'code': 'tr', 'name': 'Türkçe', 'flag': '🇹🇷'},
    {'code': 'en', 'name': 'English', 'flag': '🇬🇧'},
    {'code': 'hi', 'name': 'Hindi', 'flag': '🇮🇳'},
    {'code': 'ja', 'name': 'Japanese', 'flag': '🇯🇵'},
    {'code': 'ko', 'name': 'Korean', 'flag': '🇰🇷'},
    {'code': 'pt', 'name': 'Portuguese', 'flag': '🇵🇹'},
    {'code': 'zh', 'name': 'Chinese', 'flag': '🇨🇳'},
    {'code': 'ar', 'name': 'Arabic', 'flag': '🇸🇦'},
    {'code': 'ru', 'name': 'Russian', 'flag': '🇷🇺'},
    {'code': 'de', 'name': 'German', 'flag': '🇩🇪'},
    {'code': 'fr', 'name': 'French', 'flag': '🇫🇷'},
    {'code': 'es', 'name': 'Spanish', 'flag': '🇪🇸'},
    {'code': 'it', 'name': 'Italian', 'flag': '🇮🇹'},
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      children: [
        // Language Selector
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
          child: Row(
            children: _languages.map((lang) {
              final isSelected = _selectedLanguage == lang['code'];
              return Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: ChoiceChip(
                  label: Text("${lang['flag']} ${lang['name']}"),
                  selected: isSelected,
                  onSelected: (val) {
                    if (val) setState(() => _selectedLanguage = lang['code']!);
                  },
                  selectedColor: Colors.orange,
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.white : Colors.black87,
                    fontWeight:
                        isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              );
            }).toList(),
          ),
        ),

        Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
                decoration: InputDecoration(labelText: l10n.searchBookTitle,
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder()),
                onChanged: (val) => setState(() => _bookSearchQuery = val))),
        StreamBuilder<DocumentSnapshot>(
          stream: FirebaseFirestore.instance
              .collection('app_config')
              .doc('featured')
              .snapshots(),
          builder: (context, configSnap) {
            List<String> currentFeaturedIds = [];
            if (configSnap.hasData && configSnap.data!.exists) {
              final data = configSnap.data!.data() as Map<String, dynamic>?;
              final rawIds = data?[_selectedLanguage];
              if (rawIds is List) currentFeaturedIds = rawIds.cast<String>();
            }
            return Column(children: [
              if (currentFeaturedIds.isNotEmpty)
                Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                            onPressed: widget.isFixingData
                                ? null
                                : () async {
                                      final messenger = ScaffoldMessenger.of(context);
                                      final clearedMsg = l10n.adminFeaturedCleared;
                                      try {
                                        await widget.onCleanup(
                                            _selectedLanguage, currentFeaturedIds);
                                        messenger.showSnackBar(
                                          SnackBar(
                                            content: Text(clearedMsg),
                                            backgroundColor: Colors.green,
                                          ),
                                        );
                                      } catch (e) {
                                        messenger.showSnackBar(
                                          SnackBar(
                                            content: Text(l10n.adminClearError(e.toString())),
                                            backgroundColor: Colors.red,
                                          ),
                                        );
                                      }
                                  },
                            icon: const Icon(Icons.cleaning_services, size: 18),
                            label: Text(l10n.cleanupFeatured),
                            style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.orange)))),
              Text(l10n.selectedlanguageVitrindekiKitapSayisi(_selectedLanguage, currentFeaturedIds.length), style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                      fontWeight: FontWeight.bold)),
            ]);
          },
        ),
        const Divider(),
        Expanded(
          child: StreamBuilder<DocumentSnapshot>(
            stream: FirebaseFirestore.instance
                .collection('app_config')
                .doc('featured')
                .snapshots(),
            builder: (context, configSnap) {
              List<String> currentFeaturedIds = [];
              if (configSnap.hasData && configSnap.data!.exists) {
                final data = configSnap.data!.data() as Map<String, dynamic>?;
                final rawIds = data?[_selectedLanguage];
                if (rawIds is List) currentFeaturedIds = rawIds.cast<String>();
              }
              return StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('stories')
                    .orderBy('createdAt', descending: true)
                    .limit(300)
                    .snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Text(
                          l10n.adminStoriesLoadFailed(snapshot.error.toString()),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    );
                  }
                  if (!snapshot.hasData)
                    return const SearchResultSkeleton();
                  final targetLang = _selectedLanguage.toLowerCase();
                  final filteredDocs = snapshot.data!.docs.where((doc) {
                    final data = doc.data() as Map<String, dynamic>;
                    final docLang = (data['language'] ?? 'tr')
                        .toString()
                        .trim()
                        .toLowerCase();
                    if (docLang.isNotEmpty && docLang != targetLang) {
                      return false;
                    }
                    return (data['title'] ?? "")
                        .toString()
                        .toLowerCase()
                        .contains(_bookSearchQuery.toLowerCase());
                  }).toList()
                    ..sort((a, b) {
                      final aData = a.data() as Map<String, dynamic>;
                      final bData = b.data() as Map<String, dynamic>;
                      final aTs = (aData['publishedDate'] ?? aData['createdAt']) as Timestamp?;
                      final bTs = (bData['publishedDate'] ?? bData['createdAt']) as Timestamp?;
                      final aMs = aTs?.millisecondsSinceEpoch ?? 0;
                      final bMs = bTs?.millisecondsSinceEpoch ?? 0;
                      return bMs.compareTo(aMs);
                    });
                  return ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: filteredDocs.length,
                    itemBuilder: (context, index) {
                      final doc = filteredDocs[index];
                      final data = doc.data() as Map<String, dynamic>;
                      final bool isSelected =
                          currentFeaturedIds.contains(doc.id);
                      return Card(
                        color:
                            isSelected ? Colors.green.withValues(alpha: 0.05) : null,
                        shape: isSelected
                            ? RoundedRectangleBorder(
                                side: const BorderSide(
                                    color: Colors.green, width: 2),
                                borderRadius: BorderRadius.circular(12))
                            : null,
                        child: ListTile(
                          leading: ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: (data['coverUrl'] != null &&
                                      data['coverUrl'].toString().startsWith('http') &&
                                      !data['coverUrl'].toString().contains('picsum.photos'))
                                  ? Image.network(
                                      data['coverUrl'],
                                      width: 40,
                                      height: 60,
                                      fit: BoxFit.cover,
                                      errorBuilder: (_, __, ___) => Container(
                                        width: 40,
                                        height: 60,
                                        color: Colors.grey[800],
                                        child: const Icon(Icons.book, size: 20, color: Colors.white38),
                                      ),
                                    )
                                  : Container(
                                      width: 40,
                                      height: 60,
                                      color: Colors.grey[800],
                                      child: const Icon(Icons.book, size: 20, color: Colors.white38),
                                    )),
                          title: Text(data['title'] ?? l10n.basliksiz,
                              style: TextStyle(
                                  fontWeight: isSelected
                                      ? FontWeight.bold
                                      : FontWeight.normal)),
                          subtitle: Text(
                              "${AppLocalizations.of(context)!.authorLabel}: ${data['authorName'] ?? AppLocalizations.of(context)!.unknown}"),
                          trailing: isSelected
                              ? TextButton.icon(
                                  onPressed: () async {
                                    final messenger = ScaffoldMessenger.of(context);
                                    try {
                                      await widget.onToggle(
                                          _selectedLanguage,
                                          doc.id,
                                          currentFeaturedIds);
                                    } catch (e) {
                                      messenger.showSnackBar(SnackBar(
                                        content: Text(l10n.adminFeaturedUpdateFailed(e.toString())),
                                        backgroundColor: Colors.red,
                                      ));
                                    }
                                  },
                                  icon: const Icon(Icons.remove,
                                      color: Colors.red),
                                  label: Text(l10n.remove, style: TextStyle(
                                          color: Colors.red,
                                          fontWeight: FontWeight.bold)))
                              : ElevatedButton(
                                  onPressed: currentFeaturedIds.length < 5
                                      ? () async {
                                          final messenger =
                                              ScaffoldMessenger.of(context);
                                          try {
                                            await widget.onToggle(
                                                _selectedLanguage,
                                                doc.id,
                                                currentFeaturedIds);
                                          } catch (e) {
                                            messenger.showSnackBar(SnackBar(
                                              content: Text(
                                                  l10n.adminFeaturedAddError(e.toString())),
                                              backgroundColor: Colors.red,
                                            ));
                                          }
                                        }
                                      : null,
                                  style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.orange),
                                  child: Text(l10n.addToShowcase, style: TextStyle(
                                          color: Colors.white, fontSize: 12))),
                        ),
                      );
                    },
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
