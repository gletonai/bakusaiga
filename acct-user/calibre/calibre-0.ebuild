# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit acct-user

DESCRIPTION="User for the calibre library management server"
SLOT="0"

ACCT_USER_ID="-1"
ACCT_USER_HOME="/var/lib/calibre"
ACCT_USER_HOME_PERMS="0750"
ACCT_USER_GROUPS=( calibre )

acct-user_add_deps
