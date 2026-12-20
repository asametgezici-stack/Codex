import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

import '../../services/story_world_service.dart';
import '../../theme/app_theme.dart';
import '../../utils/image_operation_helper.dart';

class WorldMapTab extends StatefulWidget {
  final String storyId;
  final bool isAuthor;

  const WorldMapTab({
    super.key,
    required this.storyId,
    required this.isAuthor,
  });

  @override
  State<WorldMapTab> createState() => _WorldMapTabState();
}

class _WorldMapTabState extends State<WorldMapTab> with SingleTickerProviderStateMixin {
  final TransformationController _transformCtrl = TransformationController();
  final GlobalKey _mapCanvasKey = GlobalKey();
  final service = StoryWorldService();
  String? _worldMapUrl;
  Size? _imageNaturalSize;
  ImageStream? _imageStream;
  ImageStreamListener? _imageStreamListener;
  Rect _lastImageRect = Rect.zero;
  bool _loading = true;
  bool _addingPin = false;
  bool _showSidebar = false;

  late AnimationController _zoomController;
  Animation<Matrix4>? _zoomAnimation;

  @override
  void initState() {
    super.initState();
    _loadMap();
    _zoomController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _zoomController.addListener(() {
      if (_zoomAnimation != null) {
        _transformCtrl.value = _zoomAnimation!.value;
      }
    });
  }

  void _resolveMapImageDimensions(String? url) {
    if (_imageStream != null && _imageStreamListener != null) {
      _imageStream!.removeListener(_imageStreamListener!);
    }
    _imageStream = null;
    _imageStreamListener = null;

    if (url == null || url.isEmpty) {
      if (mounted) setState(() => _imageNaturalSize = null);
      return;
    }

    final stream = NetworkImage(url).resolve(ImageConfiguration.empty);
    final listener = ImageStreamListener(
      (ImageInfo info, bool _) {
        final w = info.image.width.toDouble();
        final h = info.image.height.toDouble();
        if (w > 0 && h > 0 && mounted) {
          final next = Size(w, h);
          if (_imageNaturalSize != next) {
            setState(() => _imageNaturalSize = next);
          }
        }
      },
      onError: (_, __) {},
    );
    _imageStream = stream;
    _imageStreamListener = listener;
    stream.addListener(listener);
  }

  Rect _computeRenderedImageRect(double containerW, double containerH) {
    final nat = _imageNaturalSize;
    if (nat == null || nat.width <= 0 || nat.height <= 0) {
      return Rect.fromLTWH(0, 0, containerW, containerH);
    }
    final fitted =
        applyBoxFit(BoxFit.contain, nat, Size(containerW, containerH))
            .destination;
    final dx = (containerW - fitted.width) / 2.0;
    final dy = (containerH - fitted.height) / 2.0;
    return Rect.fromLTWH(dx, dy, fitted.width, fitted.height);
  }

  Future<void> _loadMap() async {
    final doc = await FirebaseFirestore.instance
        .collection('stories')
        .doc(widget.storyId)
        .get();
    if (doc.exists && mounted) {
      final url = doc.data()?['worldMapUrl']?.toString();
      setState(() {
        _worldMapUrl = url;
        _loading = false;
      });
      _resolveMapImageDimensions(url);
    } else if (mounted) {
      setState(() => _loading = false);
    }
  }

  @override
  void dispose() {
    if (_imageStream != null && _imageStreamListener != null) {
      _imageStream!.removeListener(_imageStreamListener!);
    }
    _transformCtrl.dispose();
    _zoomController.dispose();
    super.dispose();
  }

  void _animateMatrixTo(Matrix4 target) {
    _zoomAnimation = Matrix4Tween(
      begin: _transformCtrl.value,
      end: target,
    ).animate(
      CurvedAnimation(parent: _zoomController, curve: Curves.easeInOutCubic),
    );
    _zoomController.forward(from: 0.0);
  }

  void _zoomToPin(double x, double y) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    const double scale = 2.0;

    // Haritanın merkezine getirmek için hesaplama
    final double targetX = -x * scale + screenWidth / 2;
    final double targetY = -y * scale + screenHeight / 3;

