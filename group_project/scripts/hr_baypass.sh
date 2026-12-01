#!/bin/bash
#SBATCH -J hr_BayPassrun
#SBATCH --cpus-per-task=8
#SBATCH -N 1 # on one node
#SBATCH -t 48:00:00
#SBATCH --mem 60G
#SBATCH -p general
#SBATCH --mail-type=ALL
#SBATCH --mail-user=mabraha3@uvm.edu
#SBATCH -e errors_%A_%a.txt
#SBATCH -o output_%A_%a.txt

BAYPASS=/gpfs1/home/m/a/mabraha3/projects/eco_genomics_2026/group_project_data/baypass

$BAYPASS \
  -gfile hr.baypass.geno \
  -efile hr.baypass.env \
  -outprefix hr_bp \
  -nthreads ${SLURM_CPUS_PER_TASK} \
  -seed 1234

#to run: sbatch run_baypass.sh
#to check: squeue -u $USER
