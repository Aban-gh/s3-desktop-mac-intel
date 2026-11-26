#!/bin/sh
set -eu

case "$(uname -s)" in
  Darwin) ;;
  *) printf '%s\n' 'This installer is for macOS only.' >&2; exit 2 ;;
esac

package_dir=$(mktemp -d "${TMPDIR:-/tmp}/s3-desktop-aws-cli.XXXXXX")
trap 'rm -f "$package_dir/AWSCLIV2.pkg"; rmdir "$package_dir"' EXIT
package="$package_dir/AWSCLIV2.pkg"
curl --fail --show-error --location 'https://awscli.amazonaws.com/AWSCLIV2.pkg' --output "$package"
/usr/sbin/pkgutil --check-signature "$package"
printf '%s\n' 'Check that the package publisher is Amazon Web Services, Inc.'
printf '%s' 'Install AWS CLI v2 now? [y/N] '
read -r answer
case "$answer" in
  y|Y|yes|YES) sudo /usr/sbin/installer -pkg "$package" -target / ;;
  *) printf '%s\n' 'Cancelled.'; exit 0 ;;
esac
/usr/local/bin/aws --version
