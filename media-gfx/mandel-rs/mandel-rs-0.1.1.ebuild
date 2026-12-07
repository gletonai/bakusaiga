# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CRATES="
	ash@0.38.0+1.3.281
	autocfg@1.5.1
	bitflags@2.13.2
	cairo-rs@0.21.5
	cairo-sys-rs@0.21.5
	cfg-expr@0.20.11
	cfg-if@1.0.5
	crossbeam-deque@0.8.8
	crossbeam-epoch@0.9.21
	crossbeam-utils@0.8.23
	cudarc@0.19.10
	either@1.19.0
	equivalent@1.0.3
	field-offset@0.3.6
	futures-channel@0.3.34
	futures-core@0.3.34
	futures-executor@0.3.34
	futures-io@0.3.34
	futures-macro@0.3.34
	futures-task@0.3.34
	futures-util@0.3.34
	gdk-pixbuf-sys@0.21.5
	gdk-pixbuf@0.21.5
	gdk4-sys@0.10.3
	gdk4@0.10.3
	gio-sys@0.21.5
	gio@0.21.5
	glib-macros@0.21.5
	glib-sys@0.21.5
	glib@0.21.5
	gobject-sys@0.21.5
	graphene-rs@0.21.5
	graphene-sys@0.21.5
	gsk4-sys@0.10.3
	gsk4@0.10.3
	gtk4-macros@0.10.3
	gtk4-sys@0.10.3
	gtk4@0.10.3
	hashbrown@0.17.2
	heck@0.5.0
	indexmap@2.14.2
	libc@0.2.191
	libloading@0.8.9
	libloading@0.9.1
	memchr@2.8.3
	memoffset@0.9.1
	pango-sys@0.21.5
	pango@0.21.5
	pin-project-lite@0.2.18
	pkg-config@0.3.34
	proc-macro-crate@3.5.0
	proc-macro2@1.0.107
	quote@1.0.47
	rayon-core@1.13.0
	rayon@1.12.0
	rustc_version@0.4.1
	semver@1.0.28
	serde_core@1.0.229
	serde_derive@1.0.229
	serde_spanned@1.1.3
	slab@0.4.12
	smallvec@1.16.6
	syn@2.0.119
	syn@3.0.10
	system-deps@7.0.8
	target-lexicon@0.13.5
	toml@1.2.3+spec-1.1.0
	toml_datetime@1.1.3+spec-1.1.0
	toml_edit@0.25.21+spec-1.1.0
	toml_parser@1.1.7+spec-1.1.0
	toml_writer@1.2.0+spec-1.1.0
	unicode-ident@1.0.27
	version-compare@0.2.1
	windows-link@0.2.1
	windows-sys@0.61.2
	winnow@1.0.5
"

inherit cargo desktop

DESCRIPTION="GPU-accelerated fractal explorer (Rust/GTK4 port of mandel)"
HOMEPAGE="https://github.com/gletonai/mandel-rs"
SRC_URI="
	https://github.com/gletonai/mandel-rs/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	${CARGO_CRATE_URIS}
"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
IUSE="cuda debug +vulkan"

RDEPEND="
	>=dev-libs/glib-2.66:2
	>=gui-libs/gtk-4.6:4
	cuda? ( dev-util/nvidia-cuda-toolkit )
	vulkan? ( media-libs/vulkan-loader )
"
DEPEND="${RDEPEND}"
BDEPEND="
	virtual/pkgconfig
	cuda? ( dev-util/nvidia-cuda-toolkit )
	vulkan? ( media-libs/shaderc )
"

pkg_pretend() {
	if use cuda && [[ ! -d /dev/nvidiactl ]]; then
		ewarn "NVIDIA device nodes not found at /dev/nvidiactl"
		ewarn "Make sure the NVIDIA drivers are loaded"
	fi
}

src_configure() {
	local myfeatures=(
		$(usev cuda)
		$(usev vulkan)
	)
	cargo_src_configure --no-default-features
}

src_compile() {
	# Upstream targets this machine's cards when CUDAARCHS is unset, which the
	# Portage sandbox cannot query. Build every architecture the toolkit
	# supports; override it in /etc/portage/env/media-gfx/mandel-rs if wanted.
	if use cuda; then
		export CUDAARCHS="${CUDAARCHS:-all}"
	fi
	cargo_src_compile
}

src_install() {
	cargo_src_install
	einstalldocs

	# Upstream ships no icon or desktop entry yet; install the overlay icon
	# (shared with media-gfx/mandel) and a launcher matching the GTK
	# application id.
	newicon -s 128 "${FILESDIR}/org.letonga.mandel-rs.png" \
		"org.letonga.mandel-rs.png"
	domenu "${FILESDIR}/org.letonga.mandel-rs.desktop"
}
