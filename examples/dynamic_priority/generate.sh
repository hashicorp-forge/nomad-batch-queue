#!/bin/bash
# Copyright IBM Corp. 2026
# SPDX-License-Identifier: MPL-2.0

set -euo pipefail

OUTPUT_DIR="$PWD"
NUM_TENANTS=1
STRICT=false

usage() {
    echo "Usage: $0 [options] <tenant_id> <num_jobs> <cpu> <mem>"
    echo "Example: $0 test 10 1000 4000"
    echo "Options:"
    echo "  -o <output_dir>   Output directory (default: current directory)"
    echo "  -p                Include random priority in jobs"
    echo "  -s                Use strict resource allocation for all jobs"
    echo "  -t <num_tenants>  Number of tenants with tenant_id prefix (default: 1)"
    echo "  -h                Show this help message"
    exit 1
}

while getopts "o:t:psh" opt; do
    case $opt in
        o) OUTPUT_DIR="$OPTARG" ;;
        p) WITH_PRIORITY=true ;;
        s) STRICT=true ;;
        t) NUM_TENANTS="$OPTARG" ;;
        h) usage ;;
        *) usage ;;
    esac
done
shift $((OPTIND-1))


if [[ $# -ne 4 ]]; then
  usage
fi

id="$1"
num_jobs="$2"
cpu="$3"
mem="$4"

mkdir -p "$OUTPUT_DIR/jobs"

for ((j=0; j<NUM_TENANTS; j++)); do
  if [[ $j -eq 0 ]]; then
    tenant="${id}"
  else
    tenant="${id}_${j}"
  fi
  for ((index=0; index<num_jobs; index++)); do
    filename="${tenant}_${index}.nomad.hcl"

  cat > "$OUTPUT_DIR/jobs/$filename" <<EOF
job "${tenant}_${index}" {
  type = "batch"

  meta {
    id = "${tenant}"
  }

  group "group" {
    $([[ -n "${WITH_PRIORITY:-}" ]] && echo priority = $((1 + RANDOM % 100)))
    task "sleep" {
      driver = "docker"

      resources {
        cpu    = $([[ -n "${STRICT:-}" ]] && echo $((10 + RANDOM % (cpu - 10 + 1))) || echo $((cpu)))
        memory = $([[ -n "${STRICT:-}" ]] && echo $((10 + RANDOM % (mem - 10 + 1))) || echo $((mem)))
      }

      config {
        image = "alpine:latest"
        command = "sleep"
        args = ["30s"]
      }
    }
  }
}
EOF

  done
done
