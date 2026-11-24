# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit meson

DESCRIPTION="Vulkan layer to force a specific GPU device to be used"
HOMEPAGE="https://github.com/aejsmith/vkdevicechooser"

SRC_URI="https://github.com/aejsmith/vkdevicechooser/archive/${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

# layer.cpp includes vk_layer_dispatch_table.h, which ::gentoo's vulkan-loader
# does not install; the overlay's -r1 copies add the 'headers' flag for the
# loader headers layers need (dev-util/vulkan-headers ships vulkan.h/vk_layer.h).
DEPEND="
	dev-util/vulkan-headers
	media-libs/vulkan-loader[headers]
"
RDEPEND="media-libs/vulkan-loader"
BDEPEND="virtual/pkgconfig"
