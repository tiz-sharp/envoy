#!/usr/bin/env bash
# Runs inside the upstream build container (ci/run_envoy_docker.sh), which execs one command.
#   format: format and spelling checks.
#   build:  release binary (-c opt, as upstream's distroless-dev images) and the changed code's
#           tests, sharing one output base and the disk cache in /build.

set -euo pipefail

case "${1:-}" in
format)
  bazel run //tools/code_format:check_format -- check
  bazel run //tools/spelling:check_spelling_pedantic -- check
  ;;
build)
  bazel=(bazel --output_base=/build/base)
  opts=(-c opt --jobs=4 --disk_cache=/build/cache)
  "${bazel[@]}" build "${opts[@]}" //source/exe:envoy-static.stripped
  "${bazel[@]}" test "${opts[@]}" --test_output=errors \
    //test/common/http/http1:balsa_parser_test \
    //test/common/http/http1:codec_impl_test \
    //test/common/http:utility_test \
    //test/integration:websocket_integration_test
  cp -L bazel-bin/source/exe/envoy-static.stripped /build/envoy
  ;;
*)
  echo "usage: $0 format|build" >&2
  exit 2
  ;;
esac
