#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
KEY=${1:?Usage: bash publish.sh YOUR_GPG_KEY_FINGERPRINT}
compgen -G '*.deb' >/dev/null || { echo 'Copy your .deb packages here first.'; exit 1; }
export LC_ALL=C
dpkg-scanpackages --multiversion . /dev/null > Packages
gzip -kf Packages
gpg --export "$KEY" > tc.gpg
test -s tc.gpg
rm -f Release InRelease Release.gpg
apt-ftparchive -o APT::FTPArchive::Release::Origin='Theegget Creations' -o APT::FTPArchive::Release::Label='TC APT' release . > Release
gpg --local-user "$KEY" --clearsign -o InRelease Release
gpg --local-user "$KEY" --armor --detach-sign -o Release.gpg Release
echo 'Repository generated. Commit and push the files to GitHub Pages.'
