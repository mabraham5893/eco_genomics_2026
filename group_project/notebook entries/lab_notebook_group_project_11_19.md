# Seascape group project

**Course:** Intro to Ecological Genomics - Fall 2026

**Name:** Meron Abraham

**Date:** 11/19/2026

------------------------------------------------------------------------

## Group Project

-   Run Baypass for each species to get XtX results
    - Set up batch jobs for Baypass
    - Get frequency counts first

### Working directory

`/gpfs1/home/m/a/mabraha3/projects/eco_genomics_2026/group_project`

### Input files

`lg_popmap.txt`
`hr_popmap.txt`
`sp_popmap.txt`

### Output files

`none`

### Scripts

`seascape_baypass.r`
`lg_baypass.sh`
`hr_baypass.sh`
`sp_baypass.sh`

### Code

```{bash}
DIR=/gpfs1/home/m/a/mabraha3/projects/eco_genomics_2026/group_project/data
LGVCF=Lottia_gigantea_pl_flt3.renamed.vcf.gz
SPVCF=Urchin_all_filtered.vcf.gz
HRVCF=Haliotis_rufescens_filt3.contigremoved3.nohop.vcf.gz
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
- Make batch jobs for frequency counts for each species
  - Include variables, set to 30 hrs, load vcftools
- Run Baypass
- Run topGO (the entire point of all this)

