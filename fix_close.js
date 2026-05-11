const fs = require('fs');
let c = fs.readFileSync('c:/FlutterProjects/mindaknow/lib/pages/tribe_detail_screen.dart', 'utf8');

// Current broken endings (lines 553-558):
//   ],            (line 553 - closes Stack children?)
//   ),            (line 554)
//   );            (line 555 - closes return statement)
//   }             (line 556 - closes build() with 2-space indent)
//   }             (line 557 - closes class - EXTRA!)
//
// Fix needed:
//   ],            (line 553 - stays)
//   ),            (line 554 - stays)
//   );            (line 555 - stays)
//   }             (line 556 - becomes "  }" to close builder)
//   )             (NEW - closes FutureBuilder)
// }              (NEW - closes class)

// Replace "    );\n  }\n}\n\n  Widget _buildSection" with proper closure
const broken = `    );
  }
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
  console.log('Fixed! The class now stays open for helper methods.');
} else {
  console.log('Pattern not found');
  const lines = c.split('\n');
  // Show lines around 553-560
  for (let i = 552; i < 560; i++) {
    console.log((i+1) + ': |' + lines[i]);
  }
}