## Workflow overview

This workflow is a best-practice workflow for `RNA seq alignment with Hisat2`.
The workflow is built using [snakemake](https://snakemake.readthedocs.io/en/stable/) and consists of the following steps:

1. load predefined data and name gathering rule (`workflow/rules/common.smk`)
2. Preparing the Hisat2 index, using splice-sites and exons
3. Trimming the reads
4. Aligning, sorting and deduplicating reads
5. Check quality of input read data (`FastQC`)
6. Collect statistics from outputs (`MultiQC`)

## Running the workflow

### Input data

This workflow uses data in the fq.gz format
The  input files are located in example_data/samples.
The sample sheet has the following layout:

| sample  |  r1             | r2              |
| ------- |  ---------------| ----------------|
| sample1 | sample1_1.fq.gz | sample1_2.fq.gz |
| sample2 | sample2_1.fq.gz | sample2_2.fq.gz |

### Parameters

This table lists all parameters that can be used to run the workflow.

| parameter          | type | details                               | default                        |
| ------------------ | ---- | ------------------------------------- | ------------------------------ |
| **sample_sheet**    |      |                                       |                                |
| path               | str  | path to sample sheet, mandatory        | "config/samples.tsv"           |
| **reference**    |      |                                       |                                |
| path               | str  | path to reference .fa and gff3, mandatory        | "  fa: "example_data/Genome/Zm-B73-REFERENCE-NAM-5.0.fa"
  gff: "example_data/Genome/Zm-B73-REFERENCE-NAM-5.0_Zm00001eb.1.gff3""           |
