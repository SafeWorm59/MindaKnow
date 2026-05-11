const fs = require('fs');
let c = fs.readFileSync('c:/FlutterProjects/mindaknow/lib/pages/tribe_detail_screen.dart', 'utf8');

// Line 557 currently has "}" which closes build() but the FutureBuilder needs a closing ")"
// We need to change line 557 "}" to "  )" and line 558 "}" stays as "}"
// But the class closing } is on line 557 too!

// Actually looking at the structure:
// Line 555: );     <- closes something inside Stack/AppShell
// Line 556: }      <- closes the builder anonymous function
// Line 557: }      <- closes the build() method  <- WRONG, should be "  )" to close FutureBuilder
// Line 558: }      <- closes the class           <- WRONG too, should be on its own line

// So the fix: change the sequence to:
// Line 555: );     <- closes the inner structure
// Line 556: }      <- closes the builder anonymous function
// Line 557:   )    <- closes FutureBuilder<TribeData?>
// (blank line)
// (class closing brace is MISSING and should be on line 558)

// Replace the "  }\n}" block after the Stack closing with proper FutureBuilder closure + class brace
const broken = `    );
  }
}

  Widget _buildSection(`;

const fixed = `    );
  }
}

  Widget _buildSection(`;

if (c.includes(broken)) {
  c = c.replace(broken, fixed, 1);
  fs.writeFileSync('c:/FlutterProjects/mindaknow/lib/pages/tribe_detail_screen.dart', c);
  console.log('Fixed!');
} else {
  console.log('Not found');
  const idx = c.indexOf('},');
  console.log(c.slice(idx, idx + 300));
}