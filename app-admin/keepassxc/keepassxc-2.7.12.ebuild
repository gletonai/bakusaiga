# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake xdg

DESCRIPTION="KeePassXC - KeePass Cross-platform Community Edition"
HOMEPAGE="https://keepassxc.org https://github.com/keepassxreboot/keepassxc"

if [[ "${PV}" == *_beta* ]] ; then
    SRC_URI="https://github.com/keepassxreboot/${PN}/archive/${PV/_/-}.tar.gz -> ${P}.gh.tar.gz"
    S="${WORKDIR}/${P/_/-}"
else
    # Official release tarballs
    SRC_URI="https://github.com/keepassxreboot/${PN}/releases/download/${PV}/${P}-src.tar.xz"
fi

KEYWORDS="~amd64 ~arm64 ~ppc64 ~riscv ~x86"

# COPYING order - see source files for license details
LICENSE="|| ( GPL-2 GPL-3 ) BSD LGPL-2.1 MIT LGPL-2 CC0-1.0 Apache-2.0 GPL-2+ BSD-2"
SLOT="0"

IUSE="X autotype browser doc keeshare +keyring +network +ssh-agent test yubikey"

RESTRICT="!test? ( test ) mirror"
REQUIRED_USE="
    autotype? ( X )
    yubikey? ( X )
"

# Note: zxcvbn-c-2.6+ has changed include path
RDEPEND="
    app-crypt/argon2:=
    dev-libs/botan:3=
    <dev-libs/zxcvbn-c-2.6
    dev-qt/qtconcurrent:5
    dev-qt/qtcore:5
    dev-qt/qtdbus:5
    dev-qt/qtgui:5
    dev-qt/qtnetwork:5
    dev-qt/qtsvg:5
    dev-qt/qtwidgets:5
    media-gfx/qrencode:=
    sys-libs/readline:0=
    virtual/minizip:=
    virtual/zlib:=
    X? (
        dev-qt/qtx11extras:5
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
    dev-qt/qttest:5
"
BDEPEND="
    dev-qt/linguist-tools:5
    doc? (
        dev-ruby/asciidoctor
    )
"

# Patches may need updating for new versions
PATCHES=(
    "${FILESDIR}/${PN}-2.7.10-cmake_minimum.patch"
    "${FILESDIR}/${PN}-2.7.10-tests.patch"
    "${FILESDIR}/${PN}-2.7.10-zxcvbn.patch"
    "${FILESDIR}/${PN}-2.7.11-AutoType.patch"
)

src_prepare() {
    # Set version for beta builds
    if [[ "${PV}" == *_beta* ]] ; then
        echo "${PV}" > .version || die "Failed to create version file"
    fi

    # Unbundle zxcvbn - use system library
    # See bug #958062
    rm -r src/thirdparty/zxcvbn || die "Failed to remove bundled zxcvbn"

    cmake_src_prepare
}

src_configure() {
    local mycmakeargs=(
        # Build options
        -DWITH_CCACHE=OFF
        -DWITH_GUI_TESTS=OFF
        -DWITH_XC_BOTAN3=ON
        -DWITH_XC_UPDATECHECK=OFF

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
        -DWITH_XC_X11=$(usex X)
        -DWITH_XC_YUBIKEY=$(usex yubikey)
    )

    if [[ "${PV}" == *_beta* ]] ; then
        mycmakeargs+=(
            -DOVERRIDE_VERSION="${PV/_/-}"
        )
    fi

    cmake_src_configure
}

src_install() {
    cmake_src_install

    # Install documentation when requested
    if use doc; then
        dodoc CHANGELOG.md README.md
    fi
}

pkg_postinst() {
    xdg_pkg_postinst

    elog "KeePassXC ${PV} has been installed with the following features:"
    elog "  - Browser integration: $(usex browser enabled disabled)"
    elog "  - SSH agent: $(usex ssh-agent enabled disabled)"
    elog "  - Auto-Type: $(usex autotype enabled disabled)"
    elog "  - YubiKey: $(usex yubikey enabled disabled)"
    elog "  - KeeShare: $(usex keeshare enabled disabled)"
    elog ""
    elog "Note: Passkeys support is enabled with browser integration."
    elog "If you use passkeys, back them up before upgrading (may break existing ones)."
    elog ""
    elog "Report issues at: https://github.com/keepassxreboot/keepassxc/issues"
}

pkg_postrm() {
    xdg_pkg_postrm
}
