# Image caching estimate (research question 4)

How much does caching container images help on slow links?
**A lot**: on a 500 kbps link, a job whose image is not on the node yet
can wait minutes for the download, while a cached image starts in about
1 s (the fixed cost measured in the experiments).

This is an estimate, not a measurement: all experiments used a small
image that was already on the worker, so no download time was included.

## Formula

```
download time ≈ image size (MB) × 8 / bandwidth (Mbps)
```

It ignores registry round trips and compression, so real times are a
little longer on high-latency links.

## Estimated download time

| Image | Size (MB, approx.) | 500 kbps | 5 Mbps | 50 Mbps |
|---|---|---|---|---|
| cccleo-testjob (this project) | 2 | 32 s | 3.2 s | 0.3 s |
| alpine | 3.5 | 56 s | 5.6 s | 0.6 s |
| ubuntu | 30 | 8.0 min | 48 s | 4.8 s |
| python:3.12-slim | 45 | 12 min | 1.2 min | 7.2 s |

Sizes are typical compressed download sizes and change between versions.
500 kbps is the limited-bandwidth case from the project description.

## What this means for CCCLEO

- With a cached image, a job takes ~1 s to start; a 45 MB image on a
  500 kbps link adds ~12 min, hundreds of times longer.
- A download that long may be cut off by an outage, so the job
  may fail and retry the download again.
- Ways to avoid it: pull images ahead of time while the link is good,
  keep images small (this project's test image is built `FROM scratch`),
  share base layers between images, or run a registry mirror close to
  the nodes.
