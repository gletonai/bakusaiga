# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# Fixed version of ::science's fiona-1.10.1: add the missing Cython build
# dependency, avoid the /usr/bin/fio collision with sys-block/fio by installing
# the Fiona CLI as fiona, and silence the deprecated license metadata warnings.

EAPI=8

PYTHON_COMPAT=( python3_{12..14} )
DISTUTILS_EXT=1
DISTUTILS_USE_PEP517=setuptools
inherit distutils-r1

DESCRIPTION="API for reading/writing vector geospatial data"
HOMEPAGE="https://github.com/Toblerity/fiona"
SRC_URI="https://github.com/Toblerity/${PN}/archive/refs/tags/${PV}.tar.gz -> fiona-${PV}.gh.tar.gz"
S="${WORKDIR}/Fiona-${PV}"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64 ~x86"

RDEPEND="
	sci-libs/gdal[geos,sqlite]
	dev-python/attrs[${PYTHON_USEDEP}]
	dev-python/certifi[${PYTHON_USEDEP}]
	dev-python/click[${PYTHON_USEDEP}]
	dev-python/click-plugins[${PYTHON_USEDEP}]
	dev-python/cligj[${PYTHON_USEDEP}]
	dev-python/munch[${PYTHON_USEDEP}]
"

BDEPEND="
	dev-python/cython[${PYTHON_USEDEP}]
	test? (
		dev-python/aiohttp[${PYTHON_USEDEP}]
		dev-python/boto3[${PYTHON_USEDEP}]
		dev-python/fsspec[${PYTHON_USEDEP}]
		dev-python/requests[${PYTHON_USEDEP}]
		sci-libs/gdal[geos,sqlite]
	)
"

distutils_enable_tests pytest

src_prepare() {
	distutils-r1_src_prepare

	# Modern setuptools prefers an SPDX license expression over the legacy
	# table/classifier pair.
	sed -i -e 's/^license = {text = "BSD 3-Clause"}/license = "BSD-3-Clause"/' \
		-e '/License :: OSI Approved :: BSD License/d' pyproject.toml || die
}

src_install() {
	distutils-r1_src_install

	# Upstream's console script is "fio", which collides with sys-block/fio.
	if [[ -e "${D}/usr/bin/fio" ]]; then
		mv "${D}/usr/bin/fio" "${D}/usr/bin/fiona" || die
	fi
}

python_test() {
	local EPYTEST_DESELECT=(
		# disable tests violating network sandbox
		tests/test_vfs.py::test_open_http
		tests/test_vfs.py::test_open_zip_https
		tests/test_collection.py::test_collection_http
		tests/test_collection.py::test_collection_zip_http

		# disable tests failing due to deprecated GDAL features
		tests/test_data_paths.py::test_gdal_data_wheel
		tests/test_data_paths.py::test_proj_data_wheel
		tests/test_data_paths.py::test_env_gdal_data_wheel
		tests/test_data_paths.py::test_env_proj_data_wheel
		tests/test_datetime.py::test_datefield[GPSTrackMaker-datetime]
		tests/test_datetime.py::test_datefield_null[GPSTrackMaker-datetime]
		tests/test_drvsupport.py::test_write_or_driver_error[GPSTrackMaker]
		tests/test_drvsupport.py::test_no_append_driver_cannot_append[GPSTrackMaker]
		tests/test_drvsupport.py::test_no_append_driver_cannot_append[PCIDSK]
		tests/test_drvsupport.py::test_write_or_driver_error[DGN]

		# OGR silently fails to convert strings
		tests/test_unicode.py::TestUnicodeStringField::test_write_mismatch
	)

	mv fiona{,.bak} || die
	epytest
	mv fiona{.bak,} || die
}
