# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake xdg

DESCRIPTION="KeePassXC - KeePass Cross-platform Community Edition"
HOMEPAGE="https://keepassxc.org https://github.com/keepassxreboot/keepassxc"

# Qt6 experimental build based on upstream development branch
# This ebuild uses a snapshot of the Qt6 development work
# See: https://github.com/keepassxreboot/keepassxc/pull/11651

GIT_COMMIT="379be00127db60b1ddee9c67f4bfc49c15db8236"
PATCH_COMMIT="f93bfe5e036f9c0aafe78b08f189943ba31a9158"

SRC_URI="
    https://github.com/keepassxreboot/keepassxc/archive/${GIT_COMMIT}.tar.gz -> ${P}.tar.gz
    https://dev.gentoo.org/~tamiko/distfiles/${P}-qt6_patches-${PATCH_COMMIT}.patch.gz
"

S="${WORKDIR}/${PN}-${GIT_COMMIT}"

LICENSE="|| ( GPL-2 GPL-3 ) BSD LGPL-2.1 MIT LGPL-2 CC0-1.0 Apache-2.0 GPL-2+ BSD-2"
SLOT="0"
# Experimental Qt6 version - unkeyworded until stable
# KEYWORDS="~amd64 ~arm64 ~ppc64 ~riscv ~x86"

IUSE="X autotype browser doc keeshare +keyring +network +ssh-agent test yubikey"

RESTRICT="!test? ( test ) mirror"
REQUIRED_USE="
    autotype? ( X )
    yubikey? ( X )
"

# Qt6 dependencies
RDEPEND="
    app-crypt/argon2:=
    dev-libs/botan:3=
    dev-libs/libusb:1
    >=dev-libs/zxcvbn-c-2.6
    dev-qt/qtbase:6[network,sql,xml]
    dev-qt/qtsvg:6
    media-gfx/qrencode:=
    sys-apps/pcsc-lite
    sys-apps/keyutils
    sys-libs/readline:0=
    virtual/minizip:=
    virtual/zlib:=
    X? (
        dev-qt/qtbase:6[X,gui]
        x11-libs/libX11
        x11-libs/libXext
        x11-libs/libXi
        x11-libs/libXtst
    )
    autotype? (
        x11-libs/libX11
        x11-libs/libXtst
    )
    yubikey? (
        dev-libs/libusb:1
        sys-apps/pcsc-lite
    )
"
DEPEND="
    ${RDEPEND}
"
BDEPEND="
    dev-qt/qttools:6[linguist]
    doc? (
        dev-ruby/asciidoctor
    )
"

PATCHES=(
    "${WORKDIR}/${P}-qt6_patches-${PATCH_COMMIT}.patch"
    "${FILESDIR}/${PN}-2.8.0-cmake_minimum.patch"
    "${FILESDIR}/${PN}-2.7.10-tests.patch"
)

src_prepare() {
    # Set version file for development snapshots
    echo "${PV}" > .version || die "Failed to create version file"

    # Unbundle zxcvbn - use system library
    # See bug #958062
    rm -r ./src/thirdparty/zxcvbn || die "Failed to remove bundled zxcvbn"

    cmake_src_prepare
}

src_configure() {
    local mycmakeargs=(
        # Build options
        -DWITH_CCACHE=OFF
        -DWITH_GUI_TESTS=OFF
        -DWITH_PRECOMPILATION=ON

        # Features
        -DWITH_TESTS=$(usex test)
        -DWITH_XC_AUTOTYPE=$(usex autotype)
        -DWITH_XC_BROWSER=$(usex browser)
        -DWITH_XC_BROWSER_PASSKEYS=$(usex browser)
        -DWITH_XC_DOCS=$(usex doc)
        -DWITH_XC_FDOSECRETS=$(usex keyring)
        -DWITH_XC_KEESHARE=$(usex keeshare)
        -DWITH_XC_NETWORKING=$(usex network)
        -DWITH_XC_SSHAGENT=$(usex ssh-agent)
        -DWITH_XC_UPDATECHECK=OFF
        -DWITH_XC_X11=$(usex X)
        -DWITH_XC_YUBIKEY=$(usex yubikey)
    )

    cmake_src_configure
}

src_install() {
    cmake_src_install

    # Install documentation
    if use doc; then
        dodoc CHANGELOG.md README.md
    fi
}

pkg_postinst() {
    xdg_pkg_postinst

    elog "KeePassXC ${PV} has been installed with the following features:"
    elog "  - Qt6 support (experimental)"
    elog "  - Browser integration: $(usex browser enabled disabled)"
    elog "  - SSH agent: $(usex ssh-agent enabled disabled)"
    elog "  - Auto-Type: $(usex autotype enabled disabled)"
    elog "  - YubiKey: $(usex yubikey enabled disabled)"
    elog ""
    elog "Note: This is an experimental Qt6 build."
    elog "Please report issues at: https://github.com/keepassxreboot/keepassxc/issues"
}

pkg_postrm() {
    xdg_pkg_postrm
}
