# Dynamic Priority Queue

The provided server config can be run in dev mode via:

```
nomad agent -dev -config /path/to/examples/dynamic_priority/server_config.hcl
```

Use `generate.sh [options] <id> <num_jobs> <cpu> <mem>` to generate some test jobs:

 - `id`: Job ID
 - `num_jobs`: How many jobspecs to generate
 - `cpu`: Max MHz each job should require
 - `mem`: Max MB of memory each job should require

Ex. `./generate foo 10 10000 50000` and `./generate bar 10 10000 50000`

then run `for job in ./jobs/*; do nomad job run -detach $job; done`

Note: In order to adequately test the Dynamic Batch Queue, run jobs that
reserve a lot of resources to mimic a busy or resource contrained cluster.
