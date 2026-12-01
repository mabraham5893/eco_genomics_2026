#!/bin/bash
#SBATCH --job-name=hr_counts
#SBATCH --partition=general
#SBATCH --nodes=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=32G
#SBATCH --time=30:00:00
#SBATCH --output=./logs/%x.%j.out
#SBATCH --error=./logs/%x.%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=mabraha3@uvm.edu

cd /gpfs1/home/m/a/mabraha3/projects/eco_genomics_2026/group_project/data
DIR=/gpfs1/home/m/a/mabraha3/projects/eco_genomics_2026/group_project/data
LGVCF=Lottia_gigantea_pl_flt3.renamed.vcf.gz
SPVCF=Urchin_all_filtered.vcf.gz
HRVCF=Haliotis_rufescens_filt3.contigremoved3.nohop.vcf.gz

module load gcc
module load vcftools

# Limpet

#for pop in $(cut -f2 lg_popmap.txt | sort -u); do
#  vcftools --gzvcf ${LGVCF} \
#    --keep lg_pops/${pop}.txt \
#    --min-alleles 2 --max-alleles 2 \
#    --counts2 \
#    --out baypass/lg_counts/${pop} \
#    2> baypass/lg_counts/${pop}.counts.log
#done

# Urchin

#for pop in $(cut -f2 sp_popmap.txt | sort -u); do
#  vcftools --gzvcf ${SPVCF} \
#    --keep sp_pops/${pop}.txt \
#    --min-alleles 2 --max-alleles 2 \
#    --counts2 \
#    --out baypass/sp_counts/${pop} \
#    2> baypass/sp_counts/${pop}.counts.log
#done

# Abalone

for pop in $(cut -f2 hr_popmap.txt | sort -u); do
  vcftools --gzvcf ${HRVCF} \
    --keep hr_pops/${pop}.txt \
    --min-alleles 2 --max-alleles 2 \
    --counts2 \
    --out baypass/hr_counts/${pop} \
    2> baypass/hr_counts/${pop}.counts.log
done
