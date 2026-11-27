import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../services/challenge_service.dart';

class ReadingChallengesScreen extends StatefulWidget {
  const ReadingChallengesScreen({super.key});
  @override
  State<ReadingChallengesScreen> createState() => _ReadingChallengesScreenState();
}

class _ReadingChallengesScreenState extends State<ReadingChallengesScreen> {
  final _service = ChallengeService();
  List<ReadingChallenge> _active = [];
  bool _isLoading = true;

  @override
  void didChangeDependencies() { 
    super.didChangeDependencies(); 
    if (_isLoading) _load(); 
  }

  Future<void> _load() async {
    final l10n = AppLocalizations.of(context)!;
    final challenges = await _service.getActiveChallenges(l10n);
    if (mounted) setState(() { _active = challenges; _isLoading = false; });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0D0D1A) : Colors.grey.shade50,
      appBar: AppBar(
        title: Text(l10n.challengesTitle, style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent, elevation: 0,
        actions: [
          IconButton(icon: const Icon(Icons.add_circle_outline), onPressed: () => _showAddDialog(isDark, l10n)),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(onRefresh: _load, child: _active.isEmpty ? _buildEmptyState(isDark, l10n) : _buildChallengeList(isDark)),
    );
  }

  Widget _buildEmptyState(bool isDark, AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    return Center(child: Padding(
      padding: const EdgeInsets.all(40),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        const Text('🎯', style: TextStyle(fontSize: 64)),
        const SizedBox(height: 20),
        Text(l10n.challengesEmpty, style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black87)),
        const SizedBox(height: 8),
        Text(l10n.challengesEmptyDesc, textAlign: TextAlign.center, style: GoogleFonts.outfit(fontSize: 14, color: isDark ? Colors.white54 : Colors.grey)),
        const SizedBox(height: 24),
        ElevatedButton.icon(
          onPressed: () => _showAddDialog(isDark, l10n),
          icon: const Icon(Icons.add),
          label: Text(l10n.challengesAddGoal),
          style: ElevatedButton.styleFrom(backgroundColor: Colors.orangeAccent, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
        ),
      ]),
    ));
  }

  Widget _buildChallengeList(bool isDark) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _active.length,
      itemBuilder: (ctx, i) => _buildChallengeCard(_active[i], isDark),
    );
  }

  Widget _buildChallengeCard(ReadingChallenge challenge, bool isDark) {
    final progressPercent = (challenge.progress * 100).round();
    final isComplete = challenge.isCompleted;
    
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isComplete ? Colors.green.withValues(alpha: 0.5) : (isDark ? Colors.white10 : Colors.grey.shade200)),
        boxShadow: isComplete ? [BoxShadow(color: Colors.green.withValues(alpha: 0.1), blurRadius: 12)] : null,
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Text(challenge.icon, style: const TextStyle(fontSize: 32)),
          const SizedBox(width: 14),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(challenge.title, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 16, color: isDark ? Colors.white : Colors.black87)),
            Text('${challenge.current} / ${challenge.target} ${challenge.description}', style: GoogleFonts.outfit(fontSize: 13, color: isDark ? Colors.white54 : Colors.grey)),
          ])),
          if (isComplete) const Icon(Icons.check_circle, color: Colors.green, size: 28),
        ]),
        const SizedBox(height: 16),
        // Progress bar
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: LinearProgressIndicator(
            value: challenge.progress,
            minHeight: 10,
            backgroundColor: isDark ? Colors.white.withValues(alpha: 0.08) : Colors.grey.shade200,
            valueColor: AlwaysStoppedAnimation(isComplete ? Colors.green : Colors.orangeAccent),
          ),
        ),
        const SizedBox(height: 8),
        Align(alignment: Alignment.centerRight, child: Text('$progressPercent%', style: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.w600, color: isComplete ? Colors.green : Colors.orangeAccent))),
      ]),
    );
  }

  void _showAddDialog(bool isDark, AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    final templates = _service.getTemplates(l10n);
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: isDark ? const Color(0xFF1A1A2E) : Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey.shade400, borderRadius: BorderRadius.circular(2)))),
          const SizedBox(height: 20),
          Text(l10n.challengesPickGoal, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 20, color: isDark ? Colors.white : Colors.black87)),
          const SizedBox(height: 16),
          ...templates.map((t) => _buildTemplateCard(t, isDark)),
          SizedBox(height: MediaQuery.of(context).padding.bottom),
        ]),
      ),
    );
  }

  Widget _buildTemplateCard(ChallengeTemplate template, bool isDark) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.06) : Colors.grey.shade50,
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Text(template.icon, style: const TextStyle(fontSize: 28)),
        title: Text(template.title, style: GoogleFonts.outfit(fontWeight: FontWeight.w600, color: isDark ? Colors.white : Colors.black87)),
        subtitle: Text(template.description, style: GoogleFonts.outfit(fontSize: 12, color: isDark ? Colors.white54 : Colors.grey)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () => _showTargetPicker(template, isDark),
      ),
    );
  }

  void _showTargetPicker(ChallengeTemplate template, bool isDark) {
    final l10n = AppLocalizations.of(context)!;
    Navigator.pop(context); // Close template sheet
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: isDark ? const Color(0xFF1A1A2E) : Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('${template.icon} ${l10n.challengesSetTarget}', style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
        content: Wrap(
          spacing: 12, runSpacing: 12,
          children: template.suggestedTargets.map((target) => GestureDetector(
            onTap: () async {
              Navigator.pop(ctx);
              await _service.joinChallenge(challengeType: template.type, target: target);
              _load();
              if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.challengesGoalSet(target)), backgroundColor: Colors.green));
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              decoration: BoxDecoration(
                color: Colors.orangeAccent.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.orangeAccent.withValues(alpha: 0.3)),
              ),
              child: Text('$target', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.orangeAccent)),
            ),
          )).toList(),
        ),
      ),
    );
  }
}
