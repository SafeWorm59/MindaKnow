import 'package:flutter/material.dart';
import '../../app/theme/app_theme.dart';
import '../../data/tribe_data.dart';

enum CompareAspect {
  general,
  location,
  language,
  greetings,
  cuisine,
  literature,
  music,
  textiles,
  attire,
  dances,
  visualArts,
}

extension CompareAspectExt on CompareAspect {
  String get label {
    switch (this) {
      case CompareAspect.general:    return 'General Info';
      case CompareAspect.location:   return 'Location';
      case CompareAspect.language:   return 'Language';
      case CompareAspect.greetings:  return 'Greetings & Phrases';
      case CompareAspect.cuisine:    return 'Cuisine';
      case CompareAspect.literature: return 'Literature';
      case CompareAspect.music:      return 'Music';
      case CompareAspect.textiles:   return 'Textile Arts';
      case CompareAspect.attire:     return 'Traditional Attire';
      case CompareAspect.dances:     return 'Dance';
      case CompareAspect.visualArts:  return 'Visual Arts';
    }
  }

  IconData get icon {
    switch (this) {
      case CompareAspect.general:    return Icons.people_alt_rounded;
      case CompareAspect.location:    return Icons.location_on_rounded;
      case CompareAspect.language:    return Icons.language_rounded;
      case CompareAspect.greetings:  return Icons.record_voice_over_rounded;
      case CompareAspect.cuisine:     return Icons.restaurant_rounded;
      case CompareAspect.literature: return Icons.menu_book_rounded;
      case CompareAspect.music:       return Icons.music_note_rounded;
      case CompareAspect.textiles:     return Icons.dry_cleaning_rounded;
      case CompareAspect.attire:      return Icons.checkroom_rounded;
      case CompareAspect.dances:      return Icons.sports_mma_rounded;
      case CompareAspect.visualArts:  return Icons.palette_rounded;
    }
  }
}

enum CompareStep { aspects, tribe, result }

// ---- Row types for the comparison table ----
class _LabelRow {
  final String label;
  final String value;
  const _LabelRow(this.label, this.value);
}

class _ListRow {
  final String label;
  final List<String> items;
  final String Function(String item)? renderItem;
  const _ListRow(this.label, this.items, {this.renderItem});
}

// ---------------------------------------------------------------------------
// CompareDialog
// ---------------------------------------------------------------------------
class CompareDialog extends StatefulWidget {
  final bool open;
  final ValueChanged<bool> onOpenChange;
  final TribeData baseTribe;

  const CompareDialog({
    super.key,
    required this.open,
    required this.onOpenChange,
    required this.baseTribe,
  });

  @override
  State<CompareDialog> createState() => _CompareDialogState();
}

class _CompareDialogState extends State<CompareDialog> {
  CompareStep _step = CompareStep.aspects;
  Set<CompareAspect> _selected = {CompareAspect.general, CompareAspect.language};
  String? _otherTribeId;
  String _search = '';

  // Pre-loaded tribe data cache for the candidate list
  Map<String, TribeData> _tribeCache = {};
  bool _cacheLoaded = false;

  TribeData? _otherTribeData;
  bool _loadingOther = false;

  bool get _isMoro => widget.baseTribe.classification == 'Moro';
  Color get _headerColor => _isMoro ? AppTheme.jalapeno : AppTheme.lumadBright;

  Color get _baseAccent {
    if (_isMoro) return const Color(0xFFE8F5ED);
    return const Color(0xFFFAF0F2);
  }

  Color get _otherAccent => const Color(0xFFFFF8EC);

  List<String> get _allTribeIds => [
    'maranao', 'maguindanao', 'iranun', 'tausug',
    'sama', 'badjao', 'jama-mapun', 'yakan', 'kagan', 'sangil', 'kalibugan',
    'higaonon', 'bukidnon', 'matigsalug', 'tigwahanon', 'umayamnon',
    'western-bukidnon', 'talaandig', 'banwaon', 'ata-manobo',
    'dulangan-manobo', 'arumanen-manobo', 'kamigin', 'tagakaulo',
    'bagobo-tagabawa', 'bagobo-klata', 'bagobo-obo', 'mandaya',
    'subanon', 'tboli', 'blaan', 'teduray', 'lambangian', 'mamanwa',
  ];

  Future<void> _ensureCacheLoaded() async {
    if (_cacheLoaded) return;
    final results = await Future.wait(
      _allTribeIds.map((id) => getTribeData(id)),
    );
    final map = <String, TribeData>{};
    for (var i = 0; i < _allTribeIds.length; i++) {
      map[_allTribeIds[i]] = results[i];
    }
    if (mounted) {
      setState(() {
        _tribeCache = map;
        _cacheLoaded = true;
      });
    }
  }

