# Project Report

[Home](../README.md) · [Logbook](logbook.md) · [Project Proposal](proposal.md) · [Project Updates](updates.md) · [Demo & Presentation](demo.md) · **Project Report** · [Code](code.md)

---

*Due December 14, 2026. The final report (PDF) will be posted here.*

## Planned outline

1. Introduction: CCCLEO and why a lightweight orchestrator
2. Related work: Kubernetes/K3s, lightweight edge orchestration, push vs
   pull task distribution
3. System design: controller, worker, job states, duplicate guard
4. Methodology: network emulation with `tc/netem`, workload, metrics,
   analytical model
5. Results: push vs pull (delay, packet loss, outages; model vs
   measurement), resource use vs K3s, job spec vs Kubernetes YAML,
   image caching estimate
6. Discussion: when to use push or pull, limits of this study
7. Conclusion and future work
8. Appendix: contributions statement

## Results so far

| Question | Where |
|---|---|
| 1. Push vs pull | [Midterm Update](updates.md#midterm-update--nov-16-2026), raw data in [experiments/results/](../experiments/results/) |
| 2. Resource use vs K3s | [footprint.csv](../experiments/results/footprint.csv), [k3s_jobs.csv](../experiments/results/k3s_jobs.csv) |
| 3. Job spec vs Kubernetes YAML | [config-comparison.md](../experiments/config-comparison.md) |
| 4. Image caching | [image-caching.md](../experiments/image-caching.md) |
