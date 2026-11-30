# S3 Desktop v1.5.1 · macOS Intel

- 修复 macOS 应用包签名不完整的问题。主程序、辅助程序和框架均采用临时签名，并在打包和解压后通过 macOS 签名验证。
- Apple Developer ID 签名和公证尚未完成，首次打开时系统仍可能提示。
- Fixed incomplete macOS bundle signing. The app and nested code are ad hoc signed and verified on macOS before and after ZIP packaging.
- Developer ID signing and Apple notarization are pending. macOS may still show a warning on first launch.

Download `S3-Desktop-1.5.1-macOS-x64.zip`.
