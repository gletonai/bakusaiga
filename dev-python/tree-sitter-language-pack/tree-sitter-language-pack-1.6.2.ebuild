# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_EXT=1
DISTUTILS_USE_PEP517=maturin
PYTHON_COMPAT=( python3_{11..14} )

RUST_MIN_VER="1.85.0"
CRATES="
		adler2@2.0.1
		aes@0.8.4
		ahash@0.8.12
		aho-corasick@1.1.4
		alloca@0.4.0
		anes@0.1.6
		anstream@1.0.0
		anstyle-parse@1.0.0
		anstyle-query@1.1.5
		anstyle-wincon@3.0.11
		anstyle@1.0.14
		anyhow@1.0.102
		async-trait@0.1.89
		autocfg@1.5.0
		base64@0.22.1
		base64ct@1.8.3
		bindgen@0.72.1
		bitflags@2.11.1
		block-buffer@0.10.4
		block-buffer@0.12.0
		bumpalo@3.20.2
		bytecount@0.6.9
		bytes@1.11.1
		bzip2@0.6.1
		camino@1.2.2
		cargo-platform@0.1.9
		cargo_metadata@0.14.2
		cast@0.3.0
		cbindgen@0.29.2
		cc@1.2.60
		cexpr@0.6.0
		cfg-if@1.0.4
		ciborium-io@0.2.2
		ciborium-ll@0.2.2
		ciborium@0.2.2
		cipher@0.4.4
		clang-sys@1.8.1
		clap@4.6.1
		clap_builder@4.6.0
		clap_complete@4.6.2
		clap_derive@4.6.1
		clap_lex@1.1.0
		colorchoice@1.0.5
		const-oid@0.10.2
		const-random-macro@0.1.16
		const-random@0.1.18
		constant_time_eq@0.3.1
		convert_case@0.10.0
		convert_case@0.11.0
		core-foundation-sys@0.8.7
		core-foundation@0.10.1
		cpufeatures@0.2.17
		cpufeatures@0.3.0
		crc-catalog@2.4.0
		crc32fast@1.5.0
		crc@3.3.0
		criterion-plot@0.8.2
		criterion@0.8.2
		crossbeam-deque@0.8.6
		crossbeam-epoch@0.9.18
		crossbeam-utils@0.8.21
		crunchy@0.2.4
		crypto-common@0.1.7
		crypto-common@0.2.1
		ctor-proc-macro@0.0.12
		ctor@0.10.0
		darling@0.23.0
		darling_core@0.23.0
		darling_macro@0.23.0
		deflate64@0.1.12
		der@0.8.0
		deranged@0.5.8
		digest@0.10.7
		digest@0.11.2
		dirs-sys@0.5.0
		dirs@6.0.0
		dtor-proc-macro@0.0.12
		dtor@0.7.0
		either@1.15.0
		equivalent@1.0.2
		errno@0.3.14
		error-chain@0.12.4
		ext-php-rs-build@0.1.1
		ext-php-rs-derive@0.11.7
		ext-php-rs@0.15.4
		fastrand@2.4.1
		filetime@0.2.27
		find-msvc-tools@0.1.9
		flate2@1.1.9
		foldhash@0.1.5
		foreign-types-shared@0.1.1
		foreign-types@0.3.2
		futures-channel@0.3.32
		futures-core@0.3.32
		futures-executor@0.3.32
		futures-io@0.3.32
		futures-macro@0.3.32
		futures-sink@0.3.32
		futures-task@0.3.32
		futures-util@0.3.32
		futures@0.3.32
		generic-array@0.14.7
		getrandom@0.2.17
		getrandom@0.3.4
		getrandom@0.4.2
		glob@0.3.3
		half@2.7.1
		hashbrown@0.15.5
		hashbrown@0.17.0
		heck@0.5.0
		hmac@0.12.1
		http@1.4.0
		httparse@1.10.1
		hybrid-array@0.4.10
		id-arena@2.3.0
		ident_case@1.0.1
		indexmap@2.14.0
		inout@0.1.4
		is_terminal_polyfill@1.70.2
		itertools@0.13.0
		itertools@0.14.0
		itoa@1.0.18
		jobserver@0.1.34
		js-sys@0.3.95
		lazy_static@1.5.0
		leb128fmt@0.1.0
		libbz2-rs-sys@0.2.3
		libc@0.2.185
		libloading@0.8.9
		libloading@0.9.0
		libm@0.2.16
		libredox@0.1.16
		linux-raw-sys@0.12.1
		lock_api@0.4.14
		log@0.4.29
		lzma-rust2@0.15.7
		magnus-macros@0.8.0
		magnus@0.8.2
		memchr@2.8.0
		minicov@0.3.8
		minimal-lexical@0.2.1
		miniz_oxide@0.8.9
		napi-build@2.3.1
		napi-derive-backend@5.0.3
		napi-derive@3.5.4
		napi-sys@3.2.1
		napi@3.8.5
		native-tls@0.2.18
		nohash-hasher@0.2.0
		nom@7.1.3
		nu-ansi-term@0.50.3
		num-conv@0.2.1
		num-traits@0.2.19
		once_cell@1.21.4
		once_cell_polyfill@1.70.2
		oorandom@11.1.5
		openssl-macros@0.1.1
		openssl-probe@0.2.1
		openssl-sys@0.9.113
		openssl@0.10.77
		option-ext@0.2.0
		page_size@0.6.0
		parking_lot@0.12.5
		parking_lot_core@0.9.12
		pbkdf2@0.12.2
		pem-rfc7468@1.0.0
		percent-encoding@2.3.2
		pin-project-lite@0.2.17
		pkg-config@0.3.33
		plain@0.2.3
		plotters-backend@0.3.7
		plotters-svg@0.3.7
		plotters@0.3.7
		portable-atomic@1.13.1
		powerfmt@0.2.0
		ppmd-rust@1.4.0
		prettyplease@0.2.37
		proc-macro2@1.0.106
		pulldown-cmark@0.9.6
		pyo3-build-config@0.28.3
		pyo3-ffi@0.28.3
		pyo3-macros-backend@0.28.3
		pyo3-macros@0.28.3
		pyo3@0.28.3
		quote@1.0.45
		r-efi@5.3.0
		r-efi@6.0.0
		rayon-core@1.13.0
		rayon@1.12.0
		rb-sys-build@0.9.126
		rb-sys-env@0.2.3
		rb-sys@0.9.126
		redox_syscall@0.5.18
		redox_syscall@0.7.4
		redox_users@0.5.2
		regex-automata@0.4.14
		regex-syntax@0.8.10
		regex@1.12.3
		ring@0.17.14
		rustc-hash@2.1.2
		rustix@1.1.4
		rustls-pki-types@1.14.0
		rustls-webpki@0.103.12
		rustls@0.23.38
		rustversion@1.0.22
		same-file@1.0.6
		schannel@0.1.29
		scopeguard@1.2.0
		security-framework-sys@2.17.0
		security-framework@3.7.0
		semver@1.0.28
		seq-macro@0.3.6
		serde@1.0.228
		serde_core@1.0.228
		serde_derive@1.0.228
		serde_json@1.0.149
		serde_spanned@1.1.1
		sha1@0.10.6
		sha2@0.10.9
		sha2@0.11.0
		shell-words@1.1.1
		shlex@1.3.0
		simd-adler32@0.3.9
		skeptic@0.13.7
		slab@0.4.12
		smallvec@1.15.1
		streaming-iterator@0.1.9
		strsim@0.11.1
		subtle@2.6.1
		syn@2.0.117
		tar@0.4.45
		target-lexicon@0.13.5
		tempfile@3.27.0
		thiserror-impl@2.0.18
		thiserror@2.0.18
		time-core@0.1.8
		time@0.3.47
		tiny-keccak@2.0.2
		tinytemplate@1.2.1
		tree-sitter-language@0.1.7
		tree-sitter@0.26.8
		typed-path@0.12.3
		typenum@1.19.0
		unicase@2.9.0
		unicode-ident@1.0.24
		unicode-segmentation@1.13.2
		unicode-xid@0.2.6
		untrusted@0.9.0
		ureq-proto@0.6.0
		ureq@3.3.0
		utf8-zero@0.8.1
		utf8parse@0.2.2
		vcpkg@0.2.15
		version_check@0.9.5
		walkdir@2.5.0
		wasi@0.11.1+wasi-snapshot-preview1
		wasip2@1.0.3+wasi-0.2.9
		wasip3@0.4.0+wasi-0.3.0-rc-2026-01-06
		wasm-bindgen-futures@0.4.68
		wasm-bindgen-macro-support@0.2.118
		wasm-bindgen-macro@0.2.118
		wasm-bindgen-shared@0.2.118
		wasm-bindgen-test-macro@0.3.68
		wasm-bindgen-test-shared@0.2.118
		wasm-bindgen-test@0.3.68
		wasm-bindgen@0.2.118
		wasm-encoder@0.244.0
		wasm-metadata@0.244.0
		wasmparser@0.244.0
		web-sys@0.3.95
		webpki-root-certs@1.0.7
		webpki-roots@1.0.7
		which@8.0.2
		winapi-i686-pc-windows-gnu@0.4.0
		winapi-util@0.1.11
		winapi-x86_64-pc-windows-gnu@0.4.0
		winapi@0.3.9
		windows-link@0.2.1
		windows-sys@0.52.0
		windows-sys@0.61.2
		windows-targets@0.52.6
		windows_aarch64_gnullvm@0.52.6
		windows_aarch64_msvc@0.52.6
		windows_i686_gnu@0.52.6
		windows_i686_gnullvm@0.52.6
		windows_i686_msvc@0.52.6
		windows_x86_64_gnu@0.52.6
		windows_x86_64_gnullvm@0.52.6
		windows_x86_64_msvc@0.52.6
		winnow@0.7.15
		winnow@1.0.1
		wit-bindgen-core@0.51.0
		wit-bindgen-rust-macro@0.51.0
		wit-bindgen-rust@0.51.0
		wit-bindgen@0.51.0
		wit-bindgen@0.57.1
		wit-component@0.244.0
		wit-parser@0.244.0
		xattr@1.6.1
		zerocopy-derive@0.8.48
		zerocopy@0.8.48
		zeroize@1.8.2
		zeroize_derive@1.4.3
		zip@7.2.0
		zlib-rs@0.6.3
		zmij@1.0.21
		zopfli@0.8.3
		zstd-safe@7.2.4
		zstd-sys@2.0.16+zstd.1.5.7
		zstd@0.13.3
