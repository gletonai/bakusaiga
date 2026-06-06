# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{11..14} )

inherit python-r1

DESCRIPTION="PyAV - FFmpeg bindings for Python (prebuilt wheel)"
HOMEPAGE="https://github.com/PyAV-Org/PyAV https://pypi.org/project/av/"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64"

RESTRICT="bindir mirror strip test"
QA_PREBUILT="*"

RDEPEND="
	${PYTHON_DEPS}
"

# Pre-built manylinux wheels from PyPI
AV_PYPI="https://files.pythonhosted.org/packages/py3"
SRC_URI="
	${AV_PYPI}/a/av/av-17.0.1-cp311-cp311-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl
	${AV_PYPI}/a/av/av-17.0.1-cp312-cp312-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl
	${AV_PYPI}/a/av/av-17.0.1-cp313-cp313-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl
	${AV_PYPI}/a/av/av-17.0.1-cp314-cp314-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl
"

S="${WORKDIR}"
src_unpack() { :; }
src_compile() { :; }

python_install() {
	local pyver="${EPYTHON#python}"
	pyver="${pyver/./}"
	local wheel_file="${DISTDIR}/av-17.0.1-cp${pyver}-cp${pyver}-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl"
	[[ -f "${wheel_file}" ]] || die "wheel not found: ${wheel_file}"

	einfo "Installing ${wheel_file##*/} (pre-built wheel)"
	local sitepkg=$(python -c "import site; print(site.getsitepackages()[0])")
	mkdir -p "${D}/${sitepkg}" || die
	unzip -qo "${wheel_file}" -d "${D}/${sitepkg}" || die
}