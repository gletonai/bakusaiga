# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
DISTUTILS_SINGLE_IMPL=1
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1 pypi

DESCRIPTION="Convert various file formats to Markdown for LLM consumption"
HOMEPAGE="https://github.com/microsoft/markitdown"

S="${WORKDIR}/markitdown-${PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

IUSE="docx pptx xlsx xls"

RDEPEND="
	$(python_gen_cond_dep '
		dev-python/beautifulsoup4[${PYTHON_USEDEP}]
		dev-python/certifi[${PYTHON_USEDEP}]
		dev-python/requests[${PYTHON_USEDEP}]
		dev-python/markdownify[${PYTHON_USEDEP}]
		dev-python/charset-normalizer[${PYTHON_USEDEP}]
		dev-python/defusedxml[${PYTHON_USEDEP}]
		docx? ( dev-python/mammoth[${PYTHON_USEDEP}] )
		docx? ( dev-python/lxml[${PYTHON_USEDEP}] )
		pptx? ( dev-python/python-pptx[${PYTHON_USEDEP}] )
		xlsx? ( dev-python/pandas[${PYTHON_USEDEP}] )
		xlsx? ( dev-python/openpyxl[${PYTHON_USEDEP}] )
		xls? ( dev-python/pandas[${PYTHON_USEDEP}] )
		xls? ( dev-python/xlrd[${PYTHON_USEDEP}] )
	')
	>=dev-python/magika-0.6.1[${PYTHON_SINGLE_USEDEP}]
"
BDEPEND="
	$(python_gen_cond_dep '
		dev-python/hatchling[${PYTHON_USEDEP}]
	')
"
