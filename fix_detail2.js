const fs = require('fs');
let c = fs.readFileSync('c:/FlutterProjects/mindaknow/lib/pages/tribe_detail_screen.dart', 'utf8');

// Fix 1: Wrap _buildSection and other items inside SingleChildScrollView's Column children
// by adding proper commas and moving CompareDialog inside Stack.children

// The broken pattern (lines 305-555):
// Column children list doesn't have proper structure - _buildSection calls are at wrong indent
// SingleChildScrollView never properly closes
// CompareDialog is outside Stack.children

// Fix: Change structure so:
// - _buildSection calls have commas, inside Column.children
// - SingleChildScrollView's Column closes properly
// - SingleChildScrollView closes with ),  <- NEW
// - CompareDialog is added to Stack.children
// - Stack closes with ],\n    ),\n  );\n  } <- was });\n}\n}

const oldEnd = `          ),
            _buildSection(
              context,
              icon: Icons.map_rounded,
              title: 'Location map',
              accentColor: AppTheme.cerulean,
              child: AspectRatio(
                aspectRatio: 4 / 3,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    gradient: const LinearGradient(
                      colors: [Color(0xFFE8F3FB), Color(0xFFDDEEF8)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Icon(Icons.map_rounded, size: 36, color: AppTheme.cerulean),
                        SizedBox(height: 10),
                        Text('Map preview', style: TextStyle(color: AppTheme.foreground, fontWeight: FontWeight.bold)),
                        SizedBox(height: 4),
                        Text('Location data coming soon', style: TextStyle(color: AppTheme.mutedForeground, fontSize: 12)),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),
            _buildSection(
              context,
              icon: Icons.language_rounded,
              title: 'Language',
              accentColor: isMoro ? AppTheme.jalapeno : AppTheme.lumadBright,
              child: Column(
                children: [
                  _buildFieldRow('Language Name', tribeData.language['name'] ?? 'Coming soon'),
                  const SizedBox(height: 14),
                  _buildFieldRow('Language Family', tribeData.language['family'] ?? 'Coming soon'),
                  const SizedBox(height: 14),
                  _buildFieldRow('Dialects / Variants', tribeData.language['dialects'] ?? 'Coming soon'),
                  const SizedBox(height: 14),
                  _buildFieldRow('Writing System', tribeData.language['writingSystem'] ?? 'Coming soon'),
                ],
              ),
            ),
            const SizedBox(height: 20),
            if (phrases.isNotEmpty)
              _buildSection(
                context,
                icon: Icons.volume_up_rounded,
                title: 'Greetings & Introduction',
                accentColor: AppTheme.gold,
                child: Column(
                  children: phrases
                      .map(
                        (phrase) => Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18),
                            color: AppTheme.cardBackground,
                            border: Border.all(color: AppTheme.border, width: 1.5),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          margin: const EdgeInsets.only(bottom: 12),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  phrase,
                                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w700),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                tribeData.greetings[phrase] ?? '',
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                      color: AppTheme.mutedForeground,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
            const SizedBox(height: 20),

            // Cuisine - Modern ItemCard
            _buildSection(
              context,
              icon: Icons.restaurant,
              title: 'Cuisine',
              accentColor: AppTheme.gold,
              child: tribeData.cuisine.isNotEmpty
                  ? Column(
                      children: [
                        ...tribeData.cuisine.map((dish) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: SizedBox(
                            width: double.infinity,
                            child: ItemCard(
                              name: dish['name'] ?? '',
                              description: dish['description'] ?? '',
                          chips: [
                            if (dish['type'] != null && dish['type'].toString().isNotEmpty) {'label': dish['type'], 'tone': 'gold'},
                            if (dish['preparation'] != null && dish['preparation'].toString().isNotEmpty) {'label': dish['preparation'], 'tone': 'muted'},
                          ],
                            ),
                          ),
                        )),
                      ],
                    )
                  : EmptyHint(),
            ),
            const SizedBox(height: 20),

            // Literature - Modern ItemCard
            _buildSection(
              context,
              icon: Icons.menu_book,
              title: 'Literature',
              accentColor: AppTheme.jalapeno,
              child: tribeData.literature.isNotEmpty
                  ? Column(
                      children: [
                        ...tribeData.literature.map((item) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: SizedBox(
                            width: double.infinity,
                            child: ItemCard(
                              name: item['name'] ?? '',
                              description: item['description'] ?? '',
                              chips: item['type'] != null ? [{'label': item['type'], 'tone': 'jalapeno'}] : [],
                            ),
                          ),
                        )),
                      ],
                    )
                  : EmptyHint(),
            ),
            const SizedBox(height: 20),

            // Textile - Modern ItemCard
            _buildSection(
              context,
              icon: Icons.straighten,
              title: 'Textile',
              accentColor: AppTheme.primary,
              child: tribeData.textiles.isNotEmpty
                  ? Column(
                      children: [
                        ...tribeData.textiles.map((item) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: SizedBox(
                            width: double.infinity,
                            child: ItemCard(
                              name: item['name'] ?? '',
                              description: item['description'] ?? '',
                              chips: item['category'] != null ? [{'label': item['category'], 'tone': 'primary'}] : [],
                            ),
                          ),
                        )),
                      ],
                    )
                  : EmptyHint(),
            ),
            const SizedBox(height: 20),

            // Dance - Modern ItemCard
            _buildSection(
              context,
              icon: Icons.local_fire_department,
              title: 'Dance',
              accentColor: AppTheme.cerulean,
              child: tribeData.dances.isNotEmpty
                  ? Column(
                      children: tribeData.dances
                          .map(
                            (item) => Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: SizedBox(
                                width: double.infinity,
                                child: ItemCard(
                                  name: item['name'] ?? '',
                                  description: item['description'] ?? '',
                                  chips: [
                                    if (item['function'] != null)
                                      {'label': item['function'], 'tone': 'cerulean'},
                                    if (item['music'] != null)
                                      {'label': item['music'], 'tone': 'muted'},
                                  ],
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    )
                  : EmptyHint(),
            ),
            const SizedBox(height: 20),

            // Visual arts - Modern ItemCard
            _buildSection(
              context,
              icon: Icons.palette,
              title: 'Visual arts',
              accentColor: isMoro ? AppTheme.jalapeno : AppTheme.lumadBright,
              child: tribeData.visualArts.isNotEmpty
                  ? Column(
                      children: tribeData.visualArts
                          .map(
                            (item) => Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: SizedBox(
                                width: double.infinity,
                                child: ItemCard(
                                  name: item['name'] ?? '',
                                  description: item['description'] ?? '',
                                  chips: item['artForm'] != null
                                      ? [
                                          {'label': item['artForm'], 'tone': 'lumadBright'}
                                        ]
                                      : [],
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    )
                  : EmptyHint(),
            ),
            const SizedBox(height: 24),
              ],
            ),
          ),
          CompareDialog(
            open: _compareOpen,
            onOpenChange: (v) => setState(() => _compareOpen = v),
            baseTribe: tribeData,
          ),
        ],
      ),
    );
  }
}

  Widget _buildSection(`;

