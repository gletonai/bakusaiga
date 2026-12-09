# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module

DESCRIPTION="Terminal-based AI coding assistant"
HOMEPAGE="https://github.com/charmbracelet/crush"

SRC_URI="https://github.com/charmbracelet/crush/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	https://github.com/gletonai/distfiles/releases/download/${P}-deps/${P}-deps.tar.xz"

LICENSE="FSL-1.1-MIT"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="test"

BDEPEND=">=dev-lang/go-1.27.4:="

# Keep the build from fetching a toolchain of its own; the eclass sets no
# GOTOOLCHAIN, and go.mod demands go 1.27.4.
export GOTOOLCHAIN=local

src_compile() {
	export CGO_ENABLED=0
	export GOEXPERIMENT=greenteagc

	ego build \
		-ldflags "-s -w -X github.com/charmbracelet/crush/internal/version.Version=${PV}" \
		-o crush .
}

src_install() {
	dobin crush
	einstalldocs
}
