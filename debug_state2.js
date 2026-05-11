const fs = require('fs');
const lines = fs.readFileSync('c:/FlutterProjects/mindaknow/lib/pages/tribe_detail_screen.dart', 'utf8').split('\n');
console.log('Total lines:', lines.length);

// Find where CompareDialog was added and check bracket balance there
for(let i=0;i<lines.length;i++){
  const l = lines[i];
  if(l.includes('CompareDialog') || l.includes('Stack') || l.includes('SingleChildScrollView')){
    console.log((i+1)+': '+l);
  }
}

// Check closing section
for(let i=540;i<lines.length;i++){
  const l = lines[i];
  if(l.includes('CompareDialog')||l.includes('const SizedBox')||l.includes('Widget _buildSection')||l.includes('^')){
    console.log((i+1)+': '+l);
  }
}

// Try to find the problem - check the build method closing
// The build method should end with:
// return AppShell(
//   child: Stack(
//     children: [
//       SingleChildScrollView(...),
//       CompareDialog(...)
//     ],
//   ),  <- closes Stack
// ),    <- closes AppShell child
// );    <- closes return
// },    <- closes builder
// );    <- closes FutureBuilder
// }     <- closes build
// }     <- closes class

// Find where "Widget _buildSection" appears
const wi = lines.findIndex((l,i)=>i>400 && l.includes('Widget _buildSection'));
console.log('\n_buildSection at line', wi+1);

// Find closing of build method - count { and } from line 139 (build start)
let braceCount = 0, parenCount = 0, bracketCount = 0;
let inStr=false, strChar='', prev='';
let inBlockComment=false;
for(let i=139;i<wi;i++){
  const l = lines[i];
  for(let j=0;j<l.length;j++){
    const ch=l[j];
    if(inBlockComment){
      if(ch==='/'&&prev==='*')inBlockComment=false;
    }else if(!inStr){
      if(ch==='/'&&l[j+1]==='*'){inBlockComment=true;}
      else if(ch==='"'||ch==="'"){inStr=true;strChar=ch;}
      else if(ch==='(')parenCount++;
      else if(ch===')')parenCount--;
      else if(ch==='{')braceCount++;
      else if(ch==='}')braceCount--;
      else if(ch==='[')bracketCount++;
      else if(ch===']')bracketCount--;
    }else{
      if(ch===strChar&&prev!=='\\')inStr=false;
    }
    prev=ch;
  }
}
console.log('\nFrom build() start (line 140) to _buildSection (line', wi+1, '):');
console.log('braceCount:', braceCount, 'parenCount:', parenCount, 'bracketCount:', bracketCount);
console.log('(should all be 0 if balanced)');