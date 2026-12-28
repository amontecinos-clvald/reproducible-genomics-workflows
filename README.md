# Reproducible genomics workflows

A small synthetic multi-sample FASTA QC workflow with explicit dependency rules, CPU and memory requests, and a SLURM job template. No cluster submission is made by the integration driver.

```bash
snakemake --cores 4 --dry-run
snakemake --cores 4
bash -n submit.slurm
```

For a real SLURM run, review local account, partition and policy before `sbatch submit.slurm`. The example uses a single allocation, not a distributed Snakemake executor.

## Observed integration status

| Stage | Status | Scope |
|---|---|---|
| dry_run | PASS | DAG planning |
| Snakemake | PASS | Expected two-sample summary |
| repeat_execution | PASS | Second invocation exited successfully (outputs retained) |
| SLURM_template | PASS | Bash syntax only; no job submitted |
| SLURM_execution | PENDING | No cluster job submitted |

