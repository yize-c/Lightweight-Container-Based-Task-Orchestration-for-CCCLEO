# Demo & Presentation

[Home](../README.md) · [Logbook](logbook.md) · [Project Proposal](proposal.md) · [Project Updates](updates.md) · **Demo & Presentation** · [Project Report](report.md) · [Code](code.md)

---

## Final presentation — due Dec 4, 2026

**Video:** [Watch the presentation on YouTube](https://youtu.be/_l70k_K7Iyo) (about 15 minutes)

It covers:

- The problem: running tasks on a testbed with slow, unreliable links
- System design: controller, worker, push vs pull, the job format
- Experiment setup with `tc/netem` and the analytical model
- Results for all four research questions: push vs pull, resource use
  vs K3s, job spec vs Kubernetes YAML, image caching
- Design choices and limitations, and what it all means for CCCLEO

## Demo

**Video:** [Watch the demo on YouTube](https://youtu.be/lSK0s3GXfuM)

A short screen recording of the system: submitting a job, the worker
picking it up and starting the container, and the result coming back.

To try it yourself, see [Code](code.md).
