# Population Genomics notebook

**Course:** Intro to Ecological Genomics - Fall 2026

**Name:** Meron Abraham

**Date:** 11/15/2026

------------------------------------------------------------------------

## Homework 2

- Plotting ADMIXTURE results

### Working directory

`/gpfs1/home/m/a/mabraha3/projects/eco_genomics_2026/population_genomics`

### Input files

`none`

### Output files

`/gpfs1/home/m/a/mabraha3/projects/eco_genomics_2026/population_genomics/notebook entries/pop_gen_notebook_homework2_11_15.md`

### Scripts

`/gpfs1/home/m/a/mabraha3/projects/eco_genomics_2026/population_genomics/homework2/homework_2.R` `/gpfs1/home/m/a/mabraha3/projects/eco_genomics_2026/population_genomics/homework2/admixture_plan_c.sh`

### Code

```{bash}
`DATA_DIR=/users/m/a/mabraha3/projects/eco_genomics_2026/population_genomics/mydata `
`VCF=DATA_DIR/Lottia_gigantea_flt3_sub0.01.vcf.gz`

```

Plotting ADMIXTURE results

```{r}

cv <- read_tsv("cv_errors.tsv", col_names = c("K", "CV_error"))

cv_plot <- ggplot(cv, aes(K, CV_error)) +
  geom_line() +
  geom_point(size = 2) +
  scale_x_continuous(breaks = cv$K) +
  labs(x = "K (number of ancestral populations)", y = "Cross-validation error") +
  theme_bw()
cv_plot

fam  <- read_table("Lg_LD_0.5.fam", col_names = FALSE)
meta <- read_csv("sample_metadata.csv")

# a function that reads the .Q file for one value of K and reshapes it
# into one row per individual per cluster
read_q <- function(K) {
  q <- read_table(paste0("Lg_LD_0.5.", K, ".Q"), col_names = FALSE)
  names(q) <- paste0("Cluster", 1:K)
  q %>%
    mutate(ID = fam$X2, K = K) %>%
    pivot_longer(starts_with("Cluster"), names_to = "Cluster", values_to = "Ancestry")
}

# map_dfr() runs read_q() for each K and binds the results together row-wise
# (change 2:5 to look at other values of K)
q_all <- map_dfr(1:9, read_q) %>%
  left_join(meta, by = "ID") %>%
  # order sites north to south, as in the PCA plots
  mutate(Site = fct_reorder(Site, -Latitude),
         K = paste0("K = ", K))

# check every individual matched the metadata: this should print 0
sum(is.na(q_all$Site))

admix_plot <- ggplot(q_all, aes(ID, Ancestry, fill = Cluster)) +
  geom_col(width = 1) +
  facet_grid(K ~ Site, scales = "free_x", space = "free_x") +
  scale_y_continuous(expand = c(0, 0), breaks = c(0, 0.5, 1)) +
  labs(x = NULL, y = "Ancestry proportion") +
  theme_minimal() +
  theme(axis.text.x     = element_blank(),         # too many sample names to read
        panel.grid      = element_blank(),
        panel.spacing.x = unit(0.1, "lines"),      # thin gap between sites
        panel.spacing.y = unit(0.8, "lines"),      # gap between values of K
        strip.text.x    = element_text(angle = 90, hjust = 0),
        legend.position = "none")
admix_plot
```

### Programs/dependencies

`R version 4.5.1` `RStudio` `Plink version 1.9`

### Graphs/images

ADMIXTURE plot for each sampled *Lottia* locality

![](images/hw2_admixture_plot.png)

Currently running job to finish with K = 10, so that isn't here, and I can't plot the CV errors until that finishes and makes a new cv_errors.tsv.

### Tables

| Col1 | Col2 | Col3 | Col4 | Col5 |
|------|------|------|------|------|
|      |      |      |      |      |
|      |      |      |      |      |
|      |      |      |      |      |

#### Notes/observations

Possible grouping with Kruse Ranch to Shark Harbor, Scripps to Santa Rosalina, and Bahia Tortugas and Bahia Asuncion

### Next steps
