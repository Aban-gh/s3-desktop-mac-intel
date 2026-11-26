# AWS CLI 命令 · macOS Intel

[English](AWS-CLI.en.md) · [项目首页](../README.md)

这些命令面向 macOS Intel。将示例桶名、文件路径和公钥 ID 换成自己的配置。各示例按需运行。凭证由 AWS CLI Profile 或应用会话提供。

## 准备 AWS CLI v2

[AWS 官方安装指南](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html)

如果 CLI 已安装，跳过第一行。两种 Mac 芯片都使用官方 macOS PKG 和同一套 zsh / POSIX shell 命令。

```sh
sh docs/install-aws-macos.sh
aws --version
aws configure --profile my-s3
export AWS_PROFILE='my-s3'
export HTTPS_PROXY='http://127.0.0.1:8801' # optional
```

## 浏览、上传和下载

```sh
export S3_BUCKET='my-example-bucket'
sh docs/aws-macos.sh root
sh docs/aws-macos.sh list 'media/'
sh docs/aws-macos.sh tree 'media/'
sh docs/aws-macos.sh upload "$HOME/Desktop/example.zip" 'media/'
sh docs/aws-macos.sh download 'media/example.zip' "$HOME/Downloads/example.zip"
sh docs/aws-macos.sh download-tree 'media/' "$HOME/Downloads/media/"
```

## CloudFront 签名（600 秒）

```sh
sh docs/aws-macos.sh sign 'https://cdn.example.com/media/example.zip' \
  "$HOME/Desktop/cloudfront-private.pem" 'YOUR_PUBLIC_KEY_ID' 600
```

## 直接调用 AWS CLI 的示例

```sh
aws s3 cp "$HOME/Desktop/example.zip" 's3://my-example-bucket/media/'
aws s3 cp 's3://my-example-bucket/media/' "$HOME/Downloads/media/" --recursive
expires=$(( $(date -u +%s) + 600 ))
aws cloudfront sign --url 'https://cdn.example.com/media/example.zip' \
  --key-pair-id 'YOUR_PUBLIC_KEY_ID' --private-key "file://$HOME/Desktop/cloudfront-private.pem" \
  --date-less-than "$expires"
```

从 Finder 启动应用时，如需代理，请在应用设置中单独填写。私钥 PEM 只保留在本机。
