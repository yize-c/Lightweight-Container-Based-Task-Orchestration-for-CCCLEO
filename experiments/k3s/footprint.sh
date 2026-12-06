#!/usr/bin/env bash
# Research question 2: how much CPU and memory does each system use?
#   A) this project: controller + 1 worker (docker compose)
#   B) K3s: 1 server + 1 agent (k3d runs K3s inside Docker)
# Both are measured idle with `docker stats`, then the same test job is
# run 5 times on each to compare how long one job takes.
#
#   cd experiments/k3s && ./footprint.sh
# Output: ../results/footprint.csv and ../results/k3s_jobs.csv
set -euo pipefail
export MSYS_NO_PATHCONV=1
cd "$(dirname "$0")"

SAMPLES=${SAMPLES:-12}   # docker stats samples per system
EVERY=${EVERY:-5}        # seconds between samples
SETTLE=${SETTLE:-60}     # seconds to wait after start before measuring
RUNS=${RUNS:-5}          # test jobs per system
OUT=../results
mkdir -p "$OUT"
echo "system,container,sample,cpu_pct,mem_mib" > "$OUT/footprint.csv"
echo "system,run,seconds" > "$OUT/k3s_jobs.csv"

now() { date +%s.%N; }
elapsed() { awk -v a="$1" -v b="$(now)" 'BEGIN { printf "%.2f", b - a }'; }  # no bc in Git Bash

# "12.5MiB / 7.6GiB" -> 12.5 (MiB)
to_mib() {
  echo "$1" | awk '{ v=$1+0; u=$1; gsub(/[0-9.]/,"",u)
    if (u=="GiB") v*=1024; else if (u=="KiB") v/=1024; else if (u=="B") v/=1048576
    printf "%.1f", v }'
}

sample() {  # sample <system> <container> <container> ...
  local sys=$1; shift
  for i in $(seq 1 "$SAMPLES"); do
    docker stats --no-stream --format '{{.Name}}|{{.CPUPerc}}|{{.MemUsage}}' "$@" |
    while IFS='|' read -r name cpu mem; do
      echo "$sys,$name,$i,${cpu%\%},$(to_mib "${mem%% / *}")" >> "$OUT/footprint.csv"
    done
    sleep "$EVERY"
  done
}

# ---- A) this project ----
echo "== A) controller + worker"
MODE=pull docker compose -f ../docker-compose.yml up -d --build >/dev/null 2>&1
sleep "$SETTLE"
sample orchestrator experiments-controller-1 experiments-worker1-1
for r in $(seq 1 "$RUNS"); do
  t0=$(now)
  id=$(curl -sf -X POST http://localhost:8080/jobs \
         -d '{"image":"cccleo-testjob:local","max_retries":2}' | sed 's/.*"id":"\([^"]*\)".*/\1/')
  until curl -sf "http://localhost:8080/jobs/$id" | grep -q '"status":"succeeded"'; do sleep 0.2; done
  echo "orchestrator,$r,$(elapsed "$t0")" >> "$OUT/k3s_jobs.csv"
done
docker compose -f ../docker-compose.yml down >/dev/null 2>&1

# ---- B) K3s ----
echo "== B) K3s (k3d: 1 server + 1 agent)"
k3d cluster create cmp --agents 1 --no-lb --wait >/dev/null
sleep "$SETTLE"
sample k3s k3d-cmp-server-0 k3d-cmp-agent-0
k3d image import cccleo-testjob:local -c cmp >/dev/null
for r in $(seq 1 "$RUNS"); do
  t0=$(now)
  name=$(kubectl create -f testjob.yaml -o name)
  kubectl wait --for=condition=complete --timeout=180s "$name" >/dev/null
  echo "k3s,$r,$(elapsed "$t0")" >> "$OUT/k3s_jobs.csv"
done
kubectl get jobs
k3d cluster delete cmp >/dev/null

# ---- summary ----
echo
echo "Idle footprint (mean of $SAMPLES samples):"
awk -F, 'NR>1 { c[$1","$2]+=$4; m[$1","$2]+=$5; n[$1","$2]++ }
  END { for (k in n) printf "  %-40s CPU %5.2f %%   memory %7.1f MiB\n", k, c[k]/n[k], m[k]/n[k] }' \
  "$OUT/footprint.csv" | sort
echo "Time per job (s):"
awk -F, 'NR>1 { s[$1]+=$3; n[$1]++ } END { for (k in n) printf "  %-14s %.2f s (mean of %d)\n", k, s[k]/n[k], n[k] }' \
  "$OUT/k3s_jobs.csv"
