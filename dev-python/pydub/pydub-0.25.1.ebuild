# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="Manipulate audio with a simple and easy high level interface"
HOMEPAGE="
	https://github.com/jiaaro/pydub
	https://pypi.org/project/pydub/
"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="ffmpeg numpy"

RDEPEND="
	$(python_gen_cond_dep '
		dev-python/audioop-lts[${PYTHON_USEDEP}]
	' python3_13 python3_14)
	ffmpeg? ( media-video/ffmpeg )
	numpy? ( dev-python/numpy[${PYTHON_USEDEP}] )
"
BDEPEND="
	test? (
		$(python_gen_cond_dep '
			dev-python/audioop-lts[${PYTHON_USEDEP}]
		' python3_13 python3_14)
	)
"

distutils_enable_tests unittest
