# Seascape group project

**Course:** Intro to Ecological Genomics - Fall 2026

**Name:** Meron Abraham

**Date:** 12/1/2026

------------------------------------------------------------------------

## Group Project

-   Fixed Github problems by removing data folder from the rest of the group project files so I can push just those instead
-   Starting Baypass
    - Copied frequency counts for abalone

### Working directory

`/gpfs1/home/m/a/mabraha3/projects/eco_genomics_2026/group_project`
`/gpfs1/home/m/a/mabraha3/projects/eco_genomics_2026/group_project_data`


### Input files

`group_project_data/Haliotis_rufescens_filt3.contigremoved3.vcf.gz`

### Output files

`none`

### Scripts

`group_project/scripts/hr_baypass.sh`
`group_project/scripts/lg_baypass.sh`
`group_project/scripts/sp_baypass.sh`

### Code

Example of Baypass script (made one for each species):
``` bash
BAYPASS=/gpfs1/home/m/a/mabraha3/projects/eco_genomics_2026/group_project_data/baypass

$BAYPASS \
  -gfile hr.baypass.geno \
  -efile hr.baypass.env \
  -outprefix hr_bp \
  -nthreads ${SLURM_CPUS_PER_TASK} \
  -seed 1234
```

### Programs/dependencies

`R version 4.5.1`
`RStudio`

### Images/graphs

![](/gpfs1/home/m/a/mabraha3/projects/eco_genomics_2026/transcriptomics/images/ducklings.jpg)

### Tables

| Col1 | Col2 | Col3 | Col4 | Col5 |
|------|------|------|------|------|
|      |      |      |      |      |
|      |      |      |      |      |
|      |      |      |      |      |

#### Notes/observations

Observations and interpretations go here

### Next steps
- If script ran, start topGO!
- If not, troubleshoot :/

