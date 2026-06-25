#!/bin/bash
# Copyright IBM Corp. 2026
# SPDX-License-Identifier: MPL-2.0

set -euo pipefail

if [[ $# -ne 4 ]]; then
    echo "Usage: $0 <id> <num_jobs> <cpu> <mem>"
    echo "Example: $0 test 10 1000 4000"
    exit 1
fi

id="$1"
num_jobs="$2"
cpu="$3"
mem="$4"

mkdir -p $PWD/jobs

for ((index=0; index<num_jobs; index++)); do
  filename="${id}_${index}.nomad.hcl"

  cat > $PWD/jobs/$filename <<EOF
job "${id}_${index}" {
  type = "batch"

  meta {
    id = "${id}"
  }

  group "group" {
    task "sleep" {
      driver = "docker"

      resources {
        cpu    = ${cpu}
        memory = ${mem}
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