    final Matrix4 matrix = Matrix4.identity()
      ..translateByDouble(targetX, targetY, 0.0, 1.0)
      ..scaleByDouble(scale, scale, 1.0, 1.0);

    _animateMatrixTo(matrix);
  }

  void _resetZoom() {
    _animateMatrixTo(Matrix4.identity());
  }

  IconData _getPinIcon(String type) {
    switch (type) {
      case 'castle':
        return Icons.fort_rounded;
      case 'city':
        return Icons.location_city_rounded;
      case 'forest':
        return Icons.forest_rounded;
      case 'dungeon':
        return Icons.shield_rounded;
      case 'temple':
        return Icons.church_rounded;
      default:
        return Icons.location_on_rounded;
    }
  }

  Color _getPinColor(String type) {
    switch (type) {
      case 'castle':
        return Colors.amber.shade600;
      case 'city':
        return Colors.blue.shade500;
      case 'forest':
        return Colors.green.shade500;
      case 'dungeon':
        return Colors.purple.shade500;
      case 'temple':
        return Colors.cyan.shade500;
      default:
        return Colors.red.shade500;
    }
  }

  String _getPinTypeName(String type, AppLocalizations l10n) {
    switch (type) {
      case 'castle':
        return l10n.mapPinCastle;
      case 'city':
        return l10n.mapPinCity;
      case 'forest':
        return l10n.mapPinForest;
      case 'dungeon':
        return l10n.mapPinDungeon;
      case 'temple':
        return l10n.mapPinTemple;
      default:
        return l10n.mapPinDefault;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_worldMapUrl == null || _worldMapUrl!.isEmpty) {
      return _buildNoMapState(isDark, l10n);
    }

    return StreamBuilder<QuerySnapshot>(
      stream: service.getMapPins(widget.storyId),
      builder: (context, snapshot) {
        final pins = snapshot.data?.docs ?? [];

        return Stack(
          children: [
            // Interactive Map Viewer (Exact rendered image bounds inside BoxFit.contain — synced 1:1 with Web!)
            LayoutBuilder(
              builder: (context, constraints) {
                final mapWidth = constraints.maxWidth > 0 ? constraints.maxWidth : 360.0;
                final mapHeight =
                    constraints.maxHeight > 0 ? constraints.maxHeight : 480.0;
                final imageRect =
                    _computeRenderedImageRect(mapWidth, mapHeight);
                _lastImageRect = imageRect;

                return InteractiveViewer(
                  transformationController: _transformCtrl,
                  minScale: 0.5,
                  maxScale: 5.0,
                  boundaryMargin: const EdgeInsets.all(200),
                  child: SizedBox(
                    width: mapWidth,
                    height: mapHeight,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Positioned.fromRect(
                          rect: imageRect,
                          child: GestureDetector(
                            onTapUp: _addingPin
                                ? (details) => _onMapTap(details)
                                : null,
                            child: SizedBox(
                              key: _mapCanvasKey,
                              width: imageRect.width,
                              height: imageRect.height,
                              child: Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  // Map Background Image (fits exact natural aspect ratio rect = zero distortion!)
                                  Positioned.fill(
                                    child: Image.network(
                                      _worldMapUrl!,
                                      fit: BoxFit.fill,
                                      loadingBuilder:
                                          (context, child, loadingProgress) {
                                        if (loadingProgress == null) {
                                          return child;
                                        }
                                        return const Center(
                                          child: CircularProgressIndicator(),
                                        );
                                      },
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                        debugPrint("Map Image Load Error: $error");
                                        return Center(
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Icon(Icons.broken_image_rounded,
                                                  size: 60,
                                                  color: isDark
                                                      ? Colors.white24
                                                      : Colors.black26),
                                              const SizedBox(height: 8),
                                              Text(
                                                l10n.mapLoadError,
                                                style: GoogleFonts.outfit(
                                                  fontSize: 12,
                                                  color: isDark
                                                      ? Colors.white38
                                                      : Colors.black38,
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                  ),

                                  // Map Pins anchored to exact rendered image bounds (0..1 matching Web)
                                  ...pins.map((pin) {
                                    final data =
                                        pin.data() as Map<String, dynamic>;
                                    final rawX =
                                        (data['x'] as num?)?.toDouble() ?? 0.5;
                                    final rawY =
                                        (data['y'] as num?)?.toDouble() ?? 0.5;
                                    final double normX = rawX > 1.0
                                        ? (rawX / imageRect.width)
                                            .clamp(0.04, 0.96)
                                        : rawX.clamp(0.02, 0.98);
                                    final double normY = rawY > 1.0
                                        ? (rawY / imageRect.height)
                                            .clamp(0.04, 0.96)
                                        : rawY.clamp(0.02, 0.98);
                                    final double px = normX * imageRect.width;
                                    final double py = normY * imageRect.height;
                                    final type =
                                        (data['type'] ?? 'default').toString();

                                    return Positioned(
                                      left: px,
                                      top: py,
                                      child: FractionalTranslation(
                                        translation: const Offset(-0.5, -1.0),
                                        child: _MapPin(
                                          data: data,
                                          docId: pin.id,
                                          isDark: isDark,
                                          isAuthor: widget.isAuthor,
                                          storyId: widget.storyId,
                                          icon: _getPinIcon(type),
                                          color: _getPinColor(type),
                                          onTap: () {
                                            _zoomToPin(
                                              imageRect.left + px,
                                              imageRect.top + py,
                                            );
                                            _showPinDetailSheet(
                                                context, data, pin);
                                          },
                                          onEdit: () => _showPinForm(
                                            context,
                                            x: normX,
                                            y: normY,
                                            doc: pin,
                                          ),
                                        ),
                                      ),
                                    );
                                  }),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

            // Sidebar: Location Drawer Control Panel
            AnimatedPositioned(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              left: _showSidebar ? 0 : -260,
              top: 0,
              bottom: 0,
              child: _buildSidebar(pins, isDark, l10n),
            ),

            // Toggle Sidebar Button
            Positioned(
              left: _showSidebar ? 276 : 16,
              top: 16,
              child: GestureDetector(
                onTap: () => setState(() => _showSidebar = !_showSidebar),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: CodexTokens.of(context).surfaceCard,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: CodexTokens.of(context).borderSubtle,
                    ),
                  ),
                  child: Icon(
                    _showSidebar ? Icons.chevron_left_rounded : Icons.menu_open_rounded,
                    color: CodexTokens.of(context).textPrimary,
                    size: 22,
                  ),
                ),
              ),
            ),

            // Reset Zoom Button
            Positioned(
              left: _showSidebar ? 276 : 16,
              top: 76,
              child: GestureDetector(
                onTap: _resetZoom,
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: CodexTokens.of(context).surfaceCard,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: CodexTokens.of(context).borderSubtle,
                    ),
                  ),
                  child: Icon(
                    Icons.center_focus_strong_rounded,
                    color: CodexTokens.of(context).textPrimary,
                    size: 22,
                  ),
                ),
              ),
            ),

            // Map Controls (Author Panel)
            if (widget.isAuthor)
              Positioned(
                right: 16,
                bottom: 16,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Pin add mode
                    _buildControlButton(
                      icon: _addingPin ? Icons.close_rounded : Icons.add_location_alt_rounded,
                      color: _addingPin ? Colors.red.shade600 : Colors.amber.shade700,
                      onTap: () => setState(() => _addingPin = !_addingPin),
                      isDark: isDark,
                    ),
                    const SizedBox(height: 10),
                    // Map upload
                    _buildControlButton(
                      icon: Icons.upload_file_rounded,
                      color: Colors.blue.shade600,
                      onTap: _uploadMap,
                      isDark: isDark,
                    ),
                  ],
                ),
              ),

            // Info Indicator
            if (_addingPin)
              Positioned(
                top: 16,
                left: 0,
                right: 0,
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.amber.shade700,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.touch_app_rounded, color: Colors.white, size: 18),
                        const SizedBox(width: 6),
                        Text(
                          l10n.tapToAddPin,
                          style: GoogleFonts.outfit(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _buildNoMapState(bool isDark, AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.map_outlined,
            size: 60,
            color: isDark ? Colors.white12 : Colors.black12,
          ),
          const SizedBox(height: 12),
          Text(
            l10n.noMapYet,
            style: GoogleFonts.outfit(
              fontSize: 14,
              color: isDark ? Colors.white38 : Colors.black38,
            ),
          ),
          if (widget.isAuthor) ...[
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: _uploadMap,
              icon: const Icon(Icons.upload_rounded),
              label: Text(l10n.uploadMap),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber.shade700,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.3),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Icon(icon, color: Colors.white, size: 22),
      ),
    );
  }

  Widget _buildSidebar(List<DocumentSnapshot> pins, bool isDark, AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    final codex = CodexTokens.of(context);
    return ClipRRect(
      borderRadius: const BorderRadius.only(topRight: Radius.circular(32), bottomRight: Radius.circular(32)),
      child: Container(
        width: 250,
        decoration: BoxDecoration(
          color: codex.surfaceCard,
          border: Border(
            right: BorderSide(
              color: codex.borderSubtle,
              width: 1.2,
            ),
          ),
        ),
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 80),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  l10n.mapCartographyPanel,
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                    color: Colors.amber.shade700,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                child: Text(
                  l10n.mapAllLocations,
                  style: GoogleFonts.merriweather(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: pins.isEmpty
                    ? Center(
                        child: Text(
                          l10n.mapNoLocationsFound,
                          style: GoogleFonts.outfit(fontSize: 12, color: isDark ? Colors.white38 : Colors.black38),
                        ),
                      )
                    : ListView.builder(
                        itemCount: pins.length,
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        itemBuilder: (context, index) {
                          final doc = pins[index];
                          final data = doc.data() as Map<String, dynamic>;
                          final title = data['title'] ?? '';
                          final type = data['type'] ?? 'default';
                          final x = (data['x'] as num?)?.toDouble() ?? 0.0;
                          final y = (data['y'] as num?)?.toDouble() ?? 0.0;

                          return Container(
                            margin: const EdgeInsets.only(bottom: 6),
                            child: Material(
                              color: Colors.transparent,
                              child: ListTile(
                                leading: Icon(_getPinIcon(type), color: _getPinColor(type), size: 20),
                                title: Text(
                                  title,
                                  style: GoogleFonts.outfit(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: isDark ? Colors.white70 : Colors.black87,
                                  ),
                                ),
                                subtitle: Text(
                                  _getPinTypeName(type, l10n),
                                  style: GoogleFonts.outfit(
                                    fontSize: 10,
                                    color: isDark ? Colors.white30 : Colors.black38,
                                  ),
                                ),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                dense: true,
                                onTap: () {
                                  final rect = _lastImageRect.width > 0
                                      ? _lastImageRect
                                      : Rect.fromLTWH(
                                          0,
                                          0,
                                          MediaQuery.of(context).size.width,
                                          MediaQuery.of(context).size.height,
                                        );
                                  final px = x <= 1.0 ? x * rect.width : x;
                                  final py = y <= 1.0 ? y * rect.height : y;
                                  _zoomToPin(rect.left + px, rect.top + py);
                                  _showPinDetailSheet(context, data, doc);
                                },
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
      ),
    );
  }

  Future<void> _uploadMap() async {
    try {
      final helper = ImageOperationHelper();
      final file = await helper.pickImage();
      if (file == null) return;

      setState(() => _loading = true);

      final url = await helper.uploadImage(
        imageFile: file,
        folderName: 'story_worlds/${widget.storyId}/map',
      );
      if (url != null) {
        await service.saveWorldMapUrl(widget.storyId, url);
        if (mounted) {
          setState(() {
            _worldMapUrl = url;
            _imageNaturalSize = null;
            _loading = false;
          });
          _resolveMapImageDimensions(url);
        }
      } else {
        if (mounted) setState(() => _loading = false);
      }
    } catch (e) {
      debugPrint("Map Upload Error: $e");
      if (mounted) setState(() => _loading = false);
    }
  }

  void _onMapTap(TapUpDetails details) {
    final renderBox =
        _mapCanvasKey.currentContext?.findRenderObject() as RenderBox?;
    if (renderBox == null ||
        renderBox.size.width <= 0 ||
        renderBox.size.height <= 0) {
      return;
    }
    final localPos = renderBox.globalToLocal(details.globalPosition);
    final normX = (localPos.dx / renderBox.size.width).clamp(0.02, 0.98);
    final normY = (localPos.dy / renderBox.size.height).clamp(0.02, 0.98);
    _showPinForm(context, x: normX, y: normY);
    setState(() => _addingPin = false);
  }

  void _showPinForm(BuildContext context, {required double x, required double y, DocumentSnapshot? doc}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    final data = doc?.data() as Map<String, dynamic>?;
    final titleCtrl = TextEditingController(text: data?['title'] ?? '');
    final descCtrl = TextEditingController(text: data?['description'] ?? '');
    String selectedType = data?['type'] ?? 'default';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) => Container(
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF0F0F1E) : Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
          ),
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 24,
            left: 24,
            right: 24,
            top: 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                doc == null ? l10n.addPin : l10n.editPin,
                style: GoogleFonts.merriweather(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: titleCtrl,
                style: GoogleFonts.outfit(color: isDark ? Colors.white : Colors.black87),
                decoration: InputDecoration(
                  labelText: l10n.pinTitle,
                  filled: true,
                  fillColor: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.black.withValues(alpha: 0.03),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: descCtrl,
                maxLines: 3,
                style: GoogleFonts.outfit(color: isDark ? Colors.white : Colors.black87),
                decoration: InputDecoration(
                  labelText: l10n.pinDescription,
                  filled: true,
                  fillColor: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.black.withValues(alpha: 0.03),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Pin Type drop down
              Text(
                l10n.mapPinLocationType,
                style: GoogleFonts.outfit(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: isDark ? Colors.white70 : Colors.black54,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.black.withValues(alpha: 0.03),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: selectedType,
                    dropdownColor: isDark ? const Color(0xFF1E1E30) : Colors.white,
                    style: GoogleFonts.outfit(color: isDark ? Colors.white : Colors.black87),
                    items: [
                      DropdownMenuItem(value: 'default', child: Text(l10n.mapPinDefault, style: GoogleFonts.outfit())),
                      DropdownMenuItem(value: 'castle', child: Text(l10n.mapPinCastle, style: GoogleFonts.outfit())),
                      DropdownMenuItem(value: 'city', child: Text(l10n.mapPinCity, style: GoogleFonts.outfit())),
                      DropdownMenuItem(value: 'forest', child: Text(l10n.mapPinForest, style: GoogleFonts.outfit())),
                      DropdownMenuItem(value: 'dungeon', child: Text(l10n.mapPinDungeon, style: GoogleFonts.outfit())),
                      DropdownMenuItem(value: 'temple', child: Text(l10n.mapPinTemple, style: GoogleFonts.outfit())),
                    ],
                    onChanged: (val) {
                      if (val != null) {
                        setSheetState(() => selectedType = val);
                      }
                    },
                  ),
                ),
              ),
              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    service.saveMapPin(widget.storyId, doc?.id, {
                      'x': data?['x'] ?? x,
                      'y': data?['y'] ?? y,
                      'title': titleCtrl.text.trim(),
                      'description': descCtrl.text.trim(),
                      'type': selectedType,
                    });
                    Navigator.pop(ctx);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _getPinColor(selectedType),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Text(
                    l10n.save,
                    style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        titleCtrl.dispose();
        descCtrl.dispose();
      });
    });
  }

  void _showPinDetailSheet(BuildContext context, Map<String, dynamic> data, DocumentSnapshot pinDoc) {
    final docId = pinDoc.id;
    final type = (data['type'] ?? 'default').toString();
    final pinColor = _getPinColor(type);
    final title = (data['title'] ?? '').toString();
    final description = (data['description'] ?? '').toString();
    final l10n = AppLocalizations.of(context)!;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        final codex = CodexTokens.of(ctx);
        return Container(
          decoration: BoxDecoration(
            color: codex.surfaceCard,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
            border: Border.all(color: pinColor.withValues(alpha: 0.3), width: 1.2),
          ),
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: pinColor.withValues(alpha: 0.15),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(_getPinIcon(type), color: pinColor, size: 28),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: GoogleFonts.merriweather(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: codex.textPrimary,
                          ),
                        ),
                        Text(
                          _getPinTypeName(type, l10n),
                          style: GoogleFonts.outfit(
                            fontSize: 12,
                            color: pinColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (widget.isAuthor) ...[
                    IconButton(
                      icon: Icon(Icons.edit_rounded, color: Colors.blue.shade400),
                      onPressed: () {
                        Navigator.pop(ctx);
                        _showPinForm(
                          context,
                          x: (data['x'] as num?)?.toDouble() ?? 0.5,
                          y: (data['y'] as num?)?.toDouble() ?? 0.5,
                          doc: pinDoc,
                        );
                      },
                    ),
                    IconButton(
                      icon: Icon(Icons.delete_rounded, color: Colors.red.shade400),
                      onPressed: () {
                        Navigator.pop(ctx);
                        service.deleteMapPin(widget.storyId, docId);
                      },
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 20),
              if (description.isNotEmpty)
                Text(
                  description,
                  style: GoogleFonts.outfit(
                    fontSize: 14,
                    height: 1.6,
                    color: codex.textSecondary,
                  ),
                )
              else
                Text(l10n.buBolgeHakkindaHenuz, style: GoogleFonts.outfit(
                    fontSize: 13,
                    fontStyle: FontStyle.italic,
                    color: codex.textMuted,
                  ),
                ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }
}

// ═══════════════════════════════════════════════
// ─── Map Pin Widget ──────────────────────────
// ═══════════════════════════════════════════════
class _MapPin extends StatelessWidget {
  final Map<String, dynamic> data;
  final String docId;
  final bool isDark;
  final bool isAuthor;
  final String storyId;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  final VoidCallback onEdit;

  const _MapPin({
    required this.data,
    required this.docId,
    required this.isDark,
    required this.isAuthor,
    required this.storyId,
    required this.icon,
    required this.color,
    required this.onTap,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final title = data['title'] ?? '';

    return GestureDetector(
      onTap: onTap,
      onDoubleTap: isAuthor ? onEdit : null,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Pin Label Banner
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: isDark
                  ? const Color(0xFA0A0A16)
                  : Colors.white.withValues(alpha: 0.95),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: color.withValues(alpha: 0.3), width: 1),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Text(
              title,
              style: GoogleFonts.outfit(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
          ),
          const SizedBox(height: 4),

          // Pin Icon Frame + non-layout-shifting Ripple Pulse
          SizedBox(
            width: 32,
            height: 32,
            child: Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                OverflowBox(
                  maxWidth: 96,
                  maxHeight: 96,
                  child: _PulsingPinCircle(color: color),
                ),
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                    boxShadow: [
                      BoxShadow(
                        color: color.withValues(alpha: 0.6),
                        blurRadius: 10,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: Center(
                    child: Icon(
                      icon,
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════
// ─── Pulsing Ripple Circle ─────────────────────
// ═══════════════════════════════════════════════
class _PulsingPinCircle extends StatefulWidget {
  final Color color;
  const _PulsingPinCircle({required this.color});

  @override
  State<_PulsingPinCircle> createState() => _PulsingPinCircleState();
}

class _PulsingPinCircleState extends State<_PulsingPinCircle> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat();
    _animation = Tween<double>(begin: 0.5, end: 1.8).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Container(
          width: 50 * _animation.value,
          height: 50 * _animation.value,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: widget.color.withValues(alpha: (1.0 - _controller.value).clamp(0.0, 1.0) * 0.15),
            border: Border.all(
              color: widget.color.withValues(alpha: (1.0 - _controller.value).clamp(0.0, 1.0) * 0.4),
              width: 1.5,
            ),
          ),
        );
      },
    );
  }
}
