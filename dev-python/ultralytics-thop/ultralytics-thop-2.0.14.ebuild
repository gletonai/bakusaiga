# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{10..13} )

inherit distutils-r1

DESCRIPTION="Ultralytics THOP -计算PyTorch模型的FLOPs和参数数量"
HOMEPAGE="https://github.com/ultralytics/thop https://pypi.org/project/ultralytics-thop"
SRC_URI="https://files.pythonhosted.org/packages/c2/d8/e43a8bfcb03ff036119d098a7ea27be9f0adb715543ed6bd83b16cda83dc/ultralytics_thop-${PV}.tar.gz"

LICENSE="AGPL-3"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

S="${WORKDIR}/ultralytics_thop-${PV}"

RDEPEND="
	sci-ml/pytorch
"

pkg_postinst() {
	elog "ultralytics-thop installed."
	elog "Used by Ultralytics YOLO for FLOPs/parameter counting."
}
