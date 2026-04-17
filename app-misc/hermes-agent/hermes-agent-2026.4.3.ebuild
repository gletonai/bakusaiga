# Copyright 2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..13} )
inherit distutils-r1

DESCRIPTION="Self-improving AI agent with persistent memory and skills"
HOMEPAGE="https://hermes-agent.nousresearch.com/ https://github.com/NousResearch/hermes-agent"

# Semantic versions are not actual git tags
# v0.7.0 corresponds to date tag v2026.4.3
MY_TAG="v2026.4.3"
SRC_URI="https://github.com/NousResearch/hermes-agent/archive/refs/tags/${MY_TAG}.tar.gz -> ${P}.tar.gz"

S="${WORKDIR}/hermes-agent-2026.4.3"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# Lots of optional deps for different features
IUSE="+cli daytona matrix modal rl voice whatsapp"

# Core runtime dependencies based on pyproject.toml
RDEPEND="
	dev-python/anthropic[${PYTHON_USEDEP}]
	dev-python/click[${PYTHON_USEDEP}]
	dev-python/fastapi[${PYTHON_USEDEP}]
	dev-python/httpx[${PYTHON_USEDEP}]
	dev-python/openai[${PYTHON_USEDEP}]
	dev-python/pydantic[${PYTHON_USEDEP}]
	dev-python/pyyaml[${PYTHON_USEDEP}]
	dev-python/rich[${PYTHON_USEDEP}]
	dev-python/starlette[${PYTHON_USEDEP}]
	dev-python/typer[${PYTHON_USEDEP}]
	dev-python/uvicorn[${PYTHON_USEDEP}]
	dev-python/websockets[${PYTHON_USEDEP}]
	cli? (
		dev-python/prompt-toolkit[${PYTHON_USEDEP}]
	)
	daytona? (
		dev-python/daytona-sdk[${PYTHON_USEDEP}]
	)
	matrix? (
		dev-python/matrix-nio[${PYTHON_USEDEP}]
	)
	modal? (
		dev-python/modal[${PYTHON_USEDEP}]
	)
	rl? (
		dev-python/torch[${PYTHON_USEDEP}]
		dev-python/transformers[${PYTHON_USEDEP}]
	)
	voice? (
		dev-python/edge-tts[${PYTHON_USEDEP}]
	)
	whatsapp? (
		dev-python/requests[${PYTHON_USEDEP}]
		dev-python/cryptography[${PYTHON_USEDEP}]
	)
"

BDEPEND="
	test? (
		dev-python/pytest[${PYTHON_USEDEP}]
		dev-python/pytest-asyncio[${PYTHON_USEDEP}]
	)
"

# Some optional system tools the installer mentions
PDEPEND="
	sys-apps/ripgrep
	media-video/ffmpeg
"

distutils_enable_tests pytest

python_install_all() {
	distutils-r1_python_install_all

	# Install a default config if it exists
	if [[ -f "config.example.yaml" ]]; then
		newins config.example.yaml hermes-config.yaml.example
	fi

	# Install docs
	if [[ -f "README.md" ]]; then
		dodoc README.md
	fi
}

pkg_postinst() {
	einfo "Hermes Agent has been installed."
	einfo ""
	einfo "To get started:"
	einfo "  1. Create ~/.hermes directory: mkdir -p ~/.hermes"
	einfo "  2. Copy the example config: cp /usr/share/doc/${PF}/hermes-config.yaml.example ~/.hermes/config.yaml"
	einfo "  3. Create ~/.hermes/.env with your API keys"
	einfo "  4. Run: hermes"
	einfo ""
	einfo "For more info: https://hermes-agent.nousresearch.com/docs/"
}
