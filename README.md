# Snakemake workflow: `RNA_seq_Hisat2`

[![Snakemake](https://img.shields.io/badge/snakemake-≥8.0.0-brightgreen.svg)](https://snakemake.github.io)
[![GitHub actions status](https://github.com/mpitz123/RNA_seq_alignment/workflows/Tests/badge.svg?branch=main)](https://github.com/mpitz123/RNA_seq_alignment/actions?query=branch%3Amain+workflow%3ATests)
[![run with conda](http://img.shields.io/badge/run%20with-conda-3EB049?labelColor=000000&logo=anaconda)](https://docs.conda.io/en/latest/)
[![workflow catalog](https://img.shields.io/badge/Snakemake%20workflow%20catalog-darkgreen)](https://snakemake.github.io/snakemake-workflow-catalog/docs/workflows/mpitz123/RNA_seq_alignment)

A Snakemake workflow for `aligning RNA seq paired end reads to a ref genome`

- [Snakemake workflow: `# Snakemake workflow: `RNA_seq_Hisat2`](#snakemake-workflow-name)
  - [Usage](#usage)
  - [Deployment options](#deployment-options)
  - [Workflow profiles](#workflow-profiles)
  - [Authors](#authors)
  - [References](#references)

## Usage

The usage of this workflow is described in the [Snakemake Workflow Catalog](https://snakemake.github.io/snakemake-workflow-catalog/docs/workflows/mpitz123/RNA_seq_alignment).

Detailed information about input data and workflow configuration can also be found in the [`config/README.md`](config/README.md).

If you use this workflow in a paper, don't forget to give credits to the authors by citing the URL of this repository or its DOI.

## Deployment options

Firstly, make sure you have **conda** installed and activated an environment containing snakemake >=9

To run the workflow from the command line, change the working directory.

```bash
cd path/to/RNA_seq_alignment
```

Adjust options in the default config file `config/config.yaml`.
Adjust the options in the profile config `profiles/slurm/config.yaml`
Before running the complete workflow, you can perform a dry run using:

```bash
snakemake --dry-run --use-conda --profile profiles/slurm
```

To run the workflow with test files using **conda**:

Firstly, get some reference .fa and .gff3 and either place them in `example_data/Genome`, or adjust the `config/config.yaml` accordingly.

For example, you can download the following reference and annotation:
```bash
cd example_data

mkdir Genome/

cd Genome

wget "https://download.maizegdb.org/Zm-B73-REFERENCE-NAM-5.0/Zm-B73-REFERENCE-NAM-5.0.fa.gz"

gzip -d Zm-B73-REFERENCE-NAM-5.0.fa.gz

wget "https://download.maizegdb.org/Zm-B73-REFERENCE-NAM-5.0/Zm-B73-REFERENCE-NAM-5.0_Zm00001eb.1.gff3"
```

```bash
snakemake --cores 16 --use-conda 
```
To run your own samples, place them into `example_data/samples` and run

```bash
cd RNA_seq_alignment
./samples_from_folder.sh example_data/samples
```

## Workflow profiles

The `profiles/` directory can contain any number of [workflow-specific profiles](https://snakemake.readthedocs.io/en/stable/executing/cli.html#profiles) that users can choose from.
The [profiles `README.md`](profiles/README.md) provides more details.

## Authors

- Marion Pitz
  - University of Bonn, Crop Functional Genomics

## References
The parameters and tools of the alignment process were taken from:
> Pitz, M., Baldauf, J.A., Piepho, HP. et al. _Regulation of heterosis-associated gene expression complementation in maize hybrids._ Genome Biol 26, 291 **2025**. https://doi.org/10.1186/s13059-025-03768-3

For the snakemake template:
> Köster, J., Mölder, F., Jablonski, K. P., Letcher, B., Hall, M. B., Tomkins-Tinch, C. H., Sochat, V., Forster, J., Lee, S., Twardziok, S. O., Kanitz, A., Wilm, A., Holtgrewe, M., Rahmann, S., & Nahnsen, S. _Sustainable data analysis with Snakemake_. F1000Research, 10:33, 10, 33, **2021**. https://doi.org/10.12688/f1000research.29032.2.

