#!/bin/sh
# properties = {"type": "single", "rule": "export_embeddings", "local": false, "input": ["/work/ugbogu/expr_transformer/ckpt/exprtf_brca_hvg500_ep30.pt", "/work/ugbogu/expr_transformer/data/BRCA_HVG500_joint.npz", "/work/ugbogu/expr_transformer/data/BRCA_HVG500_joint.meta.json"], "output": ["/work/ugbogu/expr_transformer/embeddings/exprtf_brca_hvg500_embeddings.tsv"], "wildcards": {"ds": "exprtf_brca_hvg500"}, "params": {"batch_size": 512}, "log": ["/work/ugbogu/expr_transformer/logs/export_exprtf_brca_hvg500.log"], "threads": 2, "resources": {"mem_mb": 16000, "runtime": 120, "gpu": 1}, "jobid": 1, "cluster": {}}
cd /work/ugbogu/expr_transformer && \
/work/ugbogu/.conda/envs/smk/bin/python3.1 \
-m snakemake /work/ugbogu/expr_transformer/embeddings/exprtf_brca_hvg500_embeddings.tsv --snakefile /work/ugbogu/expr_transformer/src/Snakefile \
--force -j --keep-target-files --keep-remote \
--wait-for-files /work/ugbogu/expr_transformer/.snakemake/tmp.lds5dwkh /work/ugbogu/expr_transformer/ckpt/exprtf_brca_hvg500_ep30.pt /work/ugbogu/expr_transformer/data/BRCA_HVG500_joint.npz /work/ugbogu/expr_transformer/data/BRCA_HVG500_joint.meta.json /work/ugbogu/expr_transformer/.snakemake/conda/42d255c2 --latency-wait 60 \
 --attempt 1 --force-use-threads \
--wrapper-prefix https://github.com/snakemake/snakemake-wrappers/raw/ \
  -p --allowed-rules export_embeddings --nocolor --notemp --no-hooks --nolock \
--mode 2  --use-conda  --conda-prefix .snakemake/conda  --default-resources "mem_mb=8000" "runtime=60" "gpu=0"  && touch "/work/ugbogu/expr_transformer/.snakemake/tmp.lds5dwkh/1.jobfinished" || (touch "/work/ugbogu/expr_transformer/.snakemake/tmp.lds5dwkh/1.jobfailed"; exit 1)

