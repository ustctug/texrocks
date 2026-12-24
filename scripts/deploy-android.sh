#!/data/data/com.termux/files/usr/bin/env bash
set -e
PREFIX="${PREFIX:-/data/data/com.termux/files/usr}"
cd "$(dirname "$(dirname "$(readlink -f "$0")")")"

apt-get -y update
apt-get -y install pkg-config lua53 readline clang lux-cli jq \
  libandroid-complex-math \
  make texinfo bison flex \
  luarocks zip util-linux \
  rust curl xz-utils

# minijinja-lua needs nightly features and rust-src, which rustup can't provide here
export RUSTC_BOOTSTRAP=1
rust_version="$(rustc --version | cut -d' ' -f2)"
curl -fsSL "https://static.rust-lang.org/dist/rust-src-$rust_version.tar.xz" |
  tar -xJ -C "${TMPDIR:-$PREFIX/tmp}"
bash "${TMPDIR:-$PREFIX/tmp}/rust-src-$rust_version/install.sh" \
  --prefix="$PREFIX" --components=rust-src

export LD_PRELOAD=/data/data/com.termux/files/usr/lib/libtermux-exec-ld-preload.so

# luarocks treat android as linux, so we cannot use build.platforms
LDFLAGS=-landroid-complex-math luarocks --lua-version=5.3 build luahbtex
bash scripts/deploy-unix.sh
# https://github.com/luarocks/luarocks/issues/1951
rename linux android ./*.linux-*.rock
