"""Offline structure checks. Does not replace an ArkTS compiler or runtime tests."""
from pathlib import Path
import json,re
root=Path(__file__).resolve().parents[1]
main=root/'entry/src/main'
for f in root.rglob('*'):
    if f.suffix in ('.json','.json5'):
        json.loads(f.read_text(encoding='utf-8'))
ohpm=json.loads((root/'oh-package.json5').read_text(encoding='utf-8'))
hvigor=json.loads((root/'hvigor/hvigor-config.json5').read_text(encoding='utf-8'))
product=json.loads((root/'build-profile.json5').read_text(encoding='utf-8'))['app']['products'][0]
assert ohpm['modelVersion']==hvigor['modelVersion']=='26.0.0'
assert product['targetSdkVersion']=='26.0.0' and product['compatibleSdkVersion']=='6.0.0(20)'
print('PASS: OHPM and Hvigor modelVersion 26.0.0; target SDK 26.0.0; compatible SDK 6.0.0(20).')
routes=json.loads((main/'resources/base/profile/main_pages.json').read_text(encoding='utf-8'))['src']
assert len(routes)==len(set(routes))==17
for route in routes:
    f=main/'ets'/f'{route}.ets'
    assert f.is_file(),route
    s=f.read_text(encoding='utf-8')
    assert '@Entry' in s and '@Component' in s and 'build()' in s,route
for f in (main/'ets').rglob('*.ets'):
    s=f.read_text(encoding='utf-8')
    assert 'InputType.NumberDecimal' not in s, f
    if '@Component' in s:
        assert not re.search(r'(?m)^\s*(?:@State\s+|private\s+|@Prop\s+|@Link\s+)?id\s*:', s), f
        assert not re.search(r'\bthis\.id\b', s), f
    for target in re.findall(r"go\('([A-Za-z]+)'",s):
        assert 'pages/'+target in routes,(f,target)
    for relative in re.findall(r"from '(\.{1,2}/[^']+)'",s):
        assert (f.parent/(relative+'.ets')).is_file(),(f,relative)
    # Simple balanced delimiter check excluding strings and comments.
    clean=re.sub(r"'(?:\\.|[^'\\])*'|\"(?:\\.|[^\"\\])*\"|//[^\n]*|/\*[\s\S]*?\*/",'',s)
    stack=[]
    for c in clean:
        if c in '({[':stack.append(c)
        elif c in ')}]':
            assert stack and stack.pop()=={')':'(',']':'[','}':'{'}[c],f
    assert not stack,f
assert (root/'AppScope/resources/base/media/app_icon.png').is_file()
assert (main/'resources/base/media/app_icon.png').is_file()
print('PASS: JSON, 17 routes, local imports, literal navigation targets, basic delimiter balance, icon resources.')
print('NOT RUN: DevEco Studio / Hvigor / ArkTS compilation, HAP installation or device tests.')
