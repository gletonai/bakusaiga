# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# SPICE kernel packaging plan
#
# ## Current state
#
# - Core: `spice-kernels` (`naif0012.tls`, `de440s.bsp`, `pck00011.tpc`, `gm_de440.tpc`).
# - Generic extras:
#   - `spice-kernels-satellites`, `-satellites-extra`, `-satellites-all` (all current
#     satellite `.bsp` plus `.cmt`/`.mrg` sidecars)
#   - `spice-kernels-generic-extra` (PCK, FK, stars, asteroid/comet/lagrange/station
#     SPKs, DSK shape models)
#   - `spice-kernels-planets-extra` (current DE430–DE442 planetary ephemerides)
#   - `spice-kernels-tno` (all current TNO satellite SPKs)
# - Mission kernels packaged: `gll` (complete current tree, 1001 files), `voyager`
#   (complete current tree, 51 files), `bepicolombo` (current operational metakernel
#   v434 set, 189 files), plus the small/medium mission ebuilds generated so far
#   (apollo, artemis, chandra, contour, fido, giotto, helios, hst, iue, jwst, lpm,
#   lunarorbiter, m10, m2, m9, mco, mex, mpl, msr, nozomi, phobos88, phoenix,
#   pioneer6/8/10/11/12, rocky7, rosetta, stereo, tdrss, ulysses, vega, viking).
# - `spice-meta` exposes `satellites`, `gll`, `voyager`, `generic-extra`, plus one
#   USE flag per packaged mission.
#
# ## Conventions
#
# - Every packaged mission has its own `spice-kernels-<name>` ebuild and matching
#   `spice-meta` USE flag; do not expose a USE flag for an uninstalled mission or
#   date/phase variant.
# - Prefer trimmed usable sets over full archives:
#   - If the mission publishes metakernels (`*.tm`), union the latest relevant
#     scenario/operational metakernels and install only the kernels they reference
#     plus required static dependencies; exclude superseded CK/SPK revisions and
#     archive/documentation files.
#   - Date/phase-trimmed variants carry an explicit scope suffix in the ebuild and
#     USE flag (e.g. `spice-kernels-mro-arrival2006` / `mro-arrival2006`); never
#     expose uninstalled date flags.
#   - Keep `LICENSE="public-domain"`, `RESTRICT="mirror"`, files under
#     `/usr/share/spice/kernels`; generate Manifests with BLAKE2B + SHA512.
# - NAIF does not publish checksums for mission directories; hashing requires
#   streaming each distfile. Full manifests must be generated before commit.
#
# ## Missing work
#
# 1. Metakernel-backed large missions (DONE: exomars2016-ops, juice-s011,
#    ladee-v03 installed from their latest metakernel sets).
# 2. No-metakernel missions: trim by interesting approach date windows; verify
#    kernel coverage with SPICE tools (SCLK conversion/`spkobj`/`ckobj`) where
#    filenames do not carry dates. Proposed windows:
#    - CASSINI: Jupiter 2000-12-30; Saturn 2004-07-01; Huygens 2005-01-14; Grand
#      Finale 2017-09-15
#    - DAWN: Vesta 2011-07-16; Ceres 2015-03-06
#    - DEEPIMPACT: Tempel 1 2005-07-04; Hartley 2 2010-11-04
#    - EUROPACLIPPER: launch 2024-10-14; Jupiter/Europa 2030–2034
#    - GNS: launch 2001-08-08; Earth return 2004-09-08 (no planetary approach)
#    - INSIGHT: Mars landing 2018-11-26; end 2022-12-21
#    - JUNO: Jupiter arrival 2016-07-04; Io flybys from 2023-12-30
#    - LRO: lunar orbit insertion 2009-06-23; LCROSS 2009-10-09 (PDS archive at
#      `pds/data/lro-l-spice-6-v1.0/lrosp_1000`)
#    - LUCY: Dinkinesh 2023-11-01; Donaldjohanson 2025-04-20; Trojans 2027–2033
#    - M01: Mars orbit insertion 2001-10-24
#    - MARS2020: landing 2021-02-18
#    - MAVEN: Mars arrival 2014-09-21
#    - MER: Spirit 2004-01-04; Opportunity 2004-01-25
#    - MGN: Venus orbit 1990-08-10; end 1994-10-12
#    - MRO: Mars orbit insertion 2006-03-10
#    - MSL: landing 2012-08-06
#    - ORX: Bennu arrival 2018-12-03; departure 2021-05-10; Earth return
#      2023-09-24
#    - PHSRM: launch 2011-11-08; reentry 2012-01-15 (exclude `former_versions`)
#    - PSYCHE: launch 2023-10-13; Mars flyby 2026; asteroid arrival 2029
#    - SIRTF: launch 2003-08-25 (no planetary approach)
#    - SMAP: launch 2015-01-31 (Earth observation only)
#    - THEMIS: launch 2007-02-17 (Earth magnetosphere only)
#    - MESSENGER: PDS metakernels (`msgr_2015_v02.tm` etc) / Mercury flyby and
#      orbit windows 2008–2015
# 3. No-kernel/unavailable missions to decide later: CLEMENTINE, DART, DS1, GRAIL,
#    HAYABUSA, MGS, MPF, NEAR, NEWHORIZONS, SDU, SELENE, SMART1, SPP, VEX;
#    MESSENGER lives only in PDS archive.
# 4. Generic gaps: DE431/DE441 packaged as opt-in `long-epoch`; older LSK
#    versions/`.pc` files if needed.
#
# ## Validation
#
# Run in the overlay root after every batch:
#
# ```sh
# python3 scripts/check-manifests.py
# python3 scripts/gen-docs.py
# ```
#
# `emerge`/`pkgcheck` remain host-only (see `TASK.md` §3.6).

