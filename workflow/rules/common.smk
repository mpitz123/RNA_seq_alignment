# import basic packages
import pandas as pd
from snakemake.utils import validate

# read sample sheet
samples = (
    pd.read_csv(config["sample_sheet"], sep="\t", dtype={"sample": str})
    .set_index("sample", drop=False)
    .sort_index()
)

# validate sample sheet and config file
validate(samples, schema="../schemas/samples.schema.yaml")


# format samples and fastq files to use them in the Snakefile
def get_reads(wildcards):
    row = samples.loc[wildcards.sample]  # Series
    return {
        "r1": str(row["r1"]),
        "r2": str(row["r2"]),
    }


def get_all_reads(wildcards):
    return samples["r1"].tolist() + samples["r2"].tolist()


# get reference files and location from config file.
import os

FA = config["reference"]["fa"]
GFF = config["reference"]["gff"]
REF_DIR = os.path.dirname(FA)

# derived file paths
GTF = os.path.join(REF_DIR, os.path.splitext(os.path.basename(FA))[0] + ".gtf")
SS = os.path.join(REF_DIR, os.path.splitext(os.path.basename(FA))[0] + ".ss")
EX = os.path.join(REF_DIR, os.path.splitext(os.path.basename(FA))[0] + ".exon")
INDEX_PREFIX = os.path.join(
    REF_DIR, "Hisat_index", os.path.splitext(os.path.basename(FA))[0] + "_index"
)

SAMPLES = samples.index.tolist()

import os
import re

READS = sorted(
    {
        re.sub(r"^" + re.escape(sample) + r"_?", "", os.path.basename(fastq))
        .removesuffix(".fastq.gz")
        .removesuffix(".fq.gz")
        for sample, row in samples.iterrows()
        for fastq in [row["r1"], row["r2"]]
    }
)

FASTQ_EXT = next(
    ext for ext in [".fastq.gz", ".fq.gz"] if samples["r1"].iloc[0].endswith(ext)
)
