const fs = require('fs');
const buf = fs.readFileSync('c:/FlutterProjects/mindaknow/lib/pages/tribe_detail_screen.dart');
let c = '';
for (let i = 0; i < buf.length; i++) {
  if (buf[i] === 13 && buf[i + 1] === 10) { c += '\n'; i++; }
  else { c += String.fromCharCode(buf[i]); }
}
console.log('Lines:', c.split('\n').length);
console.log('Has compare_dialog:', c.includes('compare_dialog'));
console.log('Has _compareOpen:', c.includes('_compareOpen'));
console.log('Has compare_arrows:', c.includes('compare_arrows'));
console.log('Has child: Stack:', c.includes('child: Stack'));
console.log('Has CompareDialog:', c.includes('CompareDialog('));
console.log('Has ),\\n        );\\n      },\\n    );\\n  }\\n}':', c.includes('      },\n    );\n  }\n}'));
function count(c) {
  let p=0,b=0,s=0,str=false,sc='',pr='';
  for(let i=0;i<c.length;i++){
    const ch=c[i];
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
const r = count(c);
console.log('\nBrackets: parens='+r.p+' braces='+r.b+' brackets='+r.s);
if(r.p===0&&r.b===0&&r.s===0)console.log('ALL BALANCED!');