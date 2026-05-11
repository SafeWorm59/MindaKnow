const fs = require('fs');
let c = fs.readFileSync('c:/FlutterProjects/mindaknow/lib/pages/tribe_detail_screen.dart', 'utf8');

// Convert CRLF to LF
c = c.replace(/\r\n/g, '\n');
console.log('Converted to LF. Lines:', c.split('\n').length);

// Now do all fixes with LF line endings

// Fix 1: Add import
c = c.replace(
  "import 'widgets/empty_hint.dart';\n",
  "import 'widgets/empty_hint.dart';\nimport 'widgets/compare_dialog.dart';\n"
);
console.log('1 done - import');

// Fix 2: Add state
c = c.replace(
  'bool _isFavorite = false;\n  late AnimationController',
  'bool _isFavorite = false;\n  bool _compareOpen = false;\n  late AnimationController'
);
console.log('2 done - state');

// Fix 3: Add Compare button
const oldInkWell = `                      InkWell(
                        onTap: _toggleFavorite,
                        borderRadius: BorderRadius.circular(20),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.18),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            _isFavorite ? Icons.favorite : Icons.favorite_border,
                            color: _isFavorite ? AppTheme.gold : Colors.white,
                            size: 24,
                          ),
                        ),
                      ),`;

const newButtons = `                      InkWell(
                        onTap: () => setState(() => _compareOpen = true),
                        borderRadius: BorderRadius.circular(14),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.18),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: const [
                              Icon(Icons.compare_arrows, color: Colors.white, size: 18),
                              SizedBox(width: 6),
                              Text(
                                'Compare',
                                style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w800),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      InkWell(
                        onTap: _toggleFavorite,
                        borderRadius: BorderRadius.circular(20),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.18),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            _isFavorite ? Icons.favorite : Icons.favorite_border,
                            color: _isFavorite ? AppTheme.gold : Colors.white,
                            size: 24,
                          ),
                        ),
                      ),`;

if (c.includes(oldInkWell)) {
  c = c.replace(oldInkWell, newButtons, 1);
  console.log('3 done - Compare button');
} else {
  console.log('3 FAILED');
  // Debug: show what's actually in the file around the InkWell
  const idx = c.indexOf('Icons.favorite_border');
  if (idx !== -1) {
    console.log(JSON.stringify(c.slice(idx - 100, idx + 200)));
  } else {
    console.log('Could not find InkWell text');
  }
}

// Fix 4: Wrap in Stack
const oldStack = `showBack: true,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(`;

const newStack = `showBack: true,
          child: Stack(
            children: [
              SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(`;

if (c.includes(oldStack)) {
  c = c.replace(oldStack, newStack, 1);
  console.log('4 done - Stack wrapper');
} else {
  console.log('4 FAILED');
  const idx = c.indexOf('child: SingleChildScrollView');
  console.log(JSON.stringify(c.slice(idx - 30, idx + 200)));
}

// Fix 5: Fix closing + add CompareDialog
const oldClose = `            const SizedBox(height: 24),
          ],
        ),
      ),
        );
      },
    );
  }

  Widget _buildSection(`;

const newClose = `            const SizedBox(height: 24),
            CompareDialog(
              open: _compareOpen,
              onOpenChange: (v) => setState(() => _compareOpen = v),
              baseTribe: tribeData,
            ),
          ],
        ),
      ),
        );
      },
    );
  }
}

  Widget _buildSection(`;

if (c.includes(oldClose)) {
  c = c.replace(oldClose, newClose, 1);
  console.log('5 done - closing + CompareDialog');
} else {
  console.log('5 FAILED');
  const idx = c.indexOf('const SizedBox(height: 24),');
  console.log(JSON.stringify(c.slice(idx, idx + 300)));
}

const r = count(c);
console.log('\nResult: parens='+r.p+' braces='+r.b+' brackets='+r.s);
console.log('Lines:', c.split('\n').length);

if (r.p === 0 && r.b === 0 && r.s === 0) {
  console.log('All balanced! Writing...');
  fs.writeFileSync('c:/FlutterProjects/mindaknow/lib/pages/tribe_detail_screen.dart', c);
  console.log('Written!');
} else {
  console.log('WARNING: unbalanced');
}

function count(text) {
  let p = 0, b = 0, s = 0, str = false, sc = '', pr = '';
  for (let i = 0; i < text.length; i++) {
    const ch = text[i];
    if (!str) {
      if (ch === '"' || ch === "'") { str = true; sc = ch; }
      else if (ch === '(') p++;
      else if (ch === ')') p--;
      else if (ch === '{') b++;
      else if (ch === '}') b--;
      else if (ch === '[') s++;
      else if (ch === ']') s--;
    } else {
      if (ch === sc && pr !== '\\') str = false;
    }
    pr = ch;
  }
  return {p, b, s};
}