  List<TribeData> get _candidates {
    if (!_cacheLoaded) return [];
    final baseId = _allTribeIds.firstWhere(
      (id) => _tribeCache[id]?.name.toLowerCase() == widget.baseTribe.name.toLowerCase(),
      orElse: () => '',
    );
    return _allTribeIds
        .where((id) => id != baseId && baseId.isNotEmpty)
        .where((id) {
          if (_search.isEmpty) return true;
          final td = _tribeCache[id];
          if (td == null) return false;
          return td.name.toLowerCase().contains(_search.toLowerCase()) ||
              td.cluster.toLowerCase().contains(_search.toLowerCase());
        })
        .map((id) => _tribeCache[id]!)
        .toList();
  }

  void _reset() {
    setState(() {
      _step = CompareStep.aspects;
      _selected = {CompareAspect.general, CompareAspect.language};
      _otherTribeId = null;
      _otherTribeData = null;
      _search = '';
    });
  }

  void _handleOpenChange(bool o) {
    if (!o) _reset();
    widget.onOpenChange(o);
  }

  void _loadOtherTribe(String id) async {
    setState(() => _loadingOther = true);
    final data = await getTribeData(id);
    if (mounted) {
      setState(() {
        _otherTribeId = id;
        _otherTribeData = data;
        _loadingOther = false;
        _step = CompareStep.result;
      });
    }
  }

  List<dynamic> _rowsForAspect(CompareAspect aspect, TribeData td) {
    switch (aspect) {
      case CompareAspect.general:
        return [
          _LabelRow('Tribe',            td.name),
          _LabelRow('Classification',   td.classification),
          _LabelRow('Cluster',          td.cluster),
          _LabelRow('Population',       td.population ?? '—'),
          _LabelRow('Overview',         td.overview ?? '—'),
        ];
      case CompareAspect.location:
        return [_LabelRow('Ancestral Domain', td.location ?? '—')];
      case CompareAspect.language:
        return [
          _LabelRow('Language Name',    td.language['name'] ?? '—'),
          _LabelRow('Language Family',  td.language['family'] ?? '—'),
          _LabelRow('Dialects',         td.language['dialects'] ?? '—'),
          _LabelRow('Writing System',   td.language['writingSystem'] ?? '—'),
        ];
      case CompareAspect.greetings:
        if (td.greetings.isEmpty) return [_ListRow('Phrases', ['— No data'])];
        return [
          _ListRow('Phrases', td.greetings.entries.map((e) => e.key).toList(),
            renderItem: (k) => '$k  →  ${td.greetings[k]}'),
        ];
      case CompareAspect.cuisine:
        if (td.cuisine.isEmpty) return [_ListRow('Dishes', ['— No data'])];
        return [_ListRow('Dishes', td.cuisine.map((c) => c['name']?.toString() ?? '').where((s) => s.isNotEmpty).toList())];
      case CompareAspect.literature:
        if (td.literature.isEmpty) return [_ListRow('Works', ['— No data'])];
        return [_ListRow('Works', td.literature.map((l) => l['name']?.toString() ?? '').where((s) => s.isNotEmpty).toList())];
      case CompareAspect.music:
        if (td.music.isEmpty) return [_ListRow('Instruments / Forms', ['— No data'])];
        return [_ListRow('Instruments / Forms', td.music.map((m) => m['name']?.toString() ?? '').where((s) => s.isNotEmpty).toList())];
      case CompareAspect.textiles:
        final items = td.textiles.where((t) => t['category'] == 'textile').toList();
        if (items.isEmpty) return [_ListRow('Textiles', ['— No data'])];
        return [_ListRow('Textiles', items.map((t) => t['name']?.toString() ?? '').where((s) => s.isNotEmpty).toList())];
      case CompareAspect.attire:
        final items = td.attire.isNotEmpty ? td.attire : td.textiles.where((t) => t['category'] == 'attire').toList();
        if (items.isEmpty) return [_ListRow('Attire', ['— No data'])];
        return [_ListRow('Attire', items.map((t) => t['name']?.toString() ?? '').where((s) => s.isNotEmpty).toList())];
      case CompareAspect.dances:
        if (td.dances.isEmpty) return [_ListRow('Dances', ['— No data'])];
        return [_ListRow('Dances', td.dances.map((d) => d['name']?.toString() ?? '').where((s) => s.isNotEmpty).toList())];
      case CompareAspect.visualArts:
        if (td.visualArts.isEmpty) return [_ListRow('Visual Arts', ['— No data'])];
        return [_ListRow('Visual Arts', td.visualArts.map((v) => v['name']?.toString() ?? '').where((s) => s.isNotEmpty).toList())];
    }
  }

  @override
  void initState() {
    super.initState();
    _ensureCacheLoaded();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.open) return const SizedBox.shrink();

