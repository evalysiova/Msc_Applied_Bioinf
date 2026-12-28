# Install package "devtools" if not already installed locally
# install.packages("devtools")

# Install BacORF
devtools::install_github("evalysiova/BacORF")
library(BacORF)

# Download the example file (in the working directory), released in the "MSc_Applied_Bioinf" repository 
url <- "https://github.com/evalysiova/Msc_Applied_Bioinf/releases/download/v1.0/gene.fna"
download.file(url, destfile = file.path("gene_example.fna"))

# Load the FASTA file
seqs <- read.fasta("gene_example.fna")

# Explore structure of sequences
# Class of loaded seqs object
class(seqs)
# Structure of the output "seqs" list
str(seqs)


# The present FASTA includes multiple records
# To test for the first record, subset is done (in character vector seq1)
seq1 <- seqs[[1]]


# Detect all candidate ORFs w/ ATG starting codon and TAA, TGA or TAG stop codon
orf1 <- detect.orf(seq1)

# Returns dataframe with start, stop coordinates and strand info
# Inspection of the first 6 rows of orf1
head(orf1)

# Filter candidate ORFs 
# Add sequences of ORFs captured
candidate_sequences1 <- seq.orfs(candidate = orf1, seq_split = seq1)

# Keep candidates that are longer than 100 nucleotides
functional1 <- fun.orfs(candidate_sequences1)
# Inspect output
functional1[, 1:3]

# retrieve the sequence of a candidate ORF
# Retrieve the first candidate
candidate_sequence1 <- functional1$orfs[1]
# Inspect
candidate_sequence1
# codon number
functional1$codon_number[1]

# Detecting ORFs with non ATG starting codons
# GTG or TTG starting codons
# TAA, TGA, TAG stop codons
orf2 <- detect.orf(seq1)
candidate_sequences2 <- seq.orfs(candidate = orf2, seq_split = seq1)
functional2 <- fun.orfs(candidate_sequences2)
