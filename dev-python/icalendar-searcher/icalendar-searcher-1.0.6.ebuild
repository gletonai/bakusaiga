# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{10..14} )

inherit distutils-r1 pypi

DESCRIPTION="CalDAV-free iCalendar search/filter library"
HOMEPAGE="https://github.com/Xico687/icalendar-searcher https://pypi.org/project/icalendar-searcher/"

LICENSE="AGPL-3"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	>=dev-python/icalendar-6.0[${PYTHON_USEDEP}]
	>=dev-python/recurring-ical-events-3.8.0[${PYTHON_USEDEP}]
"
BDEPEND="dev-python/setuptools[${PYTHON_USEDEP}]"