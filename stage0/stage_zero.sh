#!/usr/bin/bash

# PROJECT 1: BASH BASICS 

# step1 print your name

firstname="François Pape"
lastname="DIOUF"

echo $firstname $lastname


# step2 create a directory named team_newton
mkdir francois

# step3 create another directory named biocomputing 
mkdir biocomputing && cd $_

# step4 downloas the three files
wget https://raw.githubusercontent.com/HackBio-Internship/Bash_NGS_Starters/refs/heads/main/biocomp_samp/wildtype.fna
wget https://raw.githubusercontent.com/HackBio-Internship/Bash_NGS_Starters/refs/heads/main/biocomp_samp/wildtype.gbk
wget https://raw.githubusercontent.com/HackBio-Internship/Bash_NGS_Starters/refs/heads/main/biocomp_samp/wildtype.gbk


# step5 move the .fna file to the folder titled francois
mv wildtype.fna ../francois


# step6 delete the duplicated file
rm wildtype.gbk.1


# step7 confirm if the file is mutant or wildtype
if grep -qi "tatatata" ../francois/wildtype.fna; then
    echo "The file is mutant"

    # step8 print matching lines into a new file
    grep -i "tatatata" ../francois/wildtype.fna > mutant.txt
else
    echo "The file is wild type"
fi

# step9 Count number of lines (excluding header) in the .gbk file
tail -n +2 wildtype.gbk | wc -l

# step 10 Print the sequence length of the .gbk file. (Use the LOCUS tag in the first line)
awk 'NR==1 {print $3, $4}' wildtype.gbk	

# step11 Print the source organism of the .gbk file. (Use the SOURCE tag in the first line)
awk '$1=="SOURCE" {print $2, $3}' wildtype.gbk

# step12 List all the gene names of the .gbk file. Hint {grep '/gene='}
grep '/gene=' wildtype.gbk | cut -d'"' -f2 | sort -u


# step13 clear terminal and print all the command used today
clear && history

# step14 list the files in the two folders
ls ~/francois ~/biocomputing


# PROJECT 2: INSTALLING BIOINFORMATICS SOFTWARES ON THE TERMINAL

# 1. Activate base environment
conda activa base

# 2. Create conda environment named "funtools"
conda create --name funtools

# 3. Activate "funtools" environment
conda activate funtools

# 4. Install figlet
sudo apt-get install figlet

# 5. Run figlet
figlet Francois

# 6. Install bwa through the bioconda channel
conda install -c bioconda bwa

# 7. Install blast through the bioconda channel
conda install -c bioconda blast

# 8. Install samtools through the bioconda channel
conda install -c bioconda samtools

# 9. Install spades.py through the bioconda channel
conda install -c bioconda spades

# 10. Install bcftools through the bioconda channel
conda install -c bioconda bcftools

# 11. Install fastp through the bioconda channel
conda install -c bioconda fastp
