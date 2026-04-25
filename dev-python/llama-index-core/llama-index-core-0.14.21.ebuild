# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
DISTUTILS_SINGLE_IMPL=1
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="Core data framework for LlamaIndex LLM applications"
HOMEPAGE="https://pypi.org/project/llama-index-core/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	>=dev-python/tiktoken-0.7.0[${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		dev-python/aiohttp[${PYTHON_USEDEP}]
		dev-python/aiosqlite[${PYTHON_USEDEP}]
		>=dev-python/banks-2.3.0[${PYTHON_USEDEP}]
		<dev-python/banks-3[${PYTHON_USEDEP}]
		dev-python/dataclasses-json[${PYTHON_USEDEP}]
		>=dev-python/deprecated-1.2.9.3[${PYTHON_USEDEP}]
		>=dev-python/dirtyjson-1.0.8[${PYTHON_USEDEP}]
		<dev-python/dirtyjson-2[${PYTHON_USEDEP}]
		>=dev-python/filetype-1.2.0[${PYTHON_USEDEP}]
		>=dev-python/fsspec-2023.5.0[${PYTHON_USEDEP}]
		dev-python/httpx[${PYTHON_USEDEP}]
		>=dev-python/llama-index-workflows-2.14.0[${PYTHON_USEDEP}]
		<dev-python/llama-index-workflows-3[${PYTHON_USEDEP}]
		>=dev-python/nest-asyncio-1.5.8[${PYTHON_USEDEP}]
		<dev-python/nest-asyncio-2[${PYTHON_USEDEP}]
		>=dev-python/networkx-3.0[${PYTHON_USEDEP}]
		>=dev-python/nltk-3.9.3[${PYTHON_USEDEP}]
		dev-python/numpy[${PYTHON_USEDEP}]
		>=dev-python/pillow-9.0.0[${PYTHON_USEDEP}]
		dev-python/platformdirs[${PYTHON_USEDEP}]
		>=dev-python/pydantic-2.8.0[${PYTHON_USEDEP}]
		>=dev-python/pyyaml-6.0.1[${PYTHON_USEDEP}]
		>=dev-python/requests-2.31.0[${PYTHON_USEDEP}]
		>=dev-python/setuptools-80.9.0[${PYTHON_USEDEP}]
		>=dev-python/sqlalchemy-1.4.49[asyncio,${PYTHON_USEDEP}]
		>=dev-python/tenacity-8.2.0[${PYTHON_USEDEP}]
		!=dev-python/tenacity-8.4.0*
		<dev-python/tenacity-10[${PYTHON_USEDEP}]
		>=dev-python/tinytag-2.2.0[${PYTHON_USEDEP}]
		>=dev-python/tqdm-4.66.1[${PYTHON_USEDEP}]
		<dev-python/tqdm-5[${PYTHON_USEDEP}]
		>=dev-python/typing-extensions-4.5.0[${PYTHON_USEDEP}]
		>=dev-python/typing-inspect-0.8.0[${PYTHON_USEDEP}]
		dev-python/wrapt[${PYTHON_USEDEP}]
	')
"

RESTRICT="test"