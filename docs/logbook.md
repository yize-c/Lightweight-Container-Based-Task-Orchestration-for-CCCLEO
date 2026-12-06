# Logbook

[Home](../README.md) · **Logbook** · [Project Proposal](proposal.md) · [Project Updates](updates.md) · [Demo & Presentation](demo.md) · [Project Report](report.md) · [Code](code.md)

---

**Week of Sep 21, 2026**
- Chose instructor-offered project idea #2: lightweight container-based task orchestration for the CCCLEO testbed
- Submitted the project topic (Sep 21)

**Week of Oct 5, 2026**
- Wrote and submitted the project proposal (Oct 9): research questions, architecture, tools, timeline

**Week of Oct 19, 2026**
- Created the GitHub repository and posted the proposal (Oct 21)
- Submitted Project Update 1 (Oct 22)

**Week of Oct 26, 2026**
- Built the first controller/worker prototype in Go: REST API, job store, pull and push scheduling, retries, `/metrics` (Nov 1)
- Tested the full flow locally: submit job → worker runs container → result reported

**Week of Nov 2, 2026**
- Simplified the code: removed CPU/memory sampling and worker labels, merged the "assigned" state into "running"
- First pull vs push test (5 jobs, 1 worker): push 474 ms vs pull 2850 ms scheduling delay (not yet a fair comparison: pull ran one job at a time, push ran all at once)
- Submitted Project Update 2 (Nov 5)

**Week of Nov 9, 2026**
- Built the experiment setup: controller and worker in separate Docker containers, `tc/netem` on the worker's link, scripts to run and analyze
- Ran 10 network profiles (delay, loss, outages) in both modes
- Wrote an analytical model, compared it with the measurements, and corrected it (push crosses the slow link one extra time)
- Model predicted pull catches up with push at ~1 s extra RTT; confirmed at 1000 and 1500 ms
- Found that pull overloads first at very high delay because each worker runs one job at a time
- Repeated every run 3 times for final numbers; results held (tie at 1000 ms, pull faster at 1500 ms)
- Changed scope: dropped Azure IoT Hub and Jira, chose Power BI for the result charts; posted the midterm update

**Week of Nov 16, 2026**
- Answered classmates' questions on the midterm update (which remaining item adds the most; what the job's image field does)

**Week of Nov 30, 2026**
- Answered the instructor's questions: in-memory job store, repeated jobs, how results are collected, protection against harmful jobs
- K3s comparison (k3d, 1 server + 1 agent): idle memory 912 MiB vs 8 MiB for this system; one job 3.8 s vs 2.9 s
- Compared the job spec with a Kubernetes Job: 1 line of JSON vs 13 lines of YAML, but no resource limits or timeouts
- Estimated image download times: a 45 MB image takes ~12 min at 500 kbps vs ~1 s when cached
- Added a Power BI export to the analysis script and started the Power BI charts
- Finished the Power BI charts and used them in the slides
- Recorded the demo and the final presentation video, posted both on YouTube (Dec 5)

**Next**
- Final report (Dec 14), website final (Dec 21)
