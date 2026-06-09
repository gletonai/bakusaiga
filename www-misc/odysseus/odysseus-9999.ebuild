# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=no
DISTUTILS_SINGLE_IMPL=1
PYTHON_COMPAT=( python3_{12..13} )

inherit distutils-r1 git-r3 systemd

DESCRIPTION="Self-hosted AI workspace with chat, agents, document editing, and GPU model serving"
HOMEPAGE="https://github.com/pewdiepie-archdaemon/odysseus"

EGIT_REPO_URI="https://github.com/pewdiepie-archdaemon/odysseus.git"

LICENSE="MIT"
SLOT="0"
KEYWORDS=""

IUSE="
	+searxng
	+vectors
	chromadb
	ntfy
	whisper
	pdf
	office
"

RDEPEND="
	acct-user/odysseus
	acct-group/odysseus
	dev-libs/openssl
	net-misc/curl
	app-misc/tmux
	dev-vcs/git
	net-libs/nodejs
	vectors? (
		dev-python/chromadb-client[${PYTHON_SINGLE_USEDEP}]
		dev-python/fastembed[${PYTHON_SINGLE_USEDEP}]
		sci-ml/onnxruntime[${PYTHON_SINGLE_USEDEP}]
	)
	chromadb? ( dev-python/chromadb[${PYTHON_SINGLE_USEDEP}] )
	whisper? ( dev-python/faster-whisper[${PYTHON_SINGLE_USEDEP}] )
	$(python_gen_cond_dep '
		www-servers/gunicorn[${PYTHON_USEDEP}]
		dev-python/fastapi[${PYTHON_USEDEP}]
		dev-python/uvicorn[${PYTHON_USEDEP}]
		dev-python/python-multipart[${PYTHON_USEDEP}]
		dev-python/python-dotenv[${PYTHON_USEDEP}]
		dev-python/httpx[${PYTHON_USEDEP}]
		>=dev-python/pydantic-2.0[${PYTHON_USEDEP}]
		>=dev-python/pydantic-settings-2.0[${PYTHON_USEDEP}]
		dev-python/sqlalchemy[${PYTHON_USEDEP}]
		dev-python/pypdf[${PYTHON_USEDEP}]
		dev-python/beautifulsoup4[${PYTHON_USEDEP}]
		dev-python/charset-normalizer[${PYTHON_USEDEP}]
		dev-python/numpy[${PYTHON_USEDEP}]
		dev-python/youtube-transcript-api[${PYTHON_USEDEP}]
		dev-python/markdown[${PYTHON_USEDEP}]
		dev-python/nh3[${PYTHON_USEDEP}]
		dev-python/icalendar[${PYTHON_USEDEP}]
		dev-python/python-dateutil[${PYTHON_USEDEP}]
		dev-python/caldav[${PYTHON_USEDEP}]
		dev-python/cryptography[${PYTHON_USEDEP}]
		dev-python/bcrypt[${PYTHON_USEDEP}]
		dev-python/mcp[${PYTHON_USEDEP}]
		dev-python/pyotp[${PYTHON_USEDEP}]
		dev-python/qrcode[${PYTHON_USEDEP}]
		dev-python/croniter[${PYTHON_USEDEP}]
		searxng? ( www-misc/searxng )
		ntfy? ( net-misc/ntfy )
		pdf? ( dev-python/pymupdf[${PYTHON_USEDEP}] )
	')
	office? ( dev-python/markitdown[docx,pptx,xlsx,xls,${PYTHON_SINGLE_USEDEP}] )
"


DEPEND="${RDEPEND}"

BDEPEND=""

REQUIRED_USE="chromadb? ( vectors )"

src_prepare() {
	distutils-r1_src_prepare
	eapply "${FILESDIR}/odysseus-constants-STATIC_DIR.patch"
}

python_compile() {
	:
}

python_install() {
	local site_packages=$(python_get_sitedir)
	insinto "${site_packages}"
	doins -r src core routes services config companion integrations static mcp_servers scripts
	doins app.py
}

python_install_all() {
	distutils-r1_python_install_all

	insinto /etc/odysseus
	newins "${FILESDIR}/dotenv.example" .env.example
	newins "${FILESDIR}/dotenv.example" .env

	newinitd "${FILESDIR}/odysseus.initd" odysseus
	newconfd "${FILESDIR}/odysseus.confd" odysseus
	systemd_dounit "${FILESDIR}/odysseus.service"

	keepdir /var/lib/odysseus/data
	keepdir /var/lib/odysseus/data/uploads
	keepdir /var/lib/odysseus/data/personal_docs
	keepdir /var/lib/odysseus/data/personal_uploads
	keepdir /var/lib/odysseus/data/tts_cache
	insinto /var/lib/odysseus/static
	doins -r "${S}/static/."
	keepdir /var/log/odysseus

	fowners -R odysseus:odysseus /var/lib/odysseus
	fowners -R odysseus:odysseus /var/log/odysseus
	fperms 750 /var/lib/odysseus
	fperms 750 /var/log/odysseus

}

pkg_postinst() {
	einfo ""
	einfo "Odysseus AI workspace has been installed."
	einfo ""
	einfo "Before first use, run as root:"
	einfo "  cd /var/lib/odysseus && python setup.py"
	einfo ""
	einfo "Then start the service:"
	einfo "  OpenRC: rc-update add odysseus default && rc-service odysseus start"
	einfo "  systemd: systemctl enable --now odysseus"
	einfo ""
	einfo "Feature flags:"
	einfo "  USE=vectors  (default: on) — RAG, semantic memory, tool selection"
	einfo "    Pulls in chromadb-client + fastembed + onnxruntime (~18MB prebuilt)."
	einfo "    Disable with USE=-vectors if you don't need local embeddings."
	einfo ""
	einfo "External services required for full functionality:"
	einfo "  - ChromaDB (manual setup on port 8100 or docker)"
	einfo "  - SearXNG  (manual setup on port 8080 or docker)"
	einfo "  - LLM endpoint (Ollama, vLLM, LM Studio, or OpenAI API)"
	einfo ""
	einfo "Configure /etc/odysseus/.env before starting."
}