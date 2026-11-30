# S3 Desktop · macOS Intel

[简体中文](README.md)

A desktop client for S3 that uses your local AWS CLI. Browse, drag in uploads, download batches, preview media, copy, move, rename, and generate CloudFront signed URLs.

## Download and use

Download the macOS ZIP from the [latest release](https://github.com/Aban-gh/s3-desktop-mac-intel/releases/latest) and move S3 Desktop.app into Applications. This build is for Intel (x86_64). If AWS CLI is missing, open the official macOS installer from the app, install it, then click Check again.

Releases from v1.5.1 use ad hoc signing. Developer ID signing and Apple notarization are pending. If macOS blocks an app you trust, see [Apple’s instructions for opening an individual app](https://support.apple.com/en-us/102445).

Verify your AWS credentials and enter a bucket name. Remembering credentials writes them to the standard AWS credentials file and remembers the last successfully opened bucket. The CloudFront public key ID and PEM are needed only for signing.

- [Download this platform’s release](https://github.com/Aban-gh/s3-desktop-mac-intel/releases)
- [AWS CLI commands for this platform](docs/AWS-CLI.en.md)

## Platform repositories

- [Windows x64](https://github.com/Aban-gh/s3-desktop-windows/blob/main/README.en.md) · [Releases](https://github.com/Aban-gh/s3-desktop-windows/releases)
- [macOS Apple Silicon (arm64)](https://github.com/Aban-gh/s3-desktop-mac-arm64/blob/main/README.en.md) · [Releases](https://github.com/Aban-gh/s3-desktop-mac-arm64/releases)
- [macOS Intel](https://github.com/Aban-gh/s3-desktop-mac-intel/blob/main/README.en.md) · [Releases](https://github.com/Aban-gh/s3-desktop-mac-intel/releases)

## Develop and customize

Use Node.js 22 or later. The license allows noncommercial changes and redistribution. Third-party components retain their own licenses.

```sh
npm ci
npm start
npm run build:mac:intel
```

Developer [GuiHui Wu (Aban-gh)](https://github.com/Aban-gh). [Noncommercial license](LICENSE) · [Copyright notices](NOTICE)
