const fs = require('fs');
const lines = fs.readFileSync('c:/FlutterProjects/mindaknow/lib/pages/tribe_detail_screen.dart', 'utf8').split('\n');

// Find line 175 (child: SingleChildScrollView) and track nesting from there
let depth = 0;
let inStr = false, strChar = '', prev = '';
let started = false;

for (let i = 0; i < lines.length; i++) {
  const l = lines[i];
  for (let j = 0; j < l.length; j++) {
    const ch = l[j];
    if (inStr === false) {
      if (ch === '"' || ch === "'") { inStr = true; strChar = ch; }
      else if (ch === '(') { depth++; }
      else if (ch === ')') { depth--; }
    } else {
      if (ch === strChar && prev !== '\\') inStr = false;
    }
    prev = ch;
  }

  // From line 175 onward, show lines with non-zero bracket changes
  if (i >= 174) {
    // Track paren changes
  }

  // Show all lines from 175 that contain bracket chars
  if (i >= 174 && (l.includes('(') || l.includes('[') || l.includes('{') || l.includes(')') || l.includes(']') || l.includes('}'))) {
    // Count brackets on this line
    let p=0,b2=0,s=0;
    for (let j=0;j<l.length;j++){
      const ch=l[j];
      if(inStr===false){
        if(ch==='"'||ch==="'"){inStr=true;strChar=ch;}
        else if(ch==='(')p++;
        else if(ch===')')p--;
        else if(ch==='[')s++;
        else if(ch===']')s--;
      }else{if(ch===strChar&&prev!=='\\')inStr=false;}
      prev=ch;
    }
    if(p!==0||s!==0){
      console.log((i+1)+'['+l.search(/\S/)+'] delta:(p='+p+',s='+s+') accum: depth='+depth+' |'+l.substring(0,70));
    }
  }
}
console.log('Final depth:', depth);