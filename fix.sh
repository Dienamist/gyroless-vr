cd ~/gyroless-vr || exit 1
gh auth setup-git
git config --global user.name "Syed Sibtain Haider Gardezi"
git add -A; git commit -qm "Gyroless VR" 2>/dev/null
U=$(gh api user -q .login)
gh repo view "$U/gyroless-vr" >/dev/null 2>&1 || gh repo create gyroless-vr --public
git remote get-url origin >/dev/null 2>&1 || git remote add origin "https://github.com/$U/gyroless-vr.git"
git push -u origin main
gh api -X POST "repos/$U/gyroless-vr/pages" -f "source[branch]=main" -f "source[path]=/" >/dev/null 2>&1 && echo "Pages switched on" || echo "Pages was already on"
echo "Waiting 90s for the build..."; sleep 90
echo "== files on GitHub:";  gh api "repos/$U/gyroless-vr/contents" -q '.[].name'
echo "== pages:";            gh api "repos/$U/gyroless-vr/pages" -q '.status + "  " + .html_url'
echo "== last build:";       gh api "repos/$U/gyroless-vr/pages/builds/latest" -q '.status + "  " + (.error.message // "no error")'
