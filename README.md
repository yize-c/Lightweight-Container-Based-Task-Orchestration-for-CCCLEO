# Lightweight Container-Based Task Orchestration for CCCLEO

**A course project for CSC 579 (Fall 2026) @ UVic**
by Yi-Ze Chen

**Home** · [Logbook](docs/logbook.md) · [Project Proposal](docs/proposal.md) · [Project Updates](docs/updates.md) · [Demo & Presentation](docs/demo.md) · [Project Report](docs/report.md) · [Code](docs/code.md)

*Last updated: December 5, 2026*

---

## Project topic

The [CCCLEO testbed](https://onlineacademiccommunity.uvic.ca/cccleo/)
links computers across Canada over a low-Earth-orbit satellite network.
Its nodes range from VMs to small ARM devices, and its links can be slow,
lossy, or briefly cut off. Full orchestrators such as Kubernetes or K3s
are heavy for a testbed like this.

This project builds a small Go controller and worker agent that run
tasks as Docker containers, and compares two ways of handing out work:

- **Push**: the controller sends each job to a worker.
- **Pull**: each worker asks the controller for work every few seconds.

## Research questions

1. **Push vs pull** (main question): how do they compare in **latency**
   and **task completion** when the network gets worse (added delay,
   packet loss, temporary outages)?
2. **Resource use**: how much CPU and memory does this system need
   compared with K3s?
3. **Configuration**: can a small JSON job spec replace Kubernetes-style
   configuration?
4. **Image caching**: how much does it help on slow links?

## Approach

For question 1, two methods checked against each other:

1. **Emulation + measurement**: controller and worker run in separate
   containers; Linux `tc/netem` degrades the worker's link; the same
   workload runs under 10 network profiles in both modes.
2. **Analytical model**: simple formulas predict the latency of each
   mode; the predictions are compared with the measurements.

Question 2 is measured with `docker stats` against K3s (run with k3d),
question 3 is a side-by-side comparison with a Kubernetes Job, and
question 4 is an estimate from image size and bandwidth.

## Project info

| | |
|---|---|
| Student | Yi-Ze Chen |
| Course | CSC 579, Fall 2026, University of Victoria |
| Current phase | Final report (Dec 2026) |
| Final presentation | [Video](https://youtu.be/_l70k_K7Iyo) · [Demo](https://youtu.be/lSK0s3GXfuM) |
| Final report | December 14, 2026 |
| Source code | this repository ([how to run](docs/code.md)) |

## Latest news

- **Dec 5** — All four research questions answered: K3s idle memory is
  ~110× this system's ([results](experiments/results/footprint.csv)),
  a job takes 1 line of JSON vs 13 lines of Kubernetes YAML
  ([comparison](experiments/config-comparison.md)), and a 45 MB image
  takes ~12 min to download at 500 kbps ([estimate](experiments/image-caching.md)).
- **Nov 14** — Network emulation experiments done; the model predicted
  where pull catches up with push (~1 s of extra round-trip time), and
  the experiment confirmed it. See [Midterm Update](docs/updates.md#midterm-update--nov-16-2026).
- **Nov 2** — Controller/worker prototype working end to end.
- **Oct 9** — [Project proposal](docs/proposal.md) submitted.
