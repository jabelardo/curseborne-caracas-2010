#!/usr/bin/env python3
"""Publish build/site/ on GitHub Pages: commit it to the gh-pages branch and push that branch.

    python3 tools/build.py && python3 tools/website.py && python3 tools/publish_site.py

GitHub Pages serves the gh-pages branch (Settings → Pages: "Deploy from a branch", gh-pages, / (root)). The branch
holds only the generated site, one commit per publication, with the main commit it was built from in the message.
The workflow «Publish the website» (.github/workflows/site.yml) runs the same three steps on GitHub, from main: the
site needs neither the kit nor sources/ (the proof gives it the same place data). Work in a temporary git worktree,
so the main checkout is never touched.
"""
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SITE = ROOT / 'build' / 'site'
BRANCH = 'gh-pages'


def git(*args, cwd=ROOT, check=True):
    return subprocess.run(['git', *args], cwd=cwd, check=check, capture_output=True, text=True).stdout.strip()


def main():
    if not (SITE / 'index.html').exists():
        sys.exit('build/site/ is missing: run tools/website.py first')
    if git('status', '--porcelain', '--', 'book', 'site', 'tools'):
        print('AVISO: book/, site/ or tools/ have uncommitted changes; the site may not match a commit',
              file=sys.stderr)
    source = git('rev-parse', '--short', 'HEAD')
    remote = subprocess.run(['git', 'ls-remote', '--exit-code', '--heads', 'origin', BRANCH], cwd=ROOT,
                            capture_output=True, text=True).returncode == 0
    with tempfile.TemporaryDirectory() as tmp:
        work = Path(tmp) / 'pages'
        git('worktree', 'add', '--detach', str(work))
        try:
            if remote:
                git('fetch', '--quiet', 'origin', BRANCH)
                git('checkout', '--quiet', '-B', BRANCH, f'origin/{BRANCH}', cwd=work)
            else:
                git('checkout', '--quiet', '--orphan', BRANCH, cwd=work)
            for item in work.iterdir():
                if item.name != '.git':
                    shutil.rmtree(item) if item.is_dir() else item.unlink()
            shutil.copytree(SITE, work, dirs_exist_ok=True)
            (work / '.nojekyll').write_text('')   # serve the files as they are, without Jekyll
            git('add', '--all', cwd=work)
            if not git('status', '--porcelain', cwd=work):
                print('gh-pages already has this site: nothing to publish')
                return
            git('commit', '--quiet', '-m', f'Site built from {source}', cwd=work)
            git('push', '--quiet', 'origin', BRANCH, cwd=work)
            print(f'Pushed the site built from {source} to {BRANCH}')
        finally:
            git('worktree', 'remove', '--force', str(work), check=False)


if __name__ == '__main__':
    main()
