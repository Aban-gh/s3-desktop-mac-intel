#!/bin/sh
# Run each operation separately. This script uses no OS-specific CPU commands.
set -eu

usage() {
  printf '%s\n' 'Usage: sh docs/aws-macos.sh <operation> [arguments]' \
    '  root' '  list PREFIX' '  tree PREFIX' '  upload LOCAL_FILE [PREFIX]' \
    '  download KEY LOCAL_FILE' '  download-tree PREFIX LOCAL_DIRECTORY' \
    '  sign HTTPS_URL PEM_FILE PUBLIC_KEY_ID [SECONDS]' \
    '' 'Set S3_BUCKET for S3 operations. AWS_PROFILE and HTTPS_PROXY are optional.'
}

prefix_dir() {
  case "$1" in ''|*/) printf '%s' "$1";; *) printf '%s/' "$1";; esac
}

aws_path() {
  if command -v aws >/dev/null 2>&1; then command -v aws; return; fi
  for executable in /usr/local/bin/aws /opt/homebrew/bin/aws /usr/local/aws-cli/aws; do
    if [ -x "$executable" ]; then printf '%s\n' "$executable"; return; fi
  done
  printf '%s\n' 'AWS CLI v2 is required.' >&2
  return 1
}

action=${1:-help}
if [ "$action" = help ] || [ "$action" = --help ]; then usage; exit 0; fi
shift
aws=$(aws_path)
export AWS_PAGER=''

case "$action" in
  sign)
    [ "$#" -ge 3 ] && [ "$#" -le 4 ] || { usage >&2; exit 2; }
    seconds=${4:-600}
    case "$seconds" in
      0*|*[!0-9]*|'') printf '%s\n' 'SECONDS must be a positive integer.' >&2; exit 2;;
    esac
    case "$2" in /*) pem=$2;; *) pem=$PWD/$2;; esac
    expires=$(( $(date -u +%s) + seconds ))
    "$aws" cloudfront sign --url "$1" --private-key "file://$pem" \
      --key-pair-id "$3" --date-less-than "$expires"
    exit
    ;;
esac

: "${S3_BUCKET:?Set S3_BUCKET to the name of your bucket.}"
root="s3://$S3_BUCKET/"
case "$action:$#" in
  root:0) "$aws" s3 ls "$root";;
  list:1) "$aws" s3 ls "$root$(prefix_dir "$1")";;
  tree:1) "$aws" s3 ls "$root$(prefix_dir "$1")" --recursive --human-readable --summarize;;
  upload:1|upload:2) "$aws" s3 cp "$1" "$root$(prefix_dir "${2:-}")";;
  download:2) "$aws" s3 cp "$root$1" "$2";;
  download-tree:2) "$aws" s3 cp "$root$(prefix_dir "$1")" "$2" --recursive;;
  *) usage >&2; exit 2;;
esac
