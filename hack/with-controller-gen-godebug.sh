#!/usr/bin/env bash

set -euo pipefail

compat_setting=${CONTROLLER_GEN_GODEBUG:-}
current_godebug=${GODEBUG:-}

# Only apply explicit overrides. Go 1.27 rejects the old gotypesalias=0 default.
if [[ -n "${compat_setting}" ]]; then
	setting_name=${compat_setting%%=*}
	if [[ ",${current_godebug}," != *",${setting_name}="* ]]; then
		if [[ -n "${current_godebug}" ]]; then
			current_godebug="${current_godebug},${compat_setting}"
		else
			current_godebug="${compat_setting}"
		fi
	fi
	export GODEBUG="${current_godebug}"
fi

exec "$@"
