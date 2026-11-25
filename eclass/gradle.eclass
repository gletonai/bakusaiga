# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# Carried in the bakusaiga overlay from the FireBurn overlay, where Mike Lothian
# wrote it for dev-util/ghidra. The copyright and @MAINTAINER line below are the
# original author's; this copy is maintained by the bakusaiga maintainer.

# @ECLASS: gradle.eclass
# @MAINTAINER:
# Mike Lothian <mike@fireburn.co.uk>
# @SUPPORTED_EAPIS: 8
# @BLURB: Build with Gradle offline, from artifacts listed in the ebuild
# @DESCRIPTION:
# Serves the Maven artifacts listed in GRADLE_DEPS back to Gradle from a
# repository assembled in ${T}, so a build resolves nothing over the
# network. Generate the list with scripts/gradle-deps.py.
#
# @EXAMPLE:
# @CODE
# GRADLE_DEPS="
# 	org.ow2.asm:asm:9.6:asm-9.6.jar
# 	org.ow2.asm:asm:9.6:asm-9.6.pom
# "
# GRADLE_SLOT="9.7.0"
#
# inherit gradle
#
# SRC_URI="https://example.org/${P}.tar.gz ${GRADLE_DEP_URIS}"
#
# src_compile() {
# 	egradle assemble
# }
# @CODE

case ${EAPI} in
	8) ;;
	*) die "${ECLASS}: EAPI ${EAPI:-0} not supported" ;;
esac

if [[ -z ${_GRADLE_ECLASS} ]]; then
_GRADLE_ECLASS=1

inherit edo multiprocessing

# @ECLASS_VARIABLE: GRADLE_DEPS
# @DEFAULT_UNSET
# @PRE_INHERIT
# @DESCRIPTION:
# The Maven artifacts the build resolves, one per line. Empty means resolve
# online instead, which only a live ebuild may do, from src_unpack. Each
# entry is:
# @CODE
# group:artifact:version:filename[:repository]
# @CODE
# The filename is as the repository serves it; every .pom, .module and .jar
# a build reads needs listing. The repository is "central" (the default),
# "plugins" or "google".
# An entry may be prefixed "flag@" to make it conditional on a USE flag, e.g.
# "jython@org.python:jython-standalone:2.7.4:jython-standalone-2.7.4.jar". Gate the
# artifacts of every optional module an ebuild drops, so a default build neither
# downloads nor serves them.

# @ECLASS_VARIABLE: GRADLE_SLOT
# @DEFAULT_UNSET
# @PRE_INHERIT
# @DESCRIPTION:
# The dev-java/gradle-bin slot to build with.

# @ECLASS_VARIABLE: GRADLE_FLATDIRS
# @DEFAULT_UNSET
# @DESCRIPTION:
# Directories of loose jars to offer as Gradle flatDir repositories. List
# every directory the build passes to flatDir, including ones over jars
# that ship in its own tarball: its own are replaced along with the rest.

# @ECLASS_VARIABLE: GRADLE_DEP_URIS
# @OUTPUT_VARIABLE
# @DESCRIPTION:
# The SRC_URI fragment for GRADLE_DEPS, set when the eclass is inherited.

# @FUNCTION: _gradle_repo_base
# @USAGE: <repository name>
# @INTERNAL
# @DESCRIPTION:
# Base URL of a repository a GRADLE_DEPS entry can name.
_gradle_repo_base() {
	case ${1} in
		central|"") echo "https://repo1.maven.org/maven2" ;;
		plugins) echo "https://plugins.gradle.org/m2" ;;
		google) echo "https://dl.google.com/dl/android/maven2" ;;
		*) die "${ECLASS}: unknown repository ${1}" ;;
	esac
}

# @FUNCTION: _gradle_dep_flag
# @USAGE: <entry>
# @INTERNAL
# @DESCRIPTION:
# The USE flag a GRADLE_DEPS entry is conditional on, or nothing. This is pure
# string handling: use() is not permitted in eclass global scope, which is where
# SRC_URI must be assembled.
_gradle_dep_flag() {
	[[ ${1} == *@* ]] && printf '%s' "${1%%@*}"
	return 0
}

# @FUNCTION: _gradle_dep_dep
# @USAGE: <entry>
# @INTERNAL
# @DESCRIPTION:
# A GRADLE_DEPS entry with any flag prefix removed.
_gradle_dep_dep() {
	printf '%s' "${1#*@}"
}