EAPI=8

DESCRIPTION="Meta package for the SPICE stack: CSPICE, its Python wrapper and the NAIF ephemeris kernels"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/"

LICENSE="metapackage"
SLOT="0"
KEYWORDS="~amd64"

IUSE="satellites gll voyager generic-extra long-epoch apollo artemis bepicolombo cassini-2000-2017 chandra clementine-v01 contour dawn-2011-2015 deepimpact-2005-2010 ds1-v01 europaclipper-2024-2030 exomars2016-ops fido giotto gns-2001-2004 grail-v03 hayabusa-v01 helios hst insight-2018-2022 iue juice-s011 juno-2016-2024 jwst ladee-v03 lpm lro-2009 lucy-2021-2025 lunarorbiter m01-2001-2002 m10 m2 m9 mars2020-2020-2021 maven-2013-2014 mco mer-2003-2018 messenger-2015 mex mgn-1990-1994 mgs-2006-v02 mpl mro-2005-2006 msl-2011-2012 msr near-v01 newhorizons-v11 nozomi orx-2016-2023 phobos88 phoenix phsrm-2011-2012 pioneer10 pioneer11 pioneer12 pioneer6 pioneer8 psyche-2023-2030 rocky7 rosetta sdu-v03 sirtf-2003 smap-2015 stereo tdrss themis-2007-2013 ulysses vega vex-v01 viking"

