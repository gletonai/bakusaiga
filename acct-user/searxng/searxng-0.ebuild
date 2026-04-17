# Copyright 2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit acct-user

DESCRIPTION="User for SearXNG metasearch engine"
HOMEPAGE="https://docs.searxng.org/"
LICENSE="GPL-2"
SLOT="0"

ACCT_USER_ID="-1"
ACCT_USER_HOME="/var/lib/searxng"
ACCT_USER_HOME_PERMS="750"
ACCT_USER_GROUPS=( searxng )

acct-user_add_deps