const newEnd = `          ),
            _buildSection(
              context,
              icon: Icons.map_rounded,
              title: 'Location map',
              accentColor: AppTheme.cerulean,
              child: AspectRatio(
                aspectRatio: 4 / 3,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    gradient: const LinearGradient(
                      colors: [Color(0xFFE8F3FB), Color(0xFFDDEEF8)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Icon(Icons.map_rounded, size: 36, color: AppTheme.cerulean),
                        SizedBox(height: 10),
                        Text('Map preview', style: TextStyle(color: AppTheme.foreground, fontWeight: FontWeight.bold)),
                        SizedBox(height: 4),
                        Text('Location data coming soon', style: TextStyle(color: AppTheme.mutedForeground, fontSize: 12)),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            _buildSection(
              context,
              icon: Icons.language_rounded,
              title: 'Language',
              accentColor: isMoro ? AppTheme.jalapeno : AppTheme.lumadBright,
              child: Column(
                children: [
                  _buildFieldRow('Language Name', tribeData.language['name'] ?? 'Coming soon'),
                  const SizedBox(height: 14),
                  _buildFieldRow('Language Family', tribeData.language['family'] ?? 'Coming soon'),
                  const SizedBox(height: 14),
                  _buildFieldRow('Dialects / Variants', tribeData.language['dialects'] ?? 'Coming soon'),
                  const SizedBox(height: 14),
                  _buildFieldRow('Writing System', tribeData.language['writingSystem'] ?? 'Coming soon'),
                ],
              ),
            ),
            const SizedBox(height: 20),
            if (phrases.isNotEmpty)
              _buildSection(
                context,
                icon: Icons.volume_up_rounded,
                title: 'Greetings & Introduction',
                accentColor: AppTheme.gold,
                child: Column(
                  children: phrases
                      .map(
                        (phrase) => Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18),
                            color: AppTheme.cardBackground,
                            border: Border.all(color: AppTheme.border, width: 1.5),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          margin: const EdgeInsets.only(bottom: 12),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  phrase,
                                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w700),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                tribeData.greetings[phrase] ?? '',
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                      color: AppTheme.mutedForeground,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
            const SizedBox(height: 20),

            // Cuisine - Modern ItemCard
            _buildSection(
              context,
              icon: Icons.restaurant,
              title: 'Cuisine',
              accentColor: AppTheme.gold,
              child: tribeData.cuisine.isNotEmpty
                  ? Column(
                      children: [
                        ...tribeData.cuisine.map((dish) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: SizedBox(
                            width: double.infinity,
                            child: ItemCard(
                              name: dish['name'] ?? '',
                              description: dish['description'] ?? '',
                              chips: [
                                if (dish['type'] != null && dish['type'].toString().isNotEmpty) {'label': dish['type'], 'tone': 'gold'},
                                if (dish['preparation'] != null && dish['preparation'].toString().isNotEmpty) {'label': dish['preparation'], 'tone': 'muted'},
                              ],
                            ),
                          ),
                        )),
                      ],
                    )
                  : EmptyHint(),
            ),
            const SizedBox(height: 20),

            // Literature - Modern ItemCard
            _buildSection(
              context,
              icon: Icons.menu_book,
              title: 'Literature',
              accentColor: AppTheme.jalapeno,
              child: tribeData.literature.isNotEmpty
                  ? Column(
                      children: [
                        ...tribeData.literature.map((item) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: SizedBox(
                            width: double.infinity,
                            child: ItemCard(
                              name: item['name'] ?? '',
                              description: item['description'] ?? '',
                              chips: item['type'] != null ? [{'label': item['type'], 'tone': 'jalapeno'}] : [],
                            ),
                          ),
                        )),
                      ],
                    )
                  : EmptyHint(),
            ),
            const SizedBox(height: 20),

            // Textile - Modern ItemCard
            _buildSection(
              context,
              icon: Icons.straighten,
              title: 'Textile',
              accentColor: AppTheme.primary,
              child: tribeData.textiles.isNotEmpty
                  ? Column(
                      children: [
                        ...tribeData.textiles.map((item) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: SizedBox(
                            width: double.infinity,
                            child: ItemCard(
                              name: item['name'] ?? '',
                              description: item['description'] ?? '',
                              chips: item['category'] != null ? [{'label': item['category'], 'tone': 'primary'}] : [],
                            ),
                          ),
                        )),
                      ],
                    )
                  : EmptyHint(),
            ),
            const SizedBox(height: 20),

            // Dance - Modern ItemCard
            _buildSection(
              context,
              icon: Icons.local_fire_department,
              title: 'Dance',
              accentColor: AppTheme.cerulean,
              child: tribeData.dances.isNotEmpty
                  ? Column(
                      children: tribeData.dances
                          .map(
                            (item) => Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: SizedBox(
                                width: double.infinity,
                                child: ItemCard(
                                  name: item['name'] ?? '',
                                  description: item['description'] ?? '',
                                  chips: [
                                    if (item['function'] != null)
                                      {'label': item['function'], 'tone': 'cerulean'},
                                    if (item['music'] != null)
                                      {'label': item['music'], 'tone': 'muted'},
                                  ],
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    )
                  : EmptyHint(),
            ),
            const SizedBox(height: 20),

            // Visual arts - Modern ItemCard
            _buildSection(
              context,
              icon: Icons.palette,
              title: 'Visual arts',
              accentColor: isMoro ? AppTheme.jalapeno : AppTheme.lumadBright,
              child: tribeData.visualArts.isNotEmpty
                  ? Column(
                      children: tribeData.visualArts
                          .map(
                            (item) => Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: SizedBox(
                                width: double.infinity,
                                child: ItemCard(
                                  name: item['name'] ?? '',
                                  description: item['description'] ?? '',
                                  chips: item['artForm'] != null
                                      ? [
                                          {'label': item['artForm'], 'tone': 'lumadBright'}
                                        ]
                                      : [],
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    )
                  : EmptyHint(),
            ),
            const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
            CompareDialog(
              open: _compareOpen,
              onOpenChange: (v) => setState(() => _compareOpen = v),
              baseTribe: tribeData,
            ),
          ],
        ),
      ),
    );
  }
}

  Widget _buildSection(`;

if (c.includes(oldEnd)) {
  c = c.replace(oldEnd, newEnd, 1);
  fs.writeFileSync('c:/FlutterProjects/mindaknow/lib/pages/tribe_detail_screen.dart', c);
  console.log('Fixed!');
} else {
  console.log('Pattern not found - dumping context around _buildSection');
  const idx = c.indexOf('          ),\n            _buildSection(');
  if (idx === -1) {
    const idx2 = c.indexOf('_buildSection(\n              context,');
    console.log('Found at:', idx2);
    if (idx2 !== -1) console.log(c.slice(Math.max(0, idx2-200), idx2 + 400));
  } else {
    console.log('Found at:', idx);
    console.log(c.slice(idx, idx + 400));
  }
}