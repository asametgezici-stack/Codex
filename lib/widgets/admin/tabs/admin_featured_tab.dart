import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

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
                                : () => widget.onCleanup(
                                    _selectedLanguage, currentFeaturedIds),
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
                    .where('language', isEqualTo: _selectedLanguage)
                    .orderBy('publishedDate', descending: true)
                    .snapshots(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData)
                    return const Center(child: CircularProgressIndicator());
                  final filteredDocs = snapshot.data!.docs.where((doc) {
                    final data = doc.data() as Map<String, dynamic>;
                    return (data['title'] ?? "")
                        .toString()
                        .toLowerCase()
                        .contains(_bookSearchQuery.toLowerCase());
                  }).toList();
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
                            isSelected ? Colors.green.withOpacity(0.05) : null,
                        shape: isSelected
                            ? RoundedRectangleBorder(
                                side: const BorderSide(
                                    color: Colors.green, width: 2),
                                borderRadius: BorderRadius.circular(12))
                            : null,
                        child: ListTile(
                          leading: ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: Image.network(
                                  data['coverUrl'] ??
                                      "https://picsum.photos/150",
                                  width: 40,
                                  height: 60,
                                  fit: BoxFit.cover)),
                          title: Text(data['title'] ?? "BAŞLIKSIZ",
                              style: TextStyle(
                                  fontWeight: isSelected
                                      ? FontWeight.bold
                                      : FontWeight.normal)),
                          subtitle: Text(
                              "${AppLocalizations.of(context)!.authorLabel}: ${data['authorName'] ?? AppLocalizations.of(context)!.unknown}"),
                          trailing: isSelected
                              ? TextButton.icon(
                                  onPressed: () => widget.onToggle(
                                      _selectedLanguage,
                                      doc.id,
                                      currentFeaturedIds),
                                  icon: const Icon(Icons.remove,
                                      color: Colors.red),
                                  label: Text(l10n.cikar, style: TextStyle(
                                          color: Colors.red,
                                          fontWeight: FontWeight.bold)))
                              : ElevatedButton(
                                  onPressed: currentFeaturedIds.length < 5
                                      ? () => widget.onToggle(_selectedLanguage,
                                          doc.id, currentFeaturedIds)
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