RDEPEND="
	sci-libs/cspice
	dev-python/spiceypy
	sci-astronomy/spice-kernels
	satellites? ( sci-astronomy/spice-kernels-satellites-all )
	gll? ( sci-astronomy/spice-kernels-gll )
	voyager? ( sci-astronomy/spice-kernels-voyager )
	generic-extra? (
		sci-astronomy/spice-kernels-generic-extra
		sci-astronomy/spice-kernels-planets-extra
		sci-astronomy/spice-kernels-tno
	)
	long-epoch? ( sci-astronomy/spice-kernels-planets-long )
	apollo? ( sci-astronomy/spice-kernels-apollo )
	artemis? ( sci-astronomy/spice-kernels-artemis )
	bepicolombo? ( sci-astronomy/spice-kernels-bepicolombo )
	cassini-2000-2017? ( sci-astronomy/spice-kernels-cassini-2000-2017-set )
	chandra? ( sci-astronomy/spice-kernels-chandra )
	clementine-v01? ( sci-astronomy/spice-kernels-clementine-v01 )
	contour? ( sci-astronomy/spice-kernels-contour )
	dawn-2011-2015? ( sci-astronomy/spice-kernels-dawn-2011-2015-set )
	deepimpact-2005-2010? ( sci-astronomy/spice-kernels-deepimpact-2005-2010-set )
	ds1-v01? ( sci-astronomy/spice-kernels-ds1-v01 )
	europaclipper-2024-2030? ( sci-astronomy/spice-kernels-europaclipper-2024-2030-set )
	exomars2016-ops? ( sci-astronomy/spice-kernels-exomars2016-ops )
	fido? ( sci-astronomy/spice-kernels-fido )
	giotto? ( sci-astronomy/spice-kernels-giotto )
	gns-2001-2004? ( sci-astronomy/spice-kernels-gns-2001-2004-set )
	grail-v03? ( sci-astronomy/spice-kernels-grail-v03 )
	hayabusa-v01? ( sci-astronomy/spice-kernels-hayabusa-v01 )
	helios? ( sci-astronomy/spice-kernels-helios )
	hst? ( sci-astronomy/spice-kernels-hst )
	insight-2018-2022? ( sci-astronomy/spice-kernels-insight-2018-2022-set )
	iue? ( sci-astronomy/spice-kernels-iue )
	juice-s011? ( sci-astronomy/spice-kernels-juice-s011 )
	juno-2016-2024? ( sci-astronomy/spice-kernels-juno-2016-2024-set )
	jwst? ( sci-astronomy/spice-kernels-jwst )
	ladee-v03? ( sci-astronomy/spice-kernels-ladee-v03 )
	lpm? ( sci-astronomy/spice-kernels-lpm )
	lro-2009? ( sci-astronomy/spice-kernels-lro-2009-set )
	lucy-2021-2025? ( sci-astronomy/spice-kernels-lucy-2021-2025-set )
	lunarorbiter? ( sci-astronomy/spice-kernels-lunarorbiter )
	m01-2001-2002? ( sci-astronomy/spice-kernels-m01-2001-2002-set )
	m10? ( sci-astronomy/spice-kernels-m10 )
	m2? ( sci-astronomy/spice-kernels-m2 )
	m9? ( sci-astronomy/spice-kernels-m9 )
	mars2020-2020-2021? ( sci-astronomy/spice-kernels-mars2020-2020-2021-set )
	maven-2013-2014? ( sci-astronomy/spice-kernels-maven-2013-2014-set )
	mco? ( sci-astronomy/spice-kernels-mco )
	mer-2003-2018? ( sci-astronomy/spice-kernels-mer-2003-2018-set )
	messenger-2015? ( sci-astronomy/spice-kernels-messenger-2015-set )
	mex? ( sci-astronomy/spice-kernels-mex )
	mgn-1990-1994? ( sci-astronomy/spice-kernels-mgn-1990-1994-set )
	mgs-2006-v02? ( sci-astronomy/spice-kernels-mgs-2006-v02 )
	mpl? ( sci-astronomy/spice-kernels-mpl )
	mro-2005-2006? ( sci-astronomy/spice-kernels-mro-2005-2006-set )
	msl-2011-2012? ( sci-astronomy/spice-kernels-msl-2011-2012-set )
	msr? ( sci-astronomy/spice-kernels-msr )
	near-v01? ( sci-astronomy/spice-kernels-near-v01 )
	newhorizons-v11? ( sci-astronomy/spice-kernels-newhorizons-v11 )
	nozomi? ( sci-astronomy/spice-kernels-nozomi )
	orx-2016-2023? ( sci-astronomy/spice-kernels-orx-2016-2023-set )
	phobos88? ( sci-astronomy/spice-kernels-phobos88 )
	phoenix? ( sci-astronomy/spice-kernels-phoenix )
	phsrm-2011-2012? ( sci-astronomy/spice-kernels-phsrm-2011-2012-set )
	pioneer10? ( sci-astronomy/spice-kernels-pioneer10 )
	pioneer11? ( sci-astronomy/spice-kernels-pioneer11 )
	pioneer12? ( sci-astronomy/spice-kernels-pioneer12 )
	pioneer6? ( sci-astronomy/spice-kernels-pioneer6 )
	pioneer8? ( sci-astronomy/spice-kernels-pioneer8 )
	psyche-2023-2030? ( sci-astronomy/spice-kernels-psyche-2023-2030-set )
	rocky7? ( sci-astronomy/spice-kernels-rocky7 )
	rosetta? ( sci-astronomy/spice-kernels-rosetta )
	sdu-v03? ( sci-astronomy/spice-kernels-sdu-v03 )
	sirtf-2003? ( sci-astronomy/spice-kernels-sirtf-2003-set )
	smap-2015? ( sci-astronomy/spice-kernels-smap-2015-set )
	stereo? ( sci-astronomy/spice-kernels-stereo )
	tdrss? ( sci-astronomy/spice-kernels-tdrss )
	themis-2007-2013? ( sci-astronomy/spice-kernels-themis-2007-2013-set )
	ulysses? ( sci-astronomy/spice-kernels-ulysses )
	vega? ( sci-astronomy/spice-kernels-vega )
	vex-v01? ( sci-astronomy/spice-kernels-vex-v01 )
	viking? ( sci-astronomy/spice-kernels-viking )
"

S="${WORKDIR}"

src_install() {
	cat > "${T}/README" <<-EOF || die
	This meta package installs the CSPICE toolkit, the SpiceyPy Python
	wrapper and the NAIF core kernels. Optional USE flags pull the kernel
	groups: satellites (spice-kernels-satellites-all), gll (Galileo mission
	kernels), voyager (Voyager mission kernels) and generic-extra (PCK/FK,
	star catalogs, small-body SPKs, planetary/TNO SPKs and DSK shape models).
	Kernels are installed
	under /usr/share/spice/kernels and are available to any SPICE-based tool.
	EOF
	dodoc "${T}/README"
}
