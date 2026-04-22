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

# Optional: audio I/O backends (pydub uses subprocess calls to ffmpeg/etc)
# media-video/ffmpeg
# media-sound/sox
# Optional: numpy for array support
# dev-python/numpy[${PYTHON_USEDEP}]
RDEPEND="
	dev-python/audioop-lts[${PYTHON_USEDEP}]
"
BDEPEND="
	test? (
		dev-python/audioop-lts[${PYTHON_USEDEP}]
	)
"

distutils_enable_tests unittest