const fs = require('fs');
const lines = fs.readFileSync('c:/FlutterProjects/mindaknow/lib/pages/tribe_detail_screen.dart', 'utf8').split('\n');
// Show all lines from 173 onwards with indentation
for (let i = 172; i < 560; i++) {
  const l = lines[i];
  const indent = l.search(/\S/);
  console.log((i+1)+'['+String(indent).padStart(2)+']: '+l);
  // Stop at build closing
  if (i >= 555) break;
}