import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../app/theme/app_theme.dart';
import '../data/user_data_service.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final TextEditingController _nameController = TextEditingController();
  String _nameError = '';
  String? _selectedIsland;
  String? _selectedEthnicity;

  static const _regions = {
    'luzon': {
      'label': 'Luzon',
      'tagline': 'Northern Highlands & Lowlands',
      'tint': AppTheme.jalapeno,
      'tribes': [
        {'name': 'Tagalog'},
        {'name': 'Kapampangan'},
        {'name': 'Sambal'},
        {'name': 'Ibanag'},
        {'name': 'Itawes'},
        {'name': 'Gaddang'},
        {'name': 'Ifugao'},
        {'name': 'Kalinga'},
        {'name': 'Ibaloi'},
        {'name': 'Bontoc'},
        {'name': 'Kankanaey'},
        {'name': 'Isnag'},
        {'name': 'Dumagat / Agta', 'sub': 'Negrito'},
      ],
    },
    'visayas': {
      'label': 'Visayas',
      'tagline': 'Central Island Cluster',
      'tint': AppTheme.cerulean,
      'tribes': [
        {'name': 'Cebuano'},
        {'name': 'Hiligaynon', 'sub': 'Ilonggo'},
        {'name': 'Waray'},
        {'name': 'Karay-a'},
        {'name': 'Aklanon'},
        {'name': 'Kinaray-a'},
        {'name': 'Ati', 'sub': 'Negrito'},
      ],
    },
    'mindanao': {
      'label': 'Mindanao',
      'tagline': 'Moro & Lumad Heartland',
      'tint': AppTheme.primary,
      'tribes': [
        {'name': 'Maranao', 'sub': 'Moro'},
        {'name': 'Maguindanao', 'sub': 'Moro'},
        {'name': 'Iranun', 'sub': 'Moro'},
        {'name': 'Tausug', 'sub': 'Moro'},
        {'name': 'Sama', 'sub': 'Moro'},
        {'name': 'Badjao', 'sub': 'Sama Dilaut'},
        {'name': 'Yakan', 'sub': 'Moro'},
        {'name': 'Jama Mapun', 'sub': 'Moro'},
        {'name': 'Kagan', 'sub': 'Moro'},
        {'name': 'Sangil', 'sub': 'Moro'},
        {'name': 'Kalibugan', 'sub': 'Moro'},
        {'name': 'Higaonon', 'sub': 'Lumad'},
        {'name': 'Bukidnon', 'sub': 'Lumad'},
        {'name': 'Matigsalug', 'sub': 'Lumad'},
        {'name': 'Tigwahanon', 'sub': 'Lumad'},
        {'name': 'Umayamnon', 'sub': 'Lumad'},
        {'name': 'W. Bukidnon Manobo', 'sub': 'Lumad'},
        {'name': 'Talaandig', 'sub': 'Lumad'},
        {'name': 'Banwaon', 'sub': 'Agusan Manobo'},
        {'name': 'Ata Manobo', 'sub': 'Lumad'},
        {'name': 'Dulangan Manobo', 'sub': 'Lumad'},
        {'name': 'Arumanen Manobo', 'sub': 'Lumad'},
        {'name': 'Kamigin', 'sub': 'Lumad'},
        {'name': 'Bagobo-Tagabawa', 'sub': 'Lumad'},
        {'name': 'Bagobo-Klata', 'sub': 'Giangan'},
        {'name': 'Bagobo-Obo', 'sub': 'Lumad'},
        {'name': 'Mandaya', 'sub': 'Lumad'},
        {'name': 'Subanon', 'sub': 'Lumad'},
        { 'name': "T'boli", 'sub': 'Tagabili' },
        { 'name': "B'laan", 'sub': 'Lumad' },
        {'name': 'Teduray', 'sub': 'Lumad'},
        {'name': 'Lambangian', 'sub': 'Lumad'},
        {'name': 'Mamanwa', 'sub': 'Lumad'},
        {'name': 'Tagakaulo', 'sub': 'Lumad'},
      ],
    },
  };

  String _query = '';

  List<Map<String, String?>> get _filteredTribes {
    if (_selectedIsland == null) return [];
    final region = _regions[_selectedIsland]!;
    final tribes = region['tribes'] as List<Map<String, String?>>;
    if (_query.isEmpty) return tribes;

    final q = _query.toLowerCase();
    return tribes
        .where((t) =>
            t['name']!.toLowerCase().contains(q) ||
            (t['sub']?.toLowerCase().contains(q) ?? false))
        .toList();
  }

  bool get _canContinue => _nameController.text.trim().isNotEmpty && _selectedEthnicity != null;

  Future<void> _saveAndContinue() async {
    final name = _nameController.text.trim();

    setState(() {
      _nameError = name.isEmpty ? 'Please enter your name' : '';
    });
    if (name.isEmpty || _selectedEthnicity == null) return;

    final data = await UserDataService.loadUserData();
    final updated = data.copyWith(
      userName: name,
      ethnicity: _selectedEthnicity,
      firstVisit: false,
    );
    await UserDataService.saveUserData(updated);

    if (mounted) {
      context.go('/home');
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: AppTheme.tanGradient),
        child: SafeArea(
          bottom: false,
          child: Stack(
            children: [
              Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 32),
                          _buildHeader(),
                          const SizedBox(height: 24),
                          _buildNameField(),
                          const SizedBox(height: 24),
                          _buildMapLabel(),
                          const SizedBox(height: 12),
                          _buildIslandMap(),
                          const SizedBox(height: 16),
                          if (_selectedEthnicity != null) _buildSelectedPill(),
                          _buildQuickActions(),
                          const SizedBox(height: 24),
                        ],
                      ),
                    ),
                  ),
                  _buildContinueButton(),
                ],
              ),
              if (_selectedIsland != null) _buildTribeSheet(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Center(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: AppTheme.maroonGradient,
              shape: BoxShape.circle,
              boxShadow: [AppTheme.tribalShadow],
            ),
            child: const Icon(Icons.language_rounded, size: 52, color: Colors.white),
          ),
          const SizedBox(height: 16),
          Text(
            'Welcome to MindaKnow! 👋',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: AppTheme.primary,
                  fontWeight: FontWeight.w900,
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          Text(
            "Let's personalize your cultural journey.",
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppTheme.mutedForeground,
                  fontWeight: FontWeight.w600,
                ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildNameField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Your name',
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppTheme.foreground,
              ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _nameController,
          onChanged: (v) {
            setState(() {
              _nameError = v.trim().isNotEmpty ? '' : _nameError;
            });
          },
          decoration: InputDecoration(
            hintText: 'e.g. Juan dela Cruz',
            errorText: _nameError.isEmpty ? null : _nameError,
            filled: true,
            fillColor: AppTheme.cardBackground,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: AppTheme.border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: AppTheme.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: AppTheme.primary, width: 2),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
        ),
      ],
    );
  }

  Widget _buildMapLabel() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select your island region',
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppTheme.foreground,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          'Tap an island to explore its cultural groups',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppTheme.mutedForeground,
              ),
        ),
      ],
    );
  }

  Widget _buildSelectedPill() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppTheme.primary.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.primary.withValues(alpha: 0.3), width: 1.5),
      ),
      child: Row(
        children: [
          Icon(Icons.check_circle_rounded, color: AppTheme.primary, size: 18),
          const SizedBox(width: 8),
          Text(
            'Selected: ',
            style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppTheme.mutedForeground),
          ),
          Expanded(
            child: Text(
              _selectedEthnicity!,
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w900, color: AppTheme.primary),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          GestureDetector(
            onTap: () => setState(() => _selectedEthnicity = null),
            child: Icon(Icons.close, size: 16, color: AppTheme.mutedForeground),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions() {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Row(
        children: [
          Expanded(
            child: SizedBox(
              height: 40,
              child: ElevatedButton.icon(
                onPressed: _pickRandom,
                icon: const Icon(Icons.shuffle_rounded, size: 16),
                label: const Text('Surprise me', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 0,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: SizedBox(
              height: 40,
              child: ElevatedButton.icon(
                onPressed: _dontKnow,
                icon: const Icon(Icons.help_outline_rounded, size: 16),
                label: const Text("I don't know", style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 0,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _pickRandom() {
    final all = _regions.values.expand((r) => r['tribes'] as List).toList();
    final t = all[DateTime.now().millisecond % all.length];
    setState(() {
      _selectedIsland = null;
      _selectedEthnicity = t['name'];
    });
  }

  void _dontKnow() {
    setState(() {
      _selectedIsland = null;
      _selectedEthnicity = 'Unsure — Explorer';
    });
  }

  Widget _buildIslandMap() {
    return Container(
      height: 340,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.border, width: 2),
        boxShadow: [AppTheme.cardShadow],
        color: const Color(0xFFE8F4FD),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 185,
            child: _IslandButton(
              islandId: 'luzon',
              label: 'Luzon',
              color: AppTheme.jalapeno,
            ),
          ),
          // Visayas — moved slightly left (was too far right)
          Positioned(
            top: 140,
            right: 18,
            width: MediaQuery.of(context).size.width * 0.45,
            height: 115,
            child: _IslandButton(
              islandId: 'visayas',
              label: 'Visayas',
              color: AppTheme.cerulean,
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            width: MediaQuery.of(context).size.width * 0.72,
            height: 140,
            child: _IslandButton(
              islandId: 'mindanao',
              label: 'Mindanao',
              color: AppTheme.primary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContinueButton() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
      decoration: BoxDecoration(
        color: AppTheme.background,
        border: Border(top: BorderSide(color: AppTheme.border, width: 1.5)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton(
            onPressed: _canContinue ? _saveAndContinue : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primary,
              foregroundColor: Colors.white,
              disabledBackgroundColor: AppTheme.muted,
              disabledForegroundColor: AppTheme.mutedForeground,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              elevation: 0,
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Start Exploring', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
                SizedBox(width: 8),
                Icon(Icons.arrow_forward_rounded, size: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTribeSheet() {
    final region = _regions[_selectedIsland]!;
    final tint = region['tint'] as Color;
    final filtered = _filteredTribes;

    return DraggableScrollableSheet(
      initialChildSize: 0.6,
      minChildSize: 0.3,
      maxChildSize: 0.85,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: AppTheme.cardBackground,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
            border: Border.all(color: AppTheme.border, width: 2),
          ),
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.only(top: 12),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppTheme.border,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: tint,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [AppTheme.tribalShadow],
                      ),
                      child: const Icon(Icons.people_rounded, color: Colors.white, size: 24),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            region['label'] as String,
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
                          ),
                          Text(
                            '${region['tagline']} · ${filtered.length} tribes',
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: AppTheme.mutedForeground,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => setState(() => _selectedIsland = null),
                      icon: Icon(Icons.close, color: AppTheme.mutedForeground),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                child: TextField(
                  onChanged: (v) => setState(() => _query = v),
                  decoration: InputDecoration(
                    hintText: 'Search tribe…',
                    prefixIcon: const Icon(Icons.search, size: 20),
                    filled: true,
                    fillColor: AppTheme.muted.withValues(alpha: 0.4),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  ),
                ),
              ),
              Expanded(
                child: GridView.builder(
                  controller: scrollController,
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                    childAspectRatio: 3.2,
                  ),
                  itemCount: filtered.length,
                  itemBuilder: (context, i) {
                    final tribe = filtered[i];
                    final isActive = _selectedEthnicity == tribe['name'];
                    return _TribeTile(
                      tribeName: tribe['name']!,
                      subLabel: tribe['sub'],
                      isActive: isActive,
                      tint: tint,
                      onTap: () => setState(() => _selectedEthnicity = tribe['name']),
                    );
                  },
                ),
              ),
              SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
                  child: SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: _selectedEthnicity != null ? () => setState(() => _selectedIsland = null) : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: tint,
                        foregroundColor: Colors.white,
                        disabledBackgroundColor: AppTheme.muted,
                        disabledForegroundColor: AppTheme.mutedForeground,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        elevation: 0,
                      ),
                      child: const Text('Confirm', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800)),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _IslandButton extends StatefulWidget {
  final String islandId;
  final String label;
  final Color color;

  const _IslandButton({
    required this.islandId,
    required this.label,
    required this.color,
  });

  @override
  State<_IslandButton> createState() => _IslandButtonState();
}

class _IslandButtonState extends State<_IslandButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final state = context.findAncestorStateOfType<_OnboardingScreenState>();
    final isSelected = state?._selectedIsland == widget.islandId;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          if (state == null) return;
          final currentlySelected = state._selectedIsland;
          state.setState(() {
            state._selectedIsland = (currentlySelected == widget.islandId) ? null : widget.islandId;
          });
        },
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: isSelected ? widget.color : Colors.transparent,
                    width: isSelected ? 3.5 : 0,
                  ),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: widget.color.withValues(alpha: 0.5),
                            blurRadius: 14,
                            spreadRadius: 2,
                          ),
                        ]
                      : null,
                ),
                child: AnimatedScale(
                  scale: isSelected ? 1.14 : (_isHovered ? 1.04 : 1.0),
                  duration: const Duration(milliseconds: 200),
                  child: Image.asset(
                    'assets/images/island-map/ph-${widget.islandId}.png',
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) => Container(
                      decoration: BoxDecoration(
                        color: widget.color.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Text(
                          widget.label,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            color: widget.color,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 8,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: widget.color,
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.2),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Text(
                    widget.label.toUpperCase(),
                    style: const TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TribeTile extends StatelessWidget {
  final String tribeName;
  final String? subLabel;
  final bool isActive;
  final Color tint;
  final VoidCallback onTap;

  const _TribeTile({
    required this.tribeName,
    required this.subLabel,
    required this.isActive,
    required this.tint,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      splashColor: tint.withValues(alpha: 0.25),
      highlightColor: tint.withValues(alpha: 0.15),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: isActive ? tint.withValues(alpha: 0.15) : AppTheme.cardBackground,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isActive ? tint : AppTheme.border,
            width: isActive ? 2 : 1.5,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              tribeName,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w800,
                color: isActive ? tint : AppTheme.foreground,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            if (subLabel != null)
              Text(
                subLabel!,
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                  color: isActive ? tint.withValues(alpha: 0.8) : AppTheme.mutedForeground,
                  letterSpacing: 0.5,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

