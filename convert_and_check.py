import sys
sys.stdout.reconfigure(encoding='utf-8')

with open('c:/FlutterProjects/mindaknow/lib/pages/tribe_detail_screen.dart', 'rb') as f:
    raw = f.read()

has_crlf = b'\r\n' in raw
print('Has CRLF:', has_crlf)

# Count brackets in original
text = raw.decode('utf-8')
def count_brackets(t):
    p, b, s = 0, 0, 0
    in_str = False
    str_char = ''
    prev = ''
    for ch in t:
        if not in_str:
            if ch in ('"', "'"):
                in_str = True
                str_char = ch
            elif ch == '(':
                p += 1
            elif ch == ')':
                p -= 1
            elif ch == '{':
                b += 1
            elif ch == '}':
                b -= 1
            elif ch == '[':
                s += 1
            elif ch == ']':
                s -= 1
        else:
            if ch == str_char and prev != '\\':
                in_str = False
        prev = ch
    return p, b, s

p, b, s = count_brackets(text)
print(f'Original: parens={p}, braces={b}, brackets={s}')
print(f'Lines: {len(text.splitlines())}')