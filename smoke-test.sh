#!/bin/sh
set -eu
site=$(mktemp -d)
trap 'rm -rf "$site"' EXIT
mkdir -p "$site/content/posts"
cat > "$site/hugo.toml" <<'EOF'
baseURL = "https://example.org/"
title = "Theme check"
theme = "blowfish"
[languages.en]
weight = 1
[languages.zh-cn]
weight = 2
EOF
for lang in en zh-cn; do
  printf '%s\n' '+++' 'title = "Bundle smoke test"' '+++' "Bundle smoke test in $lang." > "$site/content/posts/check.$lang.md"
done
hugo --source "$site" --themesDir /opt/hugo-themes --minify
grep -Fq 'Bundle smoke test in en.' "$site/public/posts/check/index.html"
grep -Fq 'Bundle smoke test in zh-cn.' "$site/public/zh-cn/posts/check/index.html"
