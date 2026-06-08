# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=standalone
PYTHON_COMPAT=( python3_{10..14} )

inherit distutils-r1

DESCRIPTION="Pure-Python HTTP/2 framing implementation (h2 bindings)"
HOMEPAGE="https://github.com/python-hyper/jh2 https://pypi.org/project/jh2/"

# jh2 ships a py3-none-any wheel which is pure Python despite the
# upstream build using maturin for a Rust accelerator. The pure Python
# fallback works identically.
SRC_URI="https://files.pythonhosted.org/packages/ba/1e/be44f6e9ff5689fcdf9a2c0ed30880fd5da303676d89d6457a603450b7b1/jh2-5.0.13-py3-none-any.whl"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

S="${WORKDIR}"

python_compile() {
	:
}

python_install() {
	local wheel="${DISTDIR}/jh2-5.0.13-py3-none-any.whl"
	distutils_wheel_install "${BUILD_DIR}/install" "${wheel}" || die "wheel install failed"
}