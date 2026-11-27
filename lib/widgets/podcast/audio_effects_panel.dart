import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../services/podcast_service.dart';

/// Enhanced Audio Effects Panel with categories and volume control
class AudioEffectsPanel extends StatefulWidget {
  final Function(SoundEffect effect, double volume) onEffectSelected;
  final List<NarrationSoundEffect>? currentEffects;

  const AudioEffectsPanel({
    super.key,
    required this.onEffectSelected,
    this.currentEffects,
  });

  @override
  State<AudioEffectsPanel> createState() => _AudioEffectsPanelState();
}

class _AudioEffectsPanelState extends State<AudioEffectsPanel>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final Map<String, double> _effectVolumes = {};

  final List<_EffectCategory> _categories = [
    _EffectCategory(
      id: 'nature',
      name: 'Doğa',
      icon: Icons.park,
      effects: PodcastService.availableEffects
          .where((e) => e.categoryKey == 'categoryNature')
          .toList(),
    ),
    _EffectCategory(
      id: 'action',
      name: 'Aksiyon',
      icon: Icons.directions_run,
      effects: PodcastService.availableEffects
          .where((e) => e.categoryKey == 'categoryAction')
          .toList(),
    ),
    _EffectCategory(
      id: 'music',
      name: 'Müzik',
      icon: Icons.music_note,
      effects: PodcastService.availableEffects
          .where((e) => e.categoryKey == 'categoryMusic')
          .toList(),
    ),
    _EffectCategory(
      id: 'ambience',
      name: 'Ortam',
      icon: Icons.surround_sound,
      effects: PodcastService.availableEffects
          .where((e) => e.categoryKey == 'categoryAmbience')
          .toList(),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _categories.length, vsync: this);
    
    // Initialize volumes
    for (var effect in PodcastService.availableEffects) {
      _effectVolumes[effect.id] = 0.5;
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      height: MediaQuery.of(context).size.height * 0.6,
      decoration: const BoxDecoration(
        color: Color(0xFF1A1A1A),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          // Handle
          Container(
            margin: const EdgeInsets.only(top: 12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[700],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          
          // Header
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const Icon(Icons.music_note, color: Colors.redAccent),
                const SizedBox(width: 12),
                Text(l10n.audioEffects, style: GoogleFonts.montserrat(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.grey),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
          
          // Category tabs
          Container(
            height: 50,
            margin: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: const Color(0xFF0F0F0F),
              borderRadius: BorderRadius.circular(12),
            ),
            child: TabBar(
              controller: _tabController,
              indicator: BoxDecoration(
                color: Colors.redAccent.withOpacity(0.2),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.redAccent, width: 1),
              ),
              indicatorSize: TabBarIndicatorSize.tab,
              labelColor: Colors.redAccent,
              unselectedLabelColor: Colors.grey,
              labelStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              dividerColor: Colors.transparent,
              tabs: _categories.map((cat) => Tab(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(cat.icon, size: 16),
                    const SizedBox(width: 4),
                    Text(cat.name),
                  ],
                ),
              )).toList(),
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Effects grid
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: _categories.map((category) {
                return _buildEffectsGrid(category.effects);
              }).toList(),
            ),
          ),
          
          // Current effects strip
          if (widget.currentEffects != null && widget.currentEffects!.isNotEmpty)
            _buildCurrentEffectsStrip(),
        ],
      ),
    );
  }

  Widget _buildEffectsGrid(List<SoundEffect> effects) {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 0.9,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: effects.length,
      itemBuilder: (context, index) {
        final effect = effects[index];
        return _buildEffectTile(effect);
      },
    );
  }

  Widget _buildEffectTile(SoundEffect effect) {
    final volume = _effectVolumes[effect.id] ?? 0.5;
    
    return GestureDetector(
      onTap: () {
        widget.onEffectSelected(effect, volume);
        Navigator.pop(context);
      },
      onLongPress: () => _showVolumeDialog(effect),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              const Color(0xFF2A2A2A),
              const Color(0xFF1E1E1E),
            ],
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFF3A3A3A)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Emoji icon
            Text(
              effect.icon,
              style: const TextStyle(fontSize: 32),
            ),
            const SizedBox(height: 8),
            // Name
            Text(
              _getEffectName(effect.nameKey),
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 11,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            // Volume indicator
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.volume_up,
                  size: 12,
                  color: Colors.grey[600],
                ),
                const SizedBox(width: 4),
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[800],
                    borderRadius: BorderRadius.circular(2),
                  ),
                  child: FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: volume,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.redAccent,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showVolumeDialog(SoundEffect effect) {
    showDialog(
      context: context,
      builder: (context) {
        double tempVolume = _effectVolumes[effect.id] ?? 0.5;
        
        return StatefulBuilder(
          builder: (context, setDialogState) {
            final l10n = AppLocalizations.of(context)!;
            return AlertDialog(
              backgroundColor: const Color(0xFF1E1E1E),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              title: Row(
                children: [
                  Text(effect.icon, style: const TextStyle(fontSize: 24)),
                  const SizedBox(width: 12),
                  Text(
                    _getEffectName(effect.nameKey),
                    style: const TextStyle(color: Colors.white),
                  ),
                ],
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Ses Seviyesi',
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Icon(Icons.volume_mute, color: Colors.grey, size: 20),
                      Expanded(
                        child: Slider(
                          value: tempVolume,
                          activeColor: Colors.redAccent,
                          inactiveColor: Colors.grey[700],
                          onChanged: (v) {
                            setDialogState(() => tempVolume = v);
                          },
                        ),
                      ),
                      const Icon(Icons.volume_up, color: Colors.grey, size: 20),
                    ],
                  ),
                  Text(
                    '${(tempVolume * 100).toInt()}%',
                    style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(l10n.cancel, style: TextStyle(color: Colors.grey)),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
                  onPressed: () {
                    setState(() {
                      _effectVolumes[effect.id] = tempVolume;
                    });
                    widget.onEffectSelected(effect, tempVolume);
                    Navigator.pop(context);
                    Navigator.pop(context);
                  },
                  child: Text(l10n.addCoAuthor),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildCurrentEffectsStrip() {
      final l10n = AppLocalizations.of(context)!;
    return Container(
      height: 60,
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF0F0F0F),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.redAccent.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.playlist_add_check, color: Colors.redAccent, size: 20),
          const SizedBox(width: 8),
          Text(l10n.eklenenWidgetcurrenteffectslength(widget.currentEffects!.length), style: const TextStyle(color: Colors.white70, fontSize: 12),
          ),
          const Spacer(),
          ...widget.currentEffects!.take(5).map((e) {
            final effect = PodcastService.availableEffects.firstWhere(
              (se) => se.id == e.effectId,
              orElse: () => PodcastService.availableEffects.first,
            );
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Text(effect.icon, style: const TextStyle(fontSize: 20)),
            );
          }),
          if (widget.currentEffects!.length > 5)
            Text(
              '+${widget.currentEffects!.length - 5}',
              style: const TextStyle(color: Colors.grey, fontSize: 12),
            ),
        ],
      ),
    );
  }

  String _getEffectName(String key) {
    // Mapping effect keys to Turkish names
    const names = {
      'effectRain': 'Yağmur',
      'effectThunder': 'Gök Gürültüsü',
      'effectWind': 'Rüzgar',
      'effectFire': 'Ateş',
      'effectOcean': 'Deniz',
      'effectBirds': 'Kuşlar',
      'effectFootsteps': 'Ayak Sesleri',
      'effectDoor': 'Kapı',
      'effectKnock': 'Kapı Çalma',
      'effectGlass': 'Cam Kırılması',
      'effectSuspense': 'Gerilim',
      'effectRomantic': 'Romantik',
      'effectHappy': 'Neşeli',
      'effectSad': 'Hüzünlü',
      'effectHorror': 'Korku',
      'effectCrowd': 'Kalabalık',
      'effectCity': 'Şehir',
      'effectForest': 'Orman',
    };
    return names[key] ?? key;
  }
}

class _EffectCategory {
  final String id;
  final String name;
  final IconData icon;
  final List<SoundEffect> effects;

  _EffectCategory({
    required this.id,
    required this.name,
    required this.icon,
    required this.effects,
  });
}
