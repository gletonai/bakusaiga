# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=poetry
DISTUTILS_SINGLE_IMPL=1
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="Lightweight Python package to call 100+ LLM APIs in OpenAI format"
HOMEPAGE="
	https://github.com/BerriAI/litellm
	https://docs.litellm.ai
	https://pypi.org/project/litellm/
"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="anthropic proxy"

RDEPEND="
	$(python_gen_cond_dep '
		>=dev-python/aiohttp-3.10[${PYTHON_USEDEP}]
		>=dev-python/click-8[${PYTHON_USEDEP}]
		>=dev-python/fastuuid-0.13.0[${PYTHON_USEDEP}]
		>=dev-python/httpx-0.23[${PYTHON_USEDEP}]
		>=dev-python/importlib-metadata-6.8.0[${PYTHON_USEDEP}]
		>=dev-python/jinja2-3.1.2[${PYTHON_USEDEP}]
		>=dev-python/jsonschema-4.23[${PYTHON_USEDEP}]
		>=dev-python/openai-2.8.0[${PYTHON_USEDEP}]
		>=dev-python/pydantic-2.5[${PYTHON_USEDEP}]
		>=dev-python/python-dotenv-0.2.0[${PYTHON_USEDEP}]
		>=dev-python/tiktoken-0.7.0[${PYTHON_USEDEP}]
		dev-python/tokenizers[${PYTHON_USEDEP}]
	')
	anthropic? (
		$(python_gen_cond_dep '
			>=dev-python/anthropic-0.40[${PYTHON_USEDEP}]
		')
	)
	proxy? (
		dev-python/gunicorn[${PYTHON_SINGLE_USEDEP}]
		$(python_gen_cond_dep '
			>=dev-python/fastapi-0.120.1[${PYTHON_USEDEP}]
			dev-python/uvicorn[${PYTHON_USEDEP}]
		')
	)
"
# Optional: cloud provider SDKs (litellm supports 100+ but these are optional)
# dev-python/boto3[${PYTHON_USEDEP}]  # AWS Bedrock
# dev-python/google-generativeai[${PYTHON_USEDEP}]  # Google Gemini
# dev-python/cohere[${PYTHON_USEDEP}]  # Cohere
BDEPEND="
	test? (
		$(python_gen_cond_dep '
			dev-python/pytest-asyncio[${PYTHON_USEDEP}]
		')
	)
"

distutils_enable_tests pytest

EPYTEST_DESELECT=(
	# Tests require network access and API keys
	"tests/"
)