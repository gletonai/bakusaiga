# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{10..13} )

inherit distutils-r1

DESCRIPTION="Ultralytics YOLO - state-of-the-art object detection and image segmentation"
HOMEPAGE="https://github.com/ultralytics/ultralytics https://ultralytics.com"
SRC_URI="https://github.com/ultralytics/ultralytics/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${P}"

LICENSE="AGPL-3"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="export extra"

# NOTE: openvino is optional for export but not yet in Gentoo
RDEPEND="
	>=dev-python/numpy-1.23.0[${PYTHON_USEDEP}]
	>=dev-python/matplotlib-3.3.0[${PYTHON_USEDEP}]
	>=media-libs/opencv-4.6.0[python,${PYTHON_USEDEP}]
	>=dev-python/pillow-7.1.2[${PYTHON_USEDEP}]
	>=dev-python/pyyaml-5.3.1[${PYTHON_USEDEP}]
	>=dev-python/requests-2.23.0[${PYTHON_USEDEP}]
	>=dev-python/scipy-1.4.1[${PYTHON_USEDEP}]
	>=sci-ml/pytorch-1.8.0
	>=sci-ml/torchvision-0.9.0
	>=dev-python/psutil-5.8.0[${PYTHON_USEDEP}]
	>=dev-python/ultralytics-thop-2.0.0
	export? (
		>=sci-ml/onnx-1.12.0[${PYTHON_USEDEP}]
		dev-python/onnx-simplifier[${PYTHON_USEDEP}]
	)
	extra? (
		dev-python/pandas[${PYTHON_USEDEP}]
		dev-python/seaborn[${PYTHON_USEDEP}]
	)
"
DEPEND="
	${RDEPEND}
"

python_install() {
	distutils-r1_python_install
	# Remove stray tests directory from site-packages
	local sitedir="${D}$(python_get_sitedir)"
	if [[ -d "${sitedir}/tests" ]]; then
		rm -rf "${sitedir}/tests" || die
	fi
}

pkg_postinst() {
	elog "Ultralytics YOLO has been installed."
	elog ""
	elog "Quick start:"
	elog "  from ultralytics import YOLO"
	elog "  model = YOLO('yolo11n.pt')"
	elog "  results = model('image.jpg')"
	elog ""
	elog "CLI usage:"
	elog "  yolo predict model=yolo11n.pt source='image.jpg'"
	elog ""
	elog "Models are downloaded automatically on first use."
	elog ""
	if use export; then
		elog "USE=export enabled: ONNX export is available with onnx-simplifier support."
		elog "For openvino export, install via pip:"
		elog "  pip install openvino"
	fi
}
