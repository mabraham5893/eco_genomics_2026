library(tidyverse)

setwd("/gpfs1/home/m/a/mabraha3/projects/eco_genomics_2026/group_project_data")

# For the limpets ----
lg_popmap <- read_tsv("lg_popmap.txt", col_names = c("sample", "pop"), col_types = "cc")
lg_pops <- sort(unique(lg_popmap$pop))
lg_pops

# read the allele counts for one population
lg_read_counts <- function(pop) {
  read_tsv(file.path("baypass/lg_counts", paste0(pop, ".frq.count")),
           skip = 1,
           col_names = c("CHROM", "POS", "N_ALLELES", "N_CHR", "COUNT_REF", "COUNT_ALT"),
           col_types = "ciiiii")
}
lg_counts <- lapply(lg_pops, lg_read_counts)
names(lg_counts) <- lg_pops

# safety check: every file must list the same SNPs in the same order
for (p in lg_pops) {
  stopifnot(identical(lg_counts[[p]]$CHROM, lg_counts[[1]]$CHROM),
            identical(lg_counts[[p]]$POS, lg_counts[[1]]$POS))
}

# BayPass format: one row per SNP and two columns (REF and ALT counts) per population
lg_geno <- do.call(cbind, lapply(lg_counts, function(x) cbind(x$COUNT_REF, x$COUNT_ALT)))
lg_snps <- select(lg_counts[[1]], CHROM, POS)
dim(lg_geno)

lg_snps <- lg_snps %>% mutate(MRK = row_number())   # BayPass numbers SNPs by row (MRK)

write.table(lg_geno, "baypass/lg.baypass.geno",
            quote = FALSE, row.names = FALSE, col.names = FALSE)
write_tsv(lg_snps, "baypass/lg.baypass.snps.txt")
writeLines(lg_pops, "baypass/lg.baypass.pops.txt")

# Environmental data
lg_covariates <- c("lat", "thetao_mean")   # columns of Lottia_site_env.txt to test

lg_env <- read_csv("lg_env.csv")
lg_env <- lg_env[match(lg_pops, lg_env$pop), ]   # put the populations in the same order as the geno file
stopifnot(identical(lg_env$pop, lg_pops))

write.table(t(lg_env[, lg_covariates]), "baypass/lg.baypass.env",
            quote = FALSE, row.names = FALSE, col.names = FALSE)
writeLines(lg_covariates, "baypass/lg.baypass.covariates.txt")

# For the urchins ----
sp_popmap <- read_tsv("sp_popmap.txt", col_names = c("sample", "pop"), col_types = "cc")
sp_pops <- sort(unique(sp_popmap$pop))
sp_pops

# read the allele counts for one population
sp_read_counts <- function(pop) {
  read_tsv(file.path("baypass/sp_counts", paste0(pop, ".frq.count")),
           skip = 1,
           col_names = c("CHROM", "POS", "N_ALLELES", "N_CHR", "COUNT_REF", "COUNT_ALT"),
           col_types = "ciiiii")
}
sp_counts <- lapply(sp_pops, sp_read_counts)
names(sp_counts) <- sp_pops

# safety check: every file must list the same SNPs in the same order
for (p in sp_pops) {
  stopifnot(identical(sp_counts[[p]]$CHROM, sp_counts[[1]]$CHROM),
            identical(sp_counts[[p]]$POS, sp_counts[[1]]$POS))
}

# BayPass format: one row per SNP and two columns (REF and ALT counts) per population
sp_geno <- do.call(cbind, lapply(sp_counts, function(x) cbind(x$COUNT_REF, x$COUNT_ALT)))
sp_snps <- select(sp_counts[[1]], CHROM, POS)
dim(sp_geno)

sp_snps <- sp_snps %>% mutate(MRK = row_number())   # BayPass numbers SNPs by row (MRK)

write.table(sp_geno, "baypass/sp.baypass.geno",
            quote = FALSE, row.names = FALSE, col.names = FALSE)
write_tsv(sp_snps, "baypass/sp.baypass.snps.txt")
writeLines(sp_pops, "baypass/sp.baypass.pops.txt")

# Environmental data
sp_covariates <- c("latitude", "thetao_mean")   # columns of sp_env.csv to test

sp_env <- read_csv("sp_env.csv") #CHECK for sp
sp_env <- sp_env[match(sp_pops, sp_env$pop), ]   # put the populations in the same order as the geno file
stopifnot(identical(sp_env$pop, sp_pops))

write.table(t(sp_env[, sp_covariates]), "baypass/sp.baypass.env",
            quote = FALSE, row.names = FALSE, col.names = FALSE)
writeLines(sp_covariates, "baypass/sp.baypass.covariates.txt")

# For the abalone ----
hr_popmap <- read_tsv("hr_popmap.txt", col_names = c("sample", "pop"), col_types = "cc")
hr_pops <- sort(unique(hr_popmap$pop))
hr_pops

# read the allele counts for one population
hr_read_counts <- function(pop) {
  read_tsv(file.path("baypass/hr_counts", paste0(pop, "_AF_counts_filt.frq.count")),
           skip = 1,
           col_names = c("CHROM", "POS", "N_ALLELES", "N_CHR", "COUNT_REF", "COUNT_ALT"),
           col_types = "ciiiii")
}
hr_counts <- lapply(hr_pops, hr_read_counts)
names(hr_counts) <- hr_pops

# safety check: every file must list the same SNPs in the same order
for (p in hr_pops) {
  stopifnot(identical(hr_counts[[p]]$CHROM, hr_counts[[1]]$CHROM),
            identical(hr_counts[[p]]$POS, hr_counts[[1]]$POS))
}

# BayPass format: one row per SNP and two columns (REF and ALT counts) per population
hr_geno <- do.call(cbind, lapply(hr_counts, function(x) cbind(x$COUNT_REF, x$COUNT_ALT)))
hr_snps <- select(hr_counts[[1]], CHROM, POS)
dim(hr_geno)

hr_snps <- hr_snps %>% mutate(MRK = row_number())   # BayPass numbers SNPs by row (MRK)

write.table(hr_geno, "baypass/hr.baypass.geno",
            quote = FALSE, row.names = FALSE, col.names = FALSE)
write_tsv(hr_snps, "baypass/hr.baypass.snps.txt")
writeLines(hr_pops, "baypass/hr.baypass.pops.txt")

# Environmental data
hr_covariates <- c("latitude", "thetao_mean")   # columns of hr_env.csv to test

hr_env <- read_csv("hr_env.csv") #CHECK for hr
hr_env <- hr_env[match(hr_pops, hr_env$pop), ]   # put the populations in the same order as the geno file
stopifnot(identical(hr_env$pop, hr_pops))

write.table(t(hr_env[, hr_covariates]), "baypass/hr.baypass.env",
            quote = FALSE, row.names = FALSE, col.names = FALSE)
writeLines(hr_covariates, "baypass/hr.baypass.covariates.txt")