#!/usr/bin/env bash
# Pre-deploy safety checks for the static portfolio.
# Fails the pipeline if personal phone numbers, secrets or unsafe patterns appear in the site.
set -euo pipefail

fail=0
SITE_FILES=$(git ls-files | grep -vE '^(scripts/check-site\.sh|\.github/)' || true)

echo "1) Checking for phone numbers..."
# Australian mobile/landline formats and generic long digit runs (e.g. 04xx xxx xxx, +61 4xx xxx xxx).
if echo "$SITE_FILES" | xargs -r grep -nEI '(\+?61[ -]?[2-478]([ -]?[0-9]){8})|(\b0[2-478]([ -]?[0-9]){8}\b)|(tel:)' ; then
  echo "::error::Possible phone number or tel: link found. Remove it before deploying."
  fail=1
fi

echo "2) Checking for secrets / keys..."
if echo "$SITE_FILES" | xargs -r grep -nEI '(AKIA[0-9A-Z]{16}|ghp_[A-Za-z0-9]{30,}|github_pat_[A-Za-z0-9_]{20,}|sk-[A-Za-z0-9]{20,}|-----BEGIN [A-Z ]*PRIVATE KEY-----|AccountKey=|SharedAccessKey=)'; then
  echo "::error::Possible secret found."
  fail=1
fi

echo "3) Checking for unsafe JS / inline handlers..."
if grep -nE '\b(eval|innerHTML|outerHTML|document\.write|insertAdjacentHTML)\b|new Function' assets/js/*.js; then
  echo "::error::Unsafe DOM/JS API used."
  fail=1
fi
if grep -nEi '\son[a-z]+=' index.html; then
  echo "::error::Inline event handler found (blocked by CSP)."
  fail=1
fi
if grep -nE '<script>|<style' index.html; then
  echo "::error::Inline script/style found (blocked by CSP)."
  fail=1
fi

echo "4) Checking external links use rel=noopener..."
if grep -nE 'target="_blank"' index.html | grep -v 'rel="noopener noreferrer"'; then
  echo "::error::target=_blank link without rel=\"noopener noreferrer\"."
  fail=1
fi

echo "5) Checking the CSP meta tag is present..."
grep -q 'http-equiv="Content-Security-Policy"' index.html || { echo "::error::CSP missing."; fail=1; }

if [ "$fail" -ne 0 ]; then
  echo "Checks failed."
  exit 1
fi
echo "All checks passed."
