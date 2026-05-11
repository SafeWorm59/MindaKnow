const fs = require('fs');
let c = fs.readFileSync('c:/FlutterProjects/mindaknow/lib/pages/tribe_detail_screen.dart', 'utf8');
console.log('Original lines:', c.split('\n').length);

function count(text) {
  let p=0,b=0,s=0,str=false,sc='',pr='';
  for(let i=0;i<text.length;i++){
    const ch=text[i];
    if(!str){
      if(ch==='"'||ch==="'"){str=true;sc=ch;}
      else if(ch==='(')p++;
      else if(ch===')')p--;
      else if(ch==='{')b++;
      else if(ch==='}')b--;
      else if(ch==='[')s++;
      else if(ch===']')s--;
    }else{if(ch===sc&&pr!=='\\')str=false;}
    pr=ch;
  }
  return {p,b,s};
}

// Fix 1: Add import
c = c.replace(
  "import 'widgets/empty_hint.dart';\n",
  "import 'widgets/empty_hint.dart';\nimport 'widgets/compare_dialog.dart';\n"
);
console.log('Fix 1 done');

// Fix 2: Add state variable
c = c.replace(
  'bool _isFavorite = false;\n  late AnimationController',
  'bool _isFavorite = false;\n  bool _compareOpen = false;\n  late AnimationController'
);
console.log('Fix 2 done');

// Fix 3: Add Compare button
c = c.replace(
  /(\),\n                      InkWell\(\n                        onTap: _toggleFavorite,\n                        borderRadius: BorderRadius\.circular\(20\),\n                        child: Container\(\n                          padding: const EdgeInsets\.all\(10\),\n                          decoration: BoxDecoration\(\n                            color: Colors\.white\.withOpacity\(0\.18\),\n                            shape: BoxShape\.circle,\n                          \),\n                          child: Icon\(\n                            _isFavorite \? Icons\.favorite : Icons\.favorite_border,\n                            color: _isFavorite \? AppTheme\.gold : Colors\.white,\n                            size: 24,\n                          \),\n                        \),\n                      \),)/,
  `),\n                      InkWell(\n                        onTap: () => setState(() => _compareOpen = true),\n                        borderRadius: BorderRadius.circular(14),\n                        child: Container(\n                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),\n                          decoration: BoxDecoration(\n                            color: Colors.white.withOpacity(0.18),\n                            borderRadius: BorderRadius.circular(14),\n                          ),\n                          child: Row(\n                            mainAxisSize: MainAxisSize.min,\n                            children: const [\n                              Icon(Icons.compare_arrows, color: Colors.white, size: 18),\n                              SizedBox(width: 6),\n                              Text(\n                                'Compare',\n                                style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w800),\n                              ),\n                            ],\n                          ),\n                        ),\n                      ),\n                      const SizedBox(width: 8),\n                      InkWell(\n                        onTap: _toggleFavorite,\n                        borderRadius: BorderRadius.circular(20),\n                        child: Container(\n                          padding: const EdgeInsets.all(10),\n                          decoration: BoxDecoration(\n                            color: Colors.white.withOpacity(0.18),\n                            shape: BoxShape.circle,\n                          ),\n                          child: Icon(\n                            _isFavorite ? Icons.favorite : Icons.favorite_border,\n                            color: _isFavorite ? AppTheme.gold : Colors.white,\n                            size: 24,\n                          ),\n                        ),\n                      ),`
);
console.log('Fix 3 done');

// Fix 4: Wrap in Stack - replace the exact text block
const stackOld = `showBack: true,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(`;
const stackNew = `showBack: true,
          child: Stack(
            children: [
              SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(`;
if (c.includes(stackOld)) {
  c = c.replace(stackOld, stackNew, 1);
  console.log('Fix 4 done');
} else {
  console.log('Fix 4 FAILED - searching...');
  const idx = c.indexOf('child: SingleChildScrollView');
  if (idx !== -1) console.log('Found at', idx, JSON.stringify(c.slice(idx, idx+200)));
}

// Fix 5: Fix closing - replace the exact ending block
const closeOld = `            const SizedBox(height: 24),
          ],
        ),
      ),
        );
      },
    );
  }

  Widget _buildSection(`;

const closeNew = `            const SizedBox(height: 24),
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

if (c.includes(closeOld)) {
  c = c.replace(closeOld, closeNew, 1);
  console.log('Fix 5 done');
} else {
  console.log('Fix 5 FAILED');
  const idx = c.indexOf('const SizedBox(height: 24),');
  if (idx !== -1) console.log('Found SizedBox at', idx, JSON.stringify(c.slice(idx, idx+300)));
}

console.log('\nTotal lines:', c.split('\n').length);
const r = count(c);
console.log('Result: parens='+r.p+' braces='+r.b+' brackets='+r.s);

if (r.p === 0 && r.b === 0 && r.s === 0) {
  console.log('\nAll balanced! Writing...');
  fs.writeFileSync('c:/FlutterProjects/mindaknow/lib/pages/tribe_detail_screen.dart', c);
  console.log('Written!');
} else {
  console.log('\nWARNING: Still unbalanced!');
}