"

inherit cargo distutils-r1

DESCRIPTION="Pre-compiled tree-sitter parsers for 305 languages with Python bindings"
HOMEPAGE="
	https://github.com/kreuzberg-dev/tree-sitter-language-pack
	https://pypi.org/project/tree-sitter-language-pack/
"
SRC_URI="
	https://github.com/kreuzberg-dev/tree-sitter-language-pack/archive/refs/tags/v${PV}.tar.gz
		-> ${P}.gh.tar.gz
	${CARGO_CRATE_URIS}
"

LICENSE="MIT"
LICENSE+="
	Apache-2.0 Apache-2.0-with-LLVM-exceptions BSD-2 BSD-3 ISC MIT MPL-2.0
	Unicode-3.0
"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# tree-sitter-language-pack bundles 305+ tree-sitter grammars compiled from C.
# The Rust build compiles them all into a native extension.
# NOTE: requires tree-sitter >=0.24 at runtime; Gentoo has 0.25.2.
# The bundled Rust crate uses tree-sitter 0.26.8 at build time.
RDEPEND="
	>=dev-python/tree-sitter-0.24[${PYTHON_USEDEP}]
"
BDEPEND="
	dev-util/maturin
"

QA_FLAGS_IGNORED="usr/lib.*/py.*/site-packages/tree_sitter_language_pack/_native.*.so"

src_unpack() {
	default
	cargo_src_unpack
}

src_prepare() {
	default

	# Remove unused config feature and toml dependency (not enabled for Python build,
	# and toml 1.1.x does not exist on crates.io).
	sed -i '/^toml = "1\.1"/d' Cargo.toml || die
	sed -i '/^config = /d' crates/ts-pack-core/Cargo.toml || die
	sed -i '/^toml = { workspace = true, optional = true }/d' crates/ts-pack-core/Cargo.toml || die
	# ts-pack-cli depends on the config feature which requires toml; drop it.
	sed -i 's/, "config",/,/' crates/ts-pack-cli/Cargo.toml || die

	# Remove tools from workspace so cargo doesn't validate their deps.
	# snippet-runner depends on the non-existent toml 1.1.x crate.
	sed -i 's/"tools\/e2e-generator", //' Cargo.toml || die
	sed -i 's/"tools\/snippet-runner"//' Cargo.toml || die

	# Only keep the crates needed for the Python build; ts-pack-cli and ts-pack-ffi
	# pull in toml/cbindgen which depend on non-existent toml versions.
	sed -i 's/\["crates\/\*",/\["crates\/ts-pack-core", "crates\/ts-pack-python",/' Cargo.toml || die

	# Strip toml from Cargo.lock so offline vendored build doesn't look for it.
	if [[ -f Cargo.lock ]]; then
		python3 << 'PYEOF'
import re
with open("Cargo.lock", "r") as f:
    c = f.read()
c = re.sub(r"\n\[\[package\]\]\nname = \"toml\"\n.*?(?=\n\[\[package\]\]|\Z)", "", c, flags=re.DOTALL)
c = re.sub(r'\n\s*"toml[^"]*",', "", c)
with open("Cargo.lock", "w") as f:
    f.write(c)
PYEOF
	fi
}

src_compile() {
	# Build from the monorepo root so Cargo finds the workspace
	cd "${S}" || die
	export maturin_args=(
		--manifest-path crates/ts-pack-python/Cargo.toml
	)
	distutils-r1_src_compile
}

python_compile() {
	cd "${S}" || die
	maturin build ${maturin_args[@]} \
		--release \
		--strip \
		--target-dir "${Cargo_target_dir:-${WORKDIR}/target}" \
		|| die "maturin build failed"
	# distutils-r1 post-phase checks for this variable.
	_DISTUTILS_WHL_INSTALLED=1
}

python_install() {
	local wheel_dir="${Cargo_target_dir:-${WORKDIR}/target}/wheels"
	local wheel=$(find "${wheel_dir}" -name "*.whl" | sort | tail -1)
	[[ -f ${wheel} ]] || die "No wheel found in ${wheel_dir}"
	python -m installer --destdir="${D}" "${wheel}" \
		|| die "wheel install failed"
}