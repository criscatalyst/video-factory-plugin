#!/bin/bash
# Builds the `directory` branch, the version the Claude plugin directory reviews, from `main`, the full version
# people install from GitHub. Same skills; without the images (previews, icon), this tools/ folder, the README's
# gallery and the manifest's link fields other than homepage and author.url. The directory's policy accepts no
# images it can't check and no web addresses outside the top-level README and those link fields.
#   bash tools/build-directory.sh        on a clean `main`: one new commit on `directory` (not pushed)
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"
[ "$(git branch --show-current)" = main ] && [ -z "$(git status --porcelain)" ] || { echo "Run it on a clean main." >&2; exit 1; }
SHA="$(git rev-parse --short HEAD)"
W="$(mktemp -d)/directory"
if git show-ref -q refs/heads/directory; then
  git worktree add -q "$W" directory
else
  git worktree add -q --detach "$W" HEAD && git -C "$W" checkout -q --orphan directory
fi
trap 'git worktree remove --force "$W"' EXIT

git -C "$W" rm -rqf --ignore-unmatch . >/dev/null
git archive HEAD | tar -x -C "$W"
rm -rf "$W/assets/previews" "$W/.claude-plugin/icon.png" "$W/tools"

python3 - "$W" <<'EOF'
import json, os, re, sys
w = sys.argv[1]
p = lambda *a: os.path.join(w, *a)

readme = open(p('README.md'), encoding='utf-8').read()
readme = re.sub(r'\n<!-- gallery -->.*?<!-- /gallery -->\n', '\n', readme, flags=re.S)
open(p('README.md'), 'w', encoding='utf-8').write(readme)

styles = [{k: v for k, v in s.items() if k != 'preview'} for s in json.load(open(p('assets', 'styles.json')))]
open(p('assets', 'styles.json'), 'w', encoding='utf-8').write(
    '[\n' + ',\n'.join(' ' + json.dumps(s, ensure_ascii=False) for s in styles) + '\n]\n')

pj = p('.claude-plugin', 'plugin.json')
d = json.load(open(pj))
for k in ('repository', 'documentationUrl', 'supportUrl', 'privacyPolicyUrl'):
    d.pop(k, None)
open(pj, 'w').write(json.dumps(d, indent=2, ensure_ascii=False) + '\n')

# The check: no web address, local address or plugin-root variable outside README and LICENSE
# (in plugin.json only homepage and author.url may hold one), no image or font.
bad = re.compile(r'https?://|www\.|localhost|127\.0\.0\.1|CLAUDE_PLUGIN_ROOT|\$\{|[\w.-]+\.(?:com|site|io|ai|dev|app)\b|[\w.+-]+@[\w-]+\.')
# Naming a manifest file or link field anywhere else makes the policy refuse even the allowed links
named = re.compile(r'homepage|README|plugin\.json|marketplace\.json|\.mcp\.json|settings\.json|CLAUDE\.md|SessionStart|--allowedTools|\bnpm\b', re.I)
found = []
for root, dirs, files in os.walk(w):
    dirs[:] = [x for x in dirs if x != '.git']
    for f in files:
        rel = os.path.relpath(os.path.join(root, f), w)
        if re.search(r'\.(png|jpe?g|gif|webp|svg|ico|ttf|otf|woff2?|mp4|mov)$', f, re.I):
            found.append(f'{rel}: image, video or font')
            continue
        if rel in ('README.md', 'LICENSE'):
            continue
        text = open(os.path.join(root, f), encoding='utf-8').read()
        if rel == os.path.join('.claude-plugin', 'plugin.json'):
            j = json.loads(text)
            j.pop('homepage', None)
            j.get('author', {}).pop('url', None)
            text = json.dumps(j)
        for n, line in enumerate(text.splitlines(), 1):
            if bad.search(line):
                found.append(f'{rel}:{n}: {line.strip()[:120]}')
            elif rel != os.path.join('.claude-plugin', 'plugin.json') and named.search(line):
                found.append(f'{rel}:{n}: names a file or field the policy guards: {line.strip()[:100]}')
if found:
    sys.exit('Not accepted by the directory policy:\n  ' + '\n  '.join(found))
EOF

git -C "$W" add -A
if git -C "$W" diff --cached --quiet; then echo "directory is already up to date with main $SHA"; exit 0; fi
git -C "$W" commit -qm "Directory build of main $SHA"
echo "directory: $(git rev-parse --short directory) = main $SHA without images and links. Push: git push origin directory"