# @FUNCTION: _gradle_set_dep_uris
# @INTERNAL
# @DESCRIPTION:
# Fills GRADLE_DEP_URIS from GRADLE_DEPS.
_gradle_set_dep_uris() {
	local entry group artifact version file repo parts oldifs=${IFS}
	GRADLE_DEP_URIS=

	for entry in ${GRADLE_DEPS}; do
		local flag=$(_gradle_dep_flag "${entry}")
		entry=$(_gradle_dep_dep "${entry}")
		# a here-string would write to /tmp, which metadata generation denies
		IFS=':'
		parts=( ${entry} )
		IFS=${oldifs}
		[[ ${#parts[@]} -ge 4 ]] ||
			die "${ECLASS}: malformed GRADLE_DEPS entry: ${entry}"
		group=${parts[0]} artifact=${parts[1]} version=${parts[2]}
		file=${parts[3]} repo=${parts[4]:-central}

		local uri=" $(_gradle_repo_base "${repo}")/${group//.//}/${artifact}/${version}/${file} -> ${group}-${file}"

		# Portage evaluates the conditional itself, so an artifact belonging to a
		# module that is switched off is never fetched in the first place.
		if [[ -n ${flag} ]]; then
			GRADLE_DEP_URIS+=" ${flag}? (${uri} )"
		else
			GRADLE_DEP_URIS+="${uri}"
		fi
	done
}

_gradle_set_dep_uris

# @FUNCTION: _gradle_set_java_home
# @INTERNAL
# @DESCRIPTION:
# Keeps Gradle and the JVMs it forks inside the build directory.
_gradle_set_java_home() {
	export GRADLE_USER_HOME="${T}/gradle-home"
	mkdir -p "${GRADLE_USER_HOME}" || die

	# the JVM takes user.home from the password database, not HOME, and
	# _JAVA_OPTIONS reaches the JVMs a build forks where GRADLE_OPTS does not
	export _JAVA_OPTIONS="${_JAVA_OPTIONS-} -Duser.home=${GRADLE_USER_HOME} -Djava.io.tmpdir=${T}"
}

# @FUNCTION: gradle_setup_offline_repo
# @DESCRIPTION:
# Assembles the repository in ${T} and the init script pointing at it.
# Called by egradle.
gradle_setup_offline_repo() {
	debug-print-function ${FUNCNAME} "$@"

	[[ -n ${_GRADLE_REPO_READY} ]] && return

	local repo="${T}/gradle-repo"
	local entry group artifact version file dir parts oldifs=${IFS}
	local -A artifact_versions=() artifact_has_jar=() artifact_group=() artifact_name=()
	local distdir=${PORTAGE_ACTUAL_DISTDIR:-${DISTDIR}}

	if [[ -z ${GRADLE_DEPS//[[:space:]]/} ]]; then
		_gradle_set_java_home
		_GRADLE_REPO_READY=1
		_GRADLE_ONLINE=1
		einfo "No GRADLE_DEPS listed, letting the build resolve its own"
		return
	fi

	for entry in ${GRADLE_DEPS}; do
		local flag=$(_gradle_dep_flag "${entry}")
		# runs in a phase, where use() is allowed; keeps the repository in step
		# with the conditional SRC_URI above
		if [[ -n ${flag} ]] && ! use "${flag}"; then
			continue
		fi
		entry=$(_gradle_dep_dep "${entry}")
		IFS=':'
		parts=( ${entry} )
		IFS=${oldifs}
		group=${parts[0]} artifact=${parts[1]} version=${parts[2]} file=${parts[3]}
		dir="${repo}/${group//.//}/${artifact}/${version}"
		mkdir -p "${dir}" || die
		# copied, not linked: Gradle makes what it serves writable
		cp --reflink=auto "${distdir}/${group}-${file}" "${dir}/${file}" || die
		chmod u+w "${dir}/${file}" || die
		artifact_versions["${dir%/*}"]+="${version}"$'\n'
		artifact_group["${dir%/*}"]=${group}
		artifact_name["${dir%/*}"]=${artifact}
		[[ ${file} == *.jar ]] && artifact_has_jar["${dir%/*}"]=1
	done

	# Gradle resolves version ranges (e.g. gson:[2.9.1,3.0)) through
	# maven-metadata.xml. Write one per artifact from the versions actually
	# served, preferring versions that ship a jar so a range cannot select a
	# pom-only version with no binary behind it.
	local adir v latest versions jar_versions
	for adir in "${!artifact_versions[@]}"; do
		versions=$(printf '%s\n' "${artifact_versions[${adir}]%$'\n'}" | sort -Vu)
		if [[ -n ${artifact_has_jar[${adir}]:-} ]]; then
			jar_versions=
			while IFS= read -r v; do
				[[ -f ${adir}/${v}/${artifact_name[${adir}]}-${v}.jar ]] &&
					jar_versions+="${v}"$'\n'
			done <<< "${versions}"
			versions=${jar_versions%$'\n'}
		fi
		[[ -n ${versions} ]] || continue
		latest=$(printf '%s\n' "${versions}" | sort -V | tail -n 1)
		{
			printf '<?xml version="1.0" encoding="UTF-8"?>\n'
			printf '<metadata>\n'
			printf '    <groupId>%s</groupId>\n' "${artifact_group[${adir}]}"
			printf '    <artifactId>%s</artifactId>\n' "${artifact_name[${adir}]}"
			printf '    <versioning>\n'
			printf '        <latest>%s</latest>\n' "${latest}"
			printf '        <release>%s</release>\n' "${latest}"
			printf '        <versions>\n'
			printf '%s\n' "${versions}" | sort -V | while IFS= read -r v; do
				printf '            <version>%s</version>\n' "${v}"
			done
			printf '        </versions>\n'
			printf '        <lastUpdated>%s</lastUpdated>\n' "$(date -u +%Y%m%d%H%M%S)"
			printf '    </versioning>\n'
			printf '</metadata>\n'
		} > "${adir}/maven-metadata.xml" || die
	done

	local flatdirs=
	local d
	for d in ${GRADLE_FLATDIRS}; do
		flatdirs+="            flatDir { dirs '${d}' }"$'\n'
	done

	# PREFER_SETTINGS makes Gradle ignore the repositories a project declares
	# for itself. Do not pass --offline as well: it refuses any repository
	# Gradle has not already cached, including a local one.
	cat > "${T}/gradle-offline.gradle" <<-EOF || die
		beforeSettings { settings ->
		    settings.pluginManagement {
		        repositories {
		            clear()
		            maven { url = uri('file://${repo}') }
		        }
		    }
		    settings.dependencyResolutionManagement {
		        repositoriesMode = org.gradle.api.initialization.resolve.RepositoriesMode.PREFER_SETTINGS
		        repositories {
		            maven { url = uri('file://${repo}') }
		${flatdirs}        }
		    }
		}
	EOF

	_gradle_set_java_home

	_GRADLE_REPO_READY=1
	einfo "Offline Maven repository with $(echo ${GRADLE_DEPS} | wc -w) artifacts at ${repo}"
}

# @FUNCTION: gradle_resolve_online
# @USAGE: [<gradle arguments>]
# @DESCRIPTION:
# Resolves everything the build declares into the Gradle home it then runs
# from. For a live ebuild, from src_unpack: the one phase portage leaves
# the network available in.
gradle_resolve_online() {
	debug-print-function ${FUNCNAME} "$@"

	gradle_setup_offline_repo

	cat > "${T}/gradle-resolve.gradle" <<-'EOF' || die
		allprojects {
		    tasks.register("gentooResolveAll") {
		        doLast {
		            configurations.findAll { it.canBeResolved }.each { c ->
		                try {
		                    c.resolve()
		                } catch (Exception e) {
		                    logger.lifecycle("could not resolve ${c.name}: ${e.message}")
		                }
		            }
		        }
		    }
		}
	EOF

	egradle --init-script "${T}/gradle-resolve.gradle" gentooResolveAll "$@"
}

# @FUNCTION: egradle
# @USAGE: <gradle arguments>
# @DESCRIPTION:
# Runs Gradle against the repository gradle_setup_offline_repo built.
egradle() {
	debug-print-function ${FUNCNAME} "$@"

	[[ -n ${GRADLE_SLOT} ]] || die "${ECLASS}: GRADLE_SLOT is not set"

	gradle_setup_offline_repo

	local gradle="${BROOT}/usr/bin/gradle-bin-${GRADLE_SLOT}"
	[[ -x ${gradle} ]] || gradle="${BROOT}/usr/share/gradle-bin-${GRADLE_SLOT}/bin/gradle"
	[[ -x ${gradle} ]] ||
		die "${ECLASS}: no dev-java/gradle-bin:${GRADLE_SLOT} installed"

	local args=(
		--no-daemon
		--console=plain
		--max-workers="$(makeopts_jobs)"
	)
	[[ -z ${_GRADLE_ONLINE} ]] &&
		args+=( --init-script "${T}/gradle-offline.gradle" )

	edo "${gradle}" "${args[@]}" "$@"
}

fi
