# Dynamic Priority Queue

The provided server config can be run in dev mode via `nomad agent -dev -config /path/to/examples/dynamic_priority/server_config.hcl`

Use generate.sh to generate some test jobs. The first argument should be
the unique ID for that job and the second is the number of batch jobs to generate.

Ex. `./generate foo 10 10000 50000` and `./generate bar 10 10000 50000`

then run `for job in ./jobs/*; do nomad job run -detach $job; done`

Note: In order to adequately test the Dynamic Batch Queue, run jobs that
reserve a lot of resources to mimic a busy or resource contrained cluster.
