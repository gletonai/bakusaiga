# Copyright 2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
DISTUTILS_SINGLE_IMPL=1
PYTHON_COMPAT=( python3_{12..14} )
inherit distutils-r1

DESCRIPTION="Self-improving AI agent with persistent memory and skills"
HOMEPAGE="https://hermes-agent.nousresearch.com/ https://github.com/NousResearch/hermes-agent"

MY_TAG="v0.23.3"
SRC_URI="https://github.com/NousResearch/hermes-agent/archive/refs/tags/${MY_TAG}.tar.gz -> ${P}.tar.gz"

S="${WORKDIR}/hermes-agent-0.23.3"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

IUSE="doc mcp torch vision voice whisper whatsapp"
# pip-only (not in Gentoo): daytona matrix modal

RDEPEND="
	$(python_gen_cond_dep '
		dev-python/anthropic[${PYTHON_USEDEP}]
		dev-python/click[${PYTHON_USEDEP}]
		dev-python/croniter[${PYTHON_USEDEP}]
		dev-python/fastapi[${PYTHON_USEDEP}]
		dev-python/fire[${PYTHON_USEDEP}]
		dev-python/httpx[${PYTHON_USEDEP}]
		>=dev-python/httptools-0.6.3[${PYTHON_USEDEP}]
		<dev-python/httptools-0.9[${PYTHON_USEDEP}]
		dev-python/jinja2[${PYTHON_USEDEP}]
		dev-python/markdown[${PYTHON_USEDEP}]
		dev-python/openai[${PYTHON_USEDEP}]
		dev-python/pathspec[${PYTHON_USEDEP}]
		dev-python/pillow[${PYTHON_USEDEP}]
		dev-python/prompt-toolkit[${PYTHON_USEDEP}]
		dev-python/psutil[${PYTHON_USEDEP}]
		dev-python/ptyprocess[${PYTHON_USEDEP}]
		dev-python/pydantic[${PYTHON_USEDEP}]
		dev-python/pyjwt[${PYTHON_USEDEP}]
		dev-python/python-dotenv[${PYTHON_USEDEP}]
		dev-python/pyyaml[${PYTHON_USEDEP}]
		dev-python/requests[${PYTHON_USEDEP}]
		dev-python/rich[${PYTHON_USEDEP}]
		dev-python/ruamel-yaml[${PYTHON_USEDEP}]
		dev-python/tenacity[${PYTHON_USEDEP}]
		dev-python/typer[${PYTHON_USEDEP}]
		dev-python/uvicorn[${PYTHON_USEDEP}]
		dev-python/watchfiles[${PYTHON_USEDEP}]
		dev-python/websockets[${PYTHON_USEDEP}]
		mcp? (
			dev-python/mcp[${PYTHON_USEDEP}]
		)
		whatsapp? (
			dev-python/cryptography[${PYTHON_USEDEP}]
		)
		voice? (
			dev-python/sounddevice[${PYTHON_USEDEP}]
		)
	')
	torch? (
		sci-ml/pytorch[${PYTHON_SINGLE_USEDEP}]
		sci-ml/transformers[${PYTHON_SINGLE_USEDEP}]
	)
	whisper? (
		dev-python/openai-whisper[${PYTHON_SINGLE_USEDEP}]
	)
	voice? (
		dev-python/faster-whisper[${PYTHON_SINGLE_USEDEP}]
	)
"

BDEPEND="
	test? (
		$(python_gen_cond_dep '
			dev-python/pytest[${PYTHON_USEDEP}]
			dev-python/pytest-asyncio[${PYTHON_USEDEP}]
		')
	)
"

PDEPEND="
	sys-apps/ripgrep
	media-video/ffmpeg
"

distutils_enable_tests pytest

DOCS=( README.md )

PATCHES=(
	"${FILESDIR}/hermes-agent-2026.11.19-openrc-no-systemd.patch"
	"${FILESDIR}/hermes-agent-2026.11.19-utils-namespace.patch"
)

src_compile() {
	# Upstream's setup.py refuses wheel/sdist builds unless HERMES_NIX_BUILD
	# is set (they distribute via shell installer, Docker or Nix).
	export HERMES_NIX_BUILD=1
	distutils-r1_src_compile
}

python_install_all() {
	distutils-r1_python_install_all

	if [[ -f "cli-config.yaml.example" ]]; then
		newdoc cli-config.yaml.example hermes-config.yaml.example
	fi

	if use whisper; then
		newbin "${FILESDIR}/hermes-whisper.sh" hermes-whisper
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

	if use whisper; then
		einfo ""
		einfo "USE=whisper enabled. Local whisper STT wrapper installed as /usr/bin/hermes-whisper."
		einfo "To use local voice recognition instead of cloud services:"
		einfo "  Set in ~/.hermes/config.yaml: stt.provider: local_command"
		einfo "  And set env HERMES_LOCAL_STT_COMMAND=/usr/bin/hermes-whisper"
		einfo "Or use HERMES_LOCAL_STT_COMMAND=/usr/bin/whisper directly."
	fi
	if use voice; then
		einfo ""
		einfo "USE=voice enabled. Local voice dependencies (faster-whisper + sounddevice) installed."
		einfo "  Configure stt.provider: local_command and tts.provider: edge-tts in config.yaml"
	fi
	if use mcp; then
		einfo ""
		einfo "USE=mcp enabled. MCP protocol support installed."
	fi
	einfo ""
	einfo "For more info: https://hermes-agent.nousresearch.com/docs/"
}
