SAMPLES = ["Sample_001", "Sample_002"]
rule all:
    input: "results/summary.tsv"
rule generate:
    output: "data/{sample}.fa"
    threads: 1
    resources: mem_mb=128
    shell: "python3 workflow_task.py generate {wildcards.sample} {output:q}"
rule qc:
    input: "data/{sample}.fa"
    output: "qc/{sample}.tsv"
    threads: 1
    resources: mem_mb=128
    shell: "python3 workflow_task.py qc {input:q} {output:q}"
rule merge:
    input: expand("qc/{sample}.tsv", sample=SAMPLES)
    output: "results/summary.tsv"
    threads: 1
    resources: mem_mb=128
    shell: "python3 workflow_task.py merge {output:q} {input:q}"
