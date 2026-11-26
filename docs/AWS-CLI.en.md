# AWS CLI commands · macOS Intel

[简体中文](AWS-CLI.zh-CN.md) · [Project home](../README.en.md)

These commands are for macOS Intel. Replace the sample bucket, paths, and public key ID. Run each example separately. AWS credentials come from your CLI profile or your application session.

## Set up AWS CLI v2

[AWS official installation guide](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html)

Skip the first line if already installed. Both Mac architectures use the official macOS PKG and the same zsh / POSIX shell commands.

```sh
sh docs/install-aws-macos.sh
aws --version
aws configure --profile my-s3
export AWS_PROFILE='my-s3'
export HTTPS_PROXY='http://127.0.0.1:8801' # optional
```

## Browse, upload, and download

```sh
export S3_BUCKET='my-example-bucket'
sh docs/aws-macos.sh root
sh docs/aws-macos.sh list 'media/'
sh docs/aws-macos.sh tree 'media/'
sh docs/aws-macos.sh upload "$HOME/Desktop/example.zip" 'media/'
sh docs/aws-macos.sh download 'media/example.zip' "$HOME/Downloads/example.zip"
sh docs/aws-macos.sh download-tree 'media/' "$HOME/Downloads/media/"
```

## CloudFront signing (600 seconds)

```sh
sh docs/aws-macos.sh sign 'https://cdn.example.com/media/example.zip' \
  "$HOME/Desktop/cloudfront-private.pem" 'YOUR_PUBLIC_KEY_ID' 600
```

## Example direct AWS CLI calls

```sh
aws s3 cp "$HOME/Desktop/example.zip" 's3://my-example-bucket/media/'
aws s3 cp 's3://my-example-bucket/media/' "$HOME/Downloads/media/" --recursive
expires=$(( $(date -u +%s) + 600 ))
aws cloudfront sign --url 'https://cdn.example.com/media/example.zip' \
  --key-pair-id 'YOUR_PUBLIC_KEY_ID' --private-key "file://$HOME/Desktop/cloudfront-private.pem" \
  --date-less-than "$expires"
```

From Finder, set the proxy separately in the app’s settings if needed. Keep the private PEM file local.
