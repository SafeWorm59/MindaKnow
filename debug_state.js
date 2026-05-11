const fs = require('fs');
const c = fs.readFileSync('c:/FlutterProjects/mindaknow/lib/pages/tribe_detail_screen.dart', 'utf8');
const lines = c.split('\n');
console.log('Lines:', lines.length);
console.log('Has Stack:', c.includes('child: Stack('));
console.log('Has CompareDialog:', c.includes('CompareDialog('));
console.log('Has compare_arrows:', c.includes('compare_arrows'));
console.log('Has _compareOpen:', c.includes('_compareOpen'));

// Show closing section
for(let i=530;i<560;i++) console.log((i+1)+': '+lines[i]);