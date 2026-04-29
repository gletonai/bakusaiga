# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
DISTUTILS_SINGLE_IMPL=1
PYTHON_COMPAT=( python3_{11..12} )

inherit distutils-r1 pypi

DESCRIPTION="AI pair programming in your terminal"
HOMEPAGE="
	https://github.com/Aider-AI/aider
	https://pypi.org/project/aider-chat/
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="torch firejail pandoc"

RDEPEND="
	dev-python/litellm[${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		dev-python/backoff[${PYTHON_USEDEP}]
		dev-python/beautifulsoup4[${PYTHON_USEDEP}]
		dev-python/configargparse[${PYTHON_USEDEP}]
		dev-python/diff-match-patch[${PYTHON_USEDEP}]
		dev-python/diskcache[${PYTHON_USEDEP}]
		dev-python/fastapi[${PYTHON_USEDEP}]
		dev-python/flake8[${PYTHON_USEDEP}]
		dev-python/gitpython[${PYTHON_USEDEP}]
		dev-python/grep-ast[${PYTHON_USEDEP}]
		dev-python/importlib-metadata[${PYTHON_USEDEP}]
		dev-python/importlib-resources[${PYTHON_USEDEP}]
		dev-python/json5[${PYTHON_USEDEP}]
		dev-python/jsonschema[${PYTHON_USEDEP}]
		dev-python/mixpanel[${PYTHON_USEDEP}]
		dev-python/networkx[${PYTHON_USEDEP}]
		dev-python/numpy[${PYTHON_USEDEP}]
		dev-python/orjson[${PYTHON_USEDEP}]
		dev-python/oslex[${PYTHON_USEDEP}]
		dev-python/packaging[${PYTHON_USEDEP}]
		dev-python/pathspec[${PYTHON_USEDEP}]
		dev-python/pexpect[${PYTHON_USEDEP}]
		dev-python/pillow[${PYTHON_USEDEP}]
		dev-python/posthog[${PYTHON_USEDEP}]
		dev-python/prompt-toolkit[${PYTHON_USEDEP}]
		dev-python/psutil[${PYTHON_USEDEP}]
		dev-python/pydub[${PYTHON_USEDEP}]
		dev-python/pyperclip[${PYTHON_USEDEP}]
		pandoc? ( dev-python/pypandoc[${PYTHON_USEDEP}] )
		dev-python/pyyaml[${PYTHON_USEDEP}]
		dev-python/rich[${PYTHON_USEDEP}]
		dev-python/scipy[${PYTHON_USEDEP}]
		dev-python/shtab[${PYTHON_USEDEP}]
		dev-python/socksio[${PYTHON_USEDEP}]
		dev-python/sounddevice[${PYTHON_USEDEP}]
		dev-python/soundfile[${PYTHON_USEDEP}]
		dev-python/watchfiles[${PYTHON_USEDEP}]
	')
	torch? (
		sci-ml/pytorch[${PYTHON_SINGLE_USEDEP}]
		dev-python/sentence-transformers[${PYTHON_SINGLE_USEDEP}]
		sci-ml/transformers[${PYTHON_SINGLE_USEDEP}]
		$(python_gen_cond_dep '
			dev-python/scikit-learn[${PYTHON_USEDEP}]
			dev-python/llama-index-core[${PYTHON_SINGLE_USEDEP}]
			dev-python/llama-index-embeddings-huggingface[${PYTHON_SINGLE_USEDEP}]
		')
	)
"
# Optional: browser extra
# dev-python/streamlit[${PYTHON_USEDEP}]
# Optional: playwright extra
# dev-python/playwright[${PYTHON_USEDEP}]

BDEPEND="
	$(python_gen_cond_dep '
		dev-python/setuptools-scm[${PYTHON_USEDEP}]
	')
"

RESTRICT="test"

python_install_all() {
	distutils-r1_python_install_all

	if use firejail; then
		insinto /etc/firejail
		doins "${FILESDIR}/aider.profile"
		newins "${FILESDIR}/aider.local" "aider.local"
		newins "${FILESDIR}/aider.netfilter" "aider.netfilter"
		elog ""
		elog "Firejail profile installed to /etc/firejail/aider.profile"
		elog "Run 'firejail aider' for auto-application."
	fi
}

pkg_postinst() {
	if use firejail; then
		elog ""
		elog "Firejail profile installed."
		elog "  Edit /etc/firejail/aider.local as needed for local overrides."
		elog "  If Portage warns of config file changes, use dispatch-conf."
	fi
}
