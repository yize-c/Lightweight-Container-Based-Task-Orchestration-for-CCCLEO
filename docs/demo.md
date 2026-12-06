# Demo & Presentation

[Home](../README.md) · [Logbook](logbook.md) · [Project Proposal](proposal.md) · [Project Updates](updates.md) · **Demo & Presentation** · [Project Report](report.md) · [Code](code.md)

---

## Final presentation — due Dec 4, 2026

*In progress.* Video presentation (about 15 minutes) covering:

- The problem: running tasks on a testbed with slow, unreliable links
- System design: controller, worker, push vs pull, the job format
- Experiment setup with `tc/netem` and the analytical model
- Results for all four research questions: push vs pull, resource use
  vs K3s, job spec vs Kubernetes YAML, image caching
- Design choices and limitations, and what it all means for CCCLEO

Video and slides will be linked here.

## Demo

*Planned.* A short screen recording of the system running: submitting
jobs, the worker running them, and `/metrics` updating.

To try it yourself, see [Code](code.md).
