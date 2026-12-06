# Job spec vs Kubernetes Job (research question 3)

Can a small JSON job spec replace Kubernetes-style configuration?
**For simple measurement jobs, yes**: the same job takes 1 line here and
13 lines as a Kubernetes Job, but it gives up features Kubernetes has.

## The same job, both ways

**This project** (what the experiments submit):

```json
{"image": "cccleo-testjob:local", "max_retries": 2}
```

**Kubernetes / K3s** ([k3s/testjob.yaml](k3s/testjob.yaml)):

```yaml
apiVersion: batch/v1
kind: Job
metadata:
  generateName: testjob-
spec:
  backoffLimit: 1
  template:
    spec:
      restartPolicy: Never
      containers:
        - name: testjob
          image: cccleo-testjob:local
          imagePullPolicy: Never
```

With all five fields set (command, env, node, retries), it is 12 lines of
formatted JSON vs 19 lines of YAML ([k3s/testjob-full.yaml](k3s/testjob-full.yaml)).

## Comparison

| | This project | Kubernetes Job |
|---|---|---|
| Lines (simple job) | 1 | 13 |
| Required fields | 1 (`image`) | 6 (`apiVersion`, `kind`, `metadata.name`, `restartPolicy`, container `name`, `image`) |
| Deepest nesting | 2 levels (`env`) | 6 levels (`spec.template.spec.containers[].env[]`) |
| Retries | `max_retries: 2` = 2 attempts | `backoffLimit: 1` = 2 attempts (counts retries, not attempts) |
| Pick a node | `node_target: "w1"` | `nodeSelector: {kubernetes.io/hostname: w1}` |
| Local image | works as is | needs `imagePullPolicy: Never` |

## What the small spec gives up

Kubernetes Jobs also support things this project does not:

- CPU and memory limits (`resources.limits`)
- A time limit per job (`activeDeadlineSeconds`)
- Repeated jobs (`CronJob`)
- Running many copies (`parallelism`, `completions`)
- Volumes, secrets and more detailed scheduling rules

So the small spec is easier to write and read, but a real deployment on
CCCLEO would need at least resource limits and a timeout added.
