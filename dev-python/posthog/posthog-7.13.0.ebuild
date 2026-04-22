# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="Official PostHog Python SDK for analytics and feature flags"
HOMEPAGE="
	https://github.com/posthog/posthog-python
	https://pypi.org/project/posthog/
"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	>=dev-python/backoff-1.10.0[${PYTHON_USEDEP}]
	>=dev-python/distro-1.5.0[${PYTHON_USEDEP}]
	>=dev-python/python-dateutil-2.2[${PYTHON_USEDEP}]
	>=dev-python/requests-2.7[${PYTHON_USEDEP}]
	>=dev-python/typing-extensions-4.2.0[${PYTHON_USEDEP}]
"
# Optional: langchain integration (posthog extra: langchain)
# dev-python/langchain[${PYTHON_USEDEP}]
# Optional: OpenTelemetry tracing (posthog extra: opentelemetry)
# dev-python/opentelemetry-api[${PYTHON_USEDEP}]
# dev-python/opentelemetry-sdk[${PYTHON_USEDEP}]