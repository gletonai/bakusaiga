# Copyright 2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
DISTUTILS_SINGLE_IMPL=1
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
# fastapi and openai split into 'api' USE flag since they're not in Gentoo yet
# daytona-sdk, matrix-nio, modal, edge-tts not yet in Gentoo - install via pip if needed
# whisper enables local speech-to-text via openai-whisper (installed from overlay)
IUSE="+api +cli daytona doc firejail matrix modal torch voice whisper whatsapp"

# Core runtime dependencies based on pyproject.toml
RDEPEND="
	$(python_gen_cond_dep '
		dev-python/anthropic[${PYTHON_USEDEP}]
		dev-python/click[${PYTHON_USEDEP}]
		dev-python/httpx[${PYTHON_USEDEP}]
		dev-python/pydantic[${PYTHON_USEDEP}]
		dev-python/pyyaml[${PYTHON_USEDEP}]
		dev-python/rich[${PYTHON_USEDEP}]
		dev-python/typer[${PYTHON_USEDEP}]
		dev-python/uvicorn[${PYTHON_USEDEP}]
		dev-python/websockets[${PYTHON_USEDEP}]
		api? (
			dev-python/fastapi[${PYTHON_USEDEP}]
			dev-python/openai[${PYTHON_USEDEP}]
		)
		cli? (
			dev-python/prompt-toolkit[${PYTHON_USEDEP}]
		)
		dev-python/fire[${PYTHON_USEDEP}]
		whatsapp? (
			dev-python/requests[${PYTHON_USEDEP}]
			dev-python/cryptography[${PYTHON_USEDEP}]
		)
	')
	torch? (
		sci-ml/pytorch[${PYTHON_SINGLE_USEDEP}]
		sci-ml/transformers[${PYTHON_SINGLE_USEDEP}]
	)
	whisper? (
		dev-python/openai-whisper[${PYTHON_SINGLE_USEDEP}]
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

# Some optional system tools the installer mentions
PDEPEND="
	sys-apps/ripgrep
	media-video/ffmpeg
"

distutils_enable_tests pytest

DOCS=( README.md )

python_install_all() {
	distutils-r1_python_install_all

	# Install a default config if it exists
	if [[ -f "config.example.yaml" ]]; then
		insinto /usr/share/doc/${PF}
		newins config.example.yaml hermes-config.yaml.example
	fi

	if use firejail; then
		insinto /etc/firejail
		doins "${FILESDIR}/hermes.profile"
		newins "${FILESDIR}/hermes.local" "hermes.local"
		newins "${FILESDIR}/hermes.netfilter" "hermes.netfilter"
		dosym hermes.profile /etc/firejail/hermes-agent.profile
		dosym hermes.profile /etc/firejail/hermes-acp.profile
		elog ""
		elog "Firejail profiles installed to /etc/firejail/: hermes.profile, hermes-agent.profile, hermes-acp.profile"
		elog "Run 'firejail hermes' for auto-application."
		elog ""
		elog "If /etc/firejail/hermes.local differs from the overlay version,"
		elog "Portage will create a merge conflict. Run 'dispatch-conf' to update."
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

	if use firejail; then
		einfo ""
		einfo "Firejail profile installed."
		einfo "  Edit /etc/firejail/hermes.local as needed for local overrides."
		einfo "  If Portage warns of config file changes, use dispatch-conf."
	fi
	if use api; then
		einfo "USE=api enabled."
	fi
	if use whisper; then
		einfo ""
		einfo "USE=whisper enabled. Local whisper STT wrapper installed as /usr/bin/hermes-whisper."
		einfo "To use local voice recognition instead of cloud services:"
		einfo "  Set in ~/.hermes/config.yaml: stt.provider: local_command"
		einfo "  And set env HERMES_LOCAL_STT_COMMAND=/usr/bin/hermes-whisper"
		einfo "Or use HERMES_LOCAL_STT_COMMAND=/usr/bin/whisper directly."
	fi
	if use daytona || use matrix || use modal || use voice; then
		einfo ""
		einfo "Optional features enabled (daytona/matrix/modal/voice) may need"
		einfo "additional Python packages from pip:"
		use daytona && einfo "  pip install daytona-sdk"
		use matrix && einfo "  pip install matrix-nio"
		use modal && einfo "  pip install modal"
		use voice && einfo "  pip install edge-tts"
	fi
	einfo ""
	einfo "For more info: https://hermes-agent.nousresearch.com/docs/"
}
