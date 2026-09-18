# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1 pypi

DESCRIPTION="OpenTelemetry gRPC-based OTLP exporter"
HOMEPAGE="https://opentelemetry.io https://pypi.org/project/opentelemetry-exporter-otlp-proto-grpc/"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	dev-python/googleapis-common-protos[${PYTHON_USEDEP}]
	>=dev-python/grpcio-1.63.2[${PYTHON_USEDEP}]
	=dev-python/opentelemetry-exporter-otlp-proto-common-1.43.0-r0[${PYTHON_USEDEP}]
	=dev-python/opentelemetry-proto-1.43.0-r0[${PYTHON_USEDEP}]
	~dev-python/opentelemetry-api-1.43.0[${PYTHON_USEDEP}]
	~dev-python/opentelemetry-sdk-1.43.0[${PYTHON_USEDEP}]
	dev-python/typing-extensions[${PYTHON_USEDEP}]
"
BDEPEND="dev-python/setuptools[${PYTHON_USEDEP}]"
