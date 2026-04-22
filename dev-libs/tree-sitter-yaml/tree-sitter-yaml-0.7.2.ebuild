# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2
# New package — not in gentoo main tree or GURU; adds Python bindings via tree-sitter-grammar eclass

EAPI=8

TS_BINDINGS=( python )
inherit tree-sitter-grammar

DESCRIPTION="YAML grammar for Tree-sitter"
HOMEPAGE="https://github.com/tree-sitter-grammars/tree-sitter-yaml"
# Override eclass SRC_URI — upstream lives under tree-sitter-grammars, not tree-sitter
SRC_URI="https://github.com/tree-sitter-grammars/${PN}/archive/${TS_PV:-v${PV}}.tar.gz -> ${P}.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"