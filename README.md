# Theegget Creations APT repository

1. Install prerequisites: `sudo apt install dpkg-dev apt-utils gnupg git wget`.
2. Create a signing key locally: `gpg --full-generate-key`. Find its fingerprint with `gpg --list-secret-keys --keyid-format long`.
3. Copy the compiled AMD64 and ARM64 .deb files into this folder. Verify package name with `dpkg-deb -f filename.deb Package` (expected: tcd).
4. Run `bash publish.sh YOUR_GPG_KEY_FINGERPRINT`.
5. Upload the folder contents to a public GitHub repository named APT. Enable GitHub Pages from main / (root). Publish the signing key fingerprint through an independently trusted official TC channel.
6. On a client, run `bash register.sh` from a trusted copy of this script, verify the displayed fingerprint, then `sudo apt install tcd`.

For updates, replace or add packages, rerun publish.sh with the same key, and commit and push. Never upload your private signing key. GitHub limits ordinary Git files to 100 MiB. Only publish packages intended for public distribution.
