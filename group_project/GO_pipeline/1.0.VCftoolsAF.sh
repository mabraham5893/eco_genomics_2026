bcftools query -l vcf > allsamples.txt

while read sample; do
    pop=$(echo "$sample" | sed -E 's/_[0-9]+_chrfilt\.bam$//')
    echo "$sample" >> pop_lists/${pop}.txt
done < allsamples.txt


VCF=/users/d/s/dsadler1/scratch/Macrocystis/alldata/AllKelpData.vcf.gz


for f in *.txt; do
    pop=$(basename "$f" .txt)
    
    vcftools --gzvcf $VCF \
        --keep "$f" \
        --freq \
        --out ${pop}_AF
done