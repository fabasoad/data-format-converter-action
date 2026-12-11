#!/usr/bin/env sh

SCRIPT_PATH=$(realpath "$0")
SRC_DIR_PATH=$(dirname "$SCRIPT_PATH")
LIB_DIR_PATH="${SRC_DIR_PATH}/lib"

. "${LIB_DIR_PATH}/logging.sh"

main() {
  input_from="${1}"
  input_to="${2}"
  input_yq_version="${3}"

  use_installed_yq="false"
  if command -v yq >/dev/null 2>&1; then
    yq_path="$(command -v yq)"
    # mikefarah/yq prints e.g.:
    #   yq (https://github.com/mikefarah/yq/) version v4.54.3
    # Older releases print "yq version 4.44.3" without the "v" prefix.
    installed_yq_version="$(yq --version 2>/dev/null \
      | sed -n 's/.*version v\{0,1\}\([0-9][0-9A-Za-z.-]*\).*/v\1/p' \
      | head -n 1)"
    if [ -z "${installed_yq_version}" ]; then
      log_info "yq is found at ${yq_path}, but its version could not be determined. Executing installation of ${input_yq_version}."
    elif [ "${input_yq_version}" = "latest" ]; then
      use_installed_yq="true"
      log_info "yq ${installed_yq_version} is found at ${yq_path}. Installation skipped."
    elif [ "${installed_yq_version}" = "${input_yq_version}" ]; then
      use_installed_yq="true"
      log_info "yq ${installed_yq_version} is found at ${yq_path} and matches the requested version. Installation skipped."
    else
      log_info "yq ${installed_yq_version} is found at ${yq_path}, but ${input_yq_version} is requested. Executing installation."
    fi
  else
    log_info "yq is not found. Executing installation."
  fi
  echo "use-installed-yq=${use_installed_yq}" >> "$GITHUB_OUTPUT"

  bin_dir="yq_$(date +%s)"
  echo "bin-dir=${bin_dir}" >> "$GITHUB_OUTPUT"

  # Convert Windows-style path into Unix-style path:
  # D:\data\test.xml > /d/data/test.xml
  workspace="${GITHUB_WORKSPACE}"
  if [ "${RUNNER_OS}" = "Windows" ]; then
    workspace="$(cygpath -u "${workspace}")"
  fi

  bin_path="${workspace}/${bin_dir}"
  echo "bin-path=${bin_path}" >> "$GITHUB_OUTPUT"
}

main "$@"
