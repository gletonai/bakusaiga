# Copyright 2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit acct-user

DESCRIPTION="User for LiteLLM proxy service"
HOMEPAGE="https://github.com/BerriAI/litellm"
LICENSE="MIT"
SLOT="0"

ACCT_USER_ID="-1"
ACCT_USER_HOME="/var/lib/litellm"
ACCT_USER_HOME_PERMS="750"
ACCT_USER_GROUPS=( litellm )

acct-user_add_deps