    final screenWidth = MediaQuery.of(context).size.width;
    final dialogWidth = screenWidth > 644 ? 580.0 : screenWidth * 0.9;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      child: SizedBox(
        width: dialogWidth,
        height: 680,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              decoration: BoxDecoration(
                color: _headerColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(26),
                  topRight: Radius.circular(26),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.compare_arrows, color: Colors.white, size: 22),
                      const SizedBox(width: 10),
                      Text(
                        'Compare Tribes',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _stepLabel,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.85),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),

            // Body
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: _buildBody(),
              ),
            ),

            // Footer
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                border: Border(top: BorderSide(color: AppTheme.border, width: 1.5)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (_step != CompareStep.aspects) _stepBadge(),
                  if (_step == CompareStep.aspects) const SizedBox.shrink(),
                  Row(
                    children: [
                      if (_step != CompareStep.aspects)
                        TextButton.icon(
                          onPressed: _goBack,
                          icon: const Icon(Icons.arrow_back, size: 18),
                          label: const Text('Back'),
                        ),
                      const SizedBox(width: 8),
                      _nextButton(),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String get _stepLabel {
    switch (_step) {
      case CompareStep.aspects:
        return 'Step 1 of 3 — Choose aspects to compare';
      case CompareStep.tribe:
        return 'Step 2 of 3 — Pick another tribe';
      case CompareStep.result:
        return 'Comparing ${widget.baseTribe.name} vs ${_otherTribeData?.name ?? ""}';
    }
  }

  Widget _stepBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        border: Border.all(color: AppTheme.border),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        '${_selected.length} aspect${_selected.length == 1 ? '' : 's'}',
        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
      ),
    );
  }

  Widget _buildBody() {
    switch (_step) {
      case CompareStep.aspects: return _buildAspects();
      case CompareStep.tribe:   return _buildTribePicker();
      case CompareStep.result:  return _buildResult();
    }
  }

  Widget _buildAspects() {
    return Column(
      children: [
        for (final aspect in CompareAspect.values)
          _buildAspectTile(aspect),
      ],
    );
  }

  Widget _buildAspectTile(CompareAspect aspect) {
    final active = _selected.contains(aspect);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: active ? _headerColor.withValues(alpha: 0.1) : AppTheme.cardBackground,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            setState(() {
              final s = Set<CompareAspect>.from(_selected);
              s.contains(aspect) ? s.remove(aspect) : s.add(aspect);
              _selected = s;
            });
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: active ? _headerColor : AppTheme.border,
                width: 2,
              ),
            ),
            child: Row(
              children: [
                Icon(aspect.icon, size: 18, color: active ? _headerColor : AppTheme.mutedForeground),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    aspect.label,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.3,
                      color: active ? _headerColor : AppTheme.foreground,
                    ),
                  ),
                ),
                Container(
                  width: 18,
                  height: 18,
                  decoration: BoxDecoration(
                    color: active ? _headerColor : Colors.transparent,
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(
                      color: active ? _headerColor : AppTheme.border,
                      width: 1.5,
                    ),
                  ),
                  child: active
                      ? const Icon(Icons.check, size: 12, color: Colors.white)
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTribePicker() {
    final nameToId = <String, String>{};
    for (final id in _allTribeIds) {
      final td = _tribeCache[id];
      if (td != null) nameToId[td.name.toLowerCase()] = id;
    }
    final selectedId = _otherTribeId;

    return Column(
      children: [
        TextField(
          onChanged: (v) => setState(() => _search = v),
          decoration: InputDecoration(
            hintText: 'Search tribe or cluster...',
            prefixIcon: const Icon(Icons.search),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
          ),
        ),
        const SizedBox(height: 12),
        if (!_cacheLoaded)
          const Center(child: CircularProgressIndicator())
        else if (_candidates.isEmpty)
          Center(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text('No tribes found.', style: TextStyle(color: AppTheme.mutedForeground)),
            ),
          )
        else
          for (final td in _candidates)
            _buildTribeCandidateTile(td, selectedId, nameToId),
      ],
    );
  }

  Widget _buildTribeCandidateTile(TribeData td, String? selectedId, Map<String, String> nameToId) {
    final isSelected = selectedId != null &&
        _tribeCache[selectedId]?.name.toLowerCase() == td.name.toLowerCase();
    final lookupId = nameToId[td.name.toLowerCase()];

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: isSelected ? _headerColor.withValues(alpha: 0.08) : AppTheme.cardBackground,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: _loadingOther || lookupId == null
              ? null
              : () => _loadOtherTribe(lookupId),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: isSelected ? _headerColor : AppTheme.border,
                width: 2,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: _headerColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Text(td.emoji, style: const TextStyle(fontSize: 18)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        td.name,
                        style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
                      ),
                      Text(
                        '${td.cluster} · ${td.classification}',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.mutedForeground,
                        ),
                      ),
                    ],
                  ),
                ),
                if (isSelected && _loadingOther)
                  const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                if (isSelected && !_loadingOther)
                  Icon(Icons.check, size: 18, color: _headerColor),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildResult() {
    if (_otherTribeData == null) return const SizedBox.shrink();

    final sortedAspects = CompareAspect.values.where((a) => _selected.contains(a)).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildResultHeader(),
        const SizedBox(height: 12),
        for (final aspect in sortedAspects) _buildAspectSection(aspect),
      ],
    );
  }

  Widget _buildResultHeader() {
    return Row(
      children: [
        const SizedBox(width: 100),
        const SizedBox(width: 6),
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
            decoration: BoxDecoration(
              color: _baseAccent,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Text(widget.baseTribe.emoji, style: const TextStyle(fontSize: 20)),
                const SizedBox(height: 4),
                Text(
                  widget.baseTribe.name,
                  style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w900),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
            decoration: BoxDecoration(
              color: _otherAccent,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Text(_otherTribeData!.emoji, style: const TextStyle(fontSize: 20)),
                const SizedBox(height: 4),
                Text(
                  _otherTribeData!.name,
                  style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w900),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAspectSection(CompareAspect aspect) {
    final baseRows = _rowsForAspect(aspect, widget.baseTribe);
    final otherRows = _rowsForAspect(aspect, _otherTribeData!);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.border, width: 2),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            color: AppTheme.muted.withValues(alpha: 0.5),
            child: Row(
              children: [
                Icon(aspect.icon, size: 16, color: _headerColor),
                const SizedBox(width: 8),
                Text(
                  aspect.label.toUpperCase(),
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.5,
                    color: _headerColor,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              children: [
                for (var i = 0; i < baseRows.length; i++)
                  _buildResultRow(baseRows[i], i < otherRows.length ? otherRows[i] : _LabelRow('', '—')),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultRow(dynamic b, dynamic o) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              _getLabel(b),
              style: TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.w800,
                color: AppTheme.mutedForeground,
                letterSpacing: 0.3,
              ),
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: _baseAccent,
                borderRadius: BorderRadius.circular(10),
              ),
              child: _buildValueCell(b),
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: _otherAccent,
                borderRadius: BorderRadius.circular(10),
              ),
              child: _buildValueCell(o),
            ),
          ),
        ],
      ),
    );
  }

  String _getLabel(dynamic row) {
    if (row is _LabelRow) return row.label;
    if (row is _ListRow) return row.label;
    return '';
  }

  Widget _buildValueCell(dynamic row) {
    if (row is _LabelRow) {
      return Text(row.value, style: const TextStyle(fontSize: 10, height: 1.4));
    }
    if (row is _ListRow) {
      if (row.items.isEmpty || (row.items.length == 1 && row.items.first == '— No data')) {
        return Text(
          row.items.isNotEmpty ? row.items.first : '—',
          style: TextStyle(
            fontSize: 10,
            height: 1.4,
            color: AppTheme.mutedForeground.withValues(alpha: 0.7),
            fontStyle: FontStyle.italic,
          ),
        );
      }
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final item in row.items)
            Padding(
              padding: const EdgeInsets.only(bottom: 3),
              child: Text(
                row.renderItem != null ? row.renderItem!(item) : item,
                style: const TextStyle(fontSize: 10, height: 1.4),
              ),
            ),
        ],
      );
    }
    return const Text('—');
  }

  void _goBack() {
    setState(() {
      if (_step == CompareStep.tribe) _step = CompareStep.aspects;
      if (_step == CompareStep.result) {
        _step = CompareStep.tribe;
        _otherTribeId = null;
        _otherTribeData = null;
      }
    });
  }

  Widget _nextButton() {
    switch (_step) {
      case CompareStep.aspects:
        return ElevatedButton(
          onPressed: _selected.isEmpty
              ? null
              : () => setState(() => _step = CompareStep.tribe),
          style: ElevatedButton.styleFrom(
            backgroundColor: _headerColor,
            foregroundColor: Colors.white,
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [Text('Next'), Icon(Icons.arrow_forward, size: 18)],
          ),
        );
      case CompareStep.tribe:
        return ElevatedButton(
          onPressed: _otherTribeId != null && !_loadingOther
              ? () => _loadOtherTribe(_otherTribeId!)
              : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: _headerColor,
            foregroundColor: Colors.white,
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [Text('Proceed'), Icon(Icons.arrow_forward, size: 18)],
          ),
        );
      case CompareStep.result:
        return ElevatedButton(
          onPressed: () => _handleOpenChange(false),
          style: ElevatedButton.styleFrom(
            backgroundColor: _headerColor,
            foregroundColor: Colors.white,
          ),
          child: const Text('Done'),
        );
    }
  }
}