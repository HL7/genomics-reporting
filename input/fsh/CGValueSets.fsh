ValueSet:       HGNCVS
Id:             hgnc-vs
Title:          "HUGO Gene Nomenclature Committee Gene Names (HGNC)"
Description:    "This value set includes all HGNC Codes, which includes multiple code systems. In this guide, Gene IDs from HGNC are used as CodeableConcepts, which must be sent with the HGNC gene ID including the prefix 'HGNC:' as the code and the HGNC 'gene symbol' as display. CAUTION: HGNC also indexes gene groups by numeric ID (without a prefix), and older systems may send HGNC gene IDs without the prefix, so care must be taken to confirm alignment. We have separately included the genegroup code system to draw attention to this ambiguity and potential error."
* ^experimental = false
* include codes from system $HGNCID
* include codes from system $HGNCGROUP

ValueSet:       HGVSVS
Id:             hgvs-vs
Title:          "Human Genome Variation Society (HGVS) Nomenclature"
Description:    "HGVS-nomenclature is used to report and exchange information regarding variants found in DNA, RNA and protein sequences and serves as an international standard. (source: varnomen.hgvs.org)"
* ^experimental = false
* include codes from system $HGVS

ValueSet:       DNAChangeTypeVS
Id:             dna-change-type-vs
Title:          "DNA Change Type"
Description:    "DNA Change Type of a variant."
* ^experimental = false
* include codes from system $SEQONT where concept is-a #SO:0002072

ValueSet:       RNAChangeTypeVS
Id:             rna-change-type-vs
Title:          "RNA Change Type"
Description:    """
The type of an assayed RNA variant, drawn from the Sequence Ontology (SO). The value set is defined by these rules:

* **Include** transcript_variant (SO:0001576) and all its subtypes (is-a).
* **Include** transcript_fusion (SO:0001886).
* **Exclude** these terms and all their subtypes (is-a): intron_variant (SO:0001627), splice_region_variant (SO:0001630), incomplete_transcript_splice_region_variant (SO:0002079) and non_coding_transcript_variant (SO:0001619).
* **Exclude** these terms: extended_intronic_splice_region_variant (SO:0001995), splice_polypyrimidine_tract_variant (SO:0002169), intragenic_variant (SO:0002011), incomplete_transcript_intronic_variant (SO:0002078) and pyrrolysine_loss (SO:0002010).

The excluded terms describe intronic or splice-region DNA positions, positions outside any transcript, non-coding RNA, or (pyrrolysine) a change that doesn't occur in humans, so they don't describe an assayed change in a processed mRNA.

Because terminology servers don't currently support SO, the codes are listed explicitly below: the full result of these rules applied to SO release 2026-08-07, 80 codes.
"""
* ^experimental = false
* $SEQONT|2026-08-07#SO:0001576 "transcript_variant"
* $SEQONT|2026-08-07#SO:0001621 "NMD_transcript_variant"
* $SEQONT|2026-08-07#SO:0001968 "coding_transcript_variant"
* $SEQONT|2026-08-07#SO:0001622 "UTR_variant"
* $SEQONT|2026-08-07#SO:0001624 "3_prime_UTR_variant"
* $SEQONT|2026-08-07#SO:0002016 "3_prime_UTR_elongation"
* $SEQONT|2026-08-07#SO:0002089 "3_prime_UTR_exon_variant"
* $SEQONT|2026-08-07#SO:0002015 "3_prime_UTR_truncation"
* $SEQONT|2026-08-07#SO:0001623 "5_prime_UTR_variant"
* $SEQONT|2026-08-07#SO:0002014 "5_prime_UTR_elongation"
* $SEQONT|2026-08-07#SO:0002092 "5_prime_UTR_exon_variant"
* $SEQONT|2026-08-07#SO:0001983 "5_prime_UTR_premature_start_codon_variant"
* $SEQONT|2026-08-07#SO:0001988 "5_prime_UTR_premature_start_codon_gain_variant"
* $SEQONT|2026-08-07#SO:0001989 "5_prime_UTR_premature_start_codon_loss_variant"
* $SEQONT|2026-08-07#SO:0001990 "five_prime_UTR_premature_start_codon_location_variant"
* $SEQONT|2026-08-07#SO:0002013 "5_prime_UTR_truncation"
* $SEQONT|2026-08-07#SO:0002385 "5_prime_UTR_uORF_variant"
* $SEQONT|2026-08-07#SO:0002387 "5_prime_UTR_uORF_frameshift_variant"
* $SEQONT|2026-08-07#SO:0002386 "5_prime_UTR_uORF_stop_codon_variant"
* $SEQONT|2026-08-07#SO:0002388 "5_prime_UTR_uORF_stop_codon_gain_variant"
* $SEQONT|2026-08-07#SO:0002389 "5_prime_UTR_uORF_stop_codon_loss_variant"
* $SEQONT|2026-08-07#SO:0001580 "coding_sequence_variant"
* $SEQONT|2026-08-07#SO:0001582 "initiator_codon_variant"
* $SEQONT|2026-08-07#SO:0002012 "start_lost"
* $SEQONT|2026-08-07#SO:0002019 "start_retained_variant"
* $SEQONT|2026-08-07#SO:0001818 "protein_altering_variant"
* $SEQONT|2026-08-07#SO:0001589 "frameshift_variant"
* $SEQONT|2026-08-07#SO:0001591 "frame_restoring_variant"
* $SEQONT|2026-08-07#SO:0001909 "frameshift_elongation"
* $SEQONT|2026-08-07#SO:0001910 "frameshift_truncation"
* $SEQONT|2026-08-07#SO:0002324 "frameshift_variant_NMD_escaping"
* $SEQONT|2026-08-07#SO:0002323 "frameshift_variant_NMD_triggering"
* $SEQONT|2026-08-07#SO:0001592 "minus_1_frameshift_variant"
* $SEQONT|2026-08-07#SO:0001593 "minus_2_frameshift_variant"
* $SEQONT|2026-08-07#SO:0001594 "plus_1_frameshift_variant"
* $SEQONT|2026-08-07#SO:0001595 "plus_2_frameshift_variant"
* $SEQONT|2026-08-07#SO:0001650 "inframe_variant"
* $SEQONT|2026-08-07#SO:0001626 "incomplete_terminal_codon_variant"
* $SEQONT|2026-08-07#SO:0001820 "inframe_indel"
* $SEQONT|2026-08-07#SO:0001822 "inframe_deletion"
* $SEQONT|2026-08-07#SO:0001825 "conservative_inframe_deletion"
* $SEQONT|2026-08-07#SO:0001826 "disruptive_inframe_deletion"
* $SEQONT|2026-08-07#SO:0001821 "inframe_insertion"
* $SEQONT|2026-08-07#SO:0001823 "conservative_inframe_insertion"
* $SEQONT|2026-08-07#SO:0001824 "disruptive_inframe_insertion"
* $SEQONT|2026-08-07#SO:0001992 "nonsynonymous_variant"
* $SEQONT|2026-08-07#SO:0001583 "missense_variant"
* $SEQONT|2026-08-07#SO:0001585 "conservative_missense_variant"
* $SEQONT|2026-08-07#SO:0001586 "non_conservative_missense_variant"
* $SEQONT|2026-08-07#SO:0002008 "rare_amino_acid_variant"
* $SEQONT|2026-08-07#SO:0002398 "selenocysteine_gain"
* $SEQONT|2026-08-07#SO:0002009 "selenocysteine_loss"
* $SEQONT|2026-08-07#SO:0002214 "redundant_inserted_stop_gained"
* $SEQONT|2026-08-07#SO:0001587 "stop_gained"
* $SEQONT|2026-08-07#SO:0002322 "stop_gained_NMD_escaping"
* $SEQONT|2026-08-07#SO:0002321 "stop_gained_NMD_triggering"
* $SEQONT|2026-08-07#SO:0001578 "stop_lost"
* $SEQONT|2026-08-07#SO:0001819 "synonymous_variant"
* $SEQONT|2026-08-07#SO:0001567 "stop_retained_variant"
* $SEQONT|2026-08-07#SO:0001590 "terminator_codon_variant"
* $SEQONT|2026-08-07#SO:0001577 "complex_transcript_variant"
* $SEQONT|2026-08-07#SO:0001791 "exon_variant"
* $SEQONT|2026-08-07#SO:0002075 "incomplete_transcript_variant"
* $SEQONT|2026-08-07#SO:0002076 "incomplete_transcript_3UTR_variant"
* $SEQONT|2026-08-07#SO:0002077 "incomplete_transcript_5UTR_variant"
* $SEQONT|2026-08-07#SO:0002081 "incomplete_transcript_CDS"
* $SEQONT|2026-08-07#SO:0002080 "incomplete_transcript_exonic_variant"
* $SEQONT|2026-08-07#SO:0002244 "partially_duplicated_transcript"
* $SEQONT|2026-08-07#SO:0002245 "five_prime_duplicated_transcript"
* $SEQONT|2026-08-07#SO:0002246 "three_prime_duplicated_transcript"
* $SEQONT|2026-08-07#SO:0001568 "splicing_variant"
* $SEQONT|2026-08-07#SO:0001569 "cryptic_splice_site_variant"
* $SEQONT|2026-08-07#SO:0001570 "cryptic_splice_acceptor"
* $SEQONT|2026-08-07#SO:0001571 "cryptic_splice_donor"
* $SEQONT|2026-08-07#SO:0001572 "exon_loss_variant"
* $SEQONT|2026-08-07#SO:0001573 "intron_gain_variant"
* $SEQONT|2026-08-07#SO:0002390 "pseudoexon_variant"
* $SEQONT|2026-08-07#SO:0001596 "transcript_secondary_structure_variant"
* $SEQONT|2026-08-07#SO:0001597 "compensatory_transcript_secondary_structure_variant"
* $SEQONT|2026-08-07#SO:0001886 "transcript_fusion"

ValueSet:       RNAVariantMethodVS
Id:             rna-variant-method-vs
Title:          "RNA Variant Method"
Description:    "Methods used to detect an assayed RNA variant."
* ^experimental = false
* $NCIT#C18136 "Reverse Transcriptase-Polymerase Chain Reaction"
* $NCIT#C28408 "Quantitative Reverse Transcriptase PCR"
* $NCIT#C158252 "Targeted Transcriptome Sequencing"
* $NCIT#C101293 "Next Generation Sequencing"
* $NCIT#C223895 "Long Read Sequencing"
* $NCIT#C192768 "RNA Sequence Analysis"
* $NCIT#C124261 "Whole Transcriptome Sequencing"
* $NCIT#C129432 "mRNA Sequencing"
* $NCIT#C184809 "Fusion Transcript Sequencing"
* $NCIT#C17637 "Capillary Electrophoresis"

ValueSet:       TBDCodesVS
Id:             tbd-codes-vs
Title:          "To Be Determined Value Set"
Description:    "Value Set for codes yet to be defined in LOINC"
* ^experimental = true
* include codes from system TbdCodesCS

ValueSet:       MolecularConsequenceVS
Id:             molecular-consequence-vs
Title:          "Molecular Consequence Value Set"
Description:    "The calculated or predicted effect of a DNA variant on its downstream transcript and, if applicable, ensuing protein sequence."
* ^experimental = false
* include codes from system $SEQONT where concept is-a #SO:0001537

ValueSet:       FunctionalEffectVS
Id:             functional-effect-vs
Title:          "Functional Effect Value Set"
Description:    "The effect of a variant on downstream biological products or pathways."
* ^experimental = false
* include codes from system $SEQONT where concept is-a #SO:0001536

ValueSet:       SequencePhaseRelationshipVS
Id:             sequence-phase-relationship-vs
Title:          "Sequence Phase Relationships"
Description:    "Value Set for specific types of relationships"
* ^experimental = false
* codes from system SequencePhaseRelationshipCS

ValueSet:       ConditionInheritanceModeVS
Id:             condition-inheritance-mode-vs
Title:          "Condition Inheritance Patterns"
Description:    "Value Set for specific transmission patterns of a condition in a pedigree"
* ^experimental = false
// GENO (http://www.ebi.ac.uk/ols/ontologies/geno) is not yet a valid CodeSystem, so commenting out for now
// * $GENO#0000892	"Mitochondrial inheritance (primarily or exclusively heteroplasmic)"
// * $GENO#0000893	"Mitochondrial inheritance (primarily or exclusively homoplasmic)"
* $HPO#HP:0000006	"Autosomal dominant inheritance"
* $HPO#HP:0000007	"Autosomal recessive inheritance"
* $HPO#HP:0001417	"X-linked inheritance"
* $HPO#HP:0001419	"X-linked recessive inheritance"
* $HPO#HP:0001423	"X-linked dominant inheritance"
* $HPO#HP:0001426	"Multifactorial inheritance"
* $HPO#HP:0001427	"Mitochondrial inheritance"
* $HPO#HP:0001442	"Typified by somatic mosaicism"
* $HPO#HP:0001450	"Y-linked inheritance"
* $HPO#HP:0001470	"Sex-limited expression"
* $HPO#HP:0003743	"Genetic anticipation"
* $HPO#HP:0003745	"Sporadic"
* $HPO#HP:0010983	"Oligogenic inheritance"
* $HPO#HP:0012274	"Autosomal dominant inheritance with paternal imprinting"
* $HPO#HP:0012275	"Autosomal dominant inheritance with maternal imprinting"
* $HPO#HP:0025352	"Typically de novo"
* $HPO#HP:0032113	"Semidominant inheritance"

ValueSet:       GeneticTherapeuticImplicationsVS
Id:             genetic-therapeutic-implications-vs
Title:          "Genetic Therapeutic Implications"
Description:    "Value Set for terms that describe a predicted ramification based on the presence of associated molecular finding(s)."
* ^copyright = """
This material contains content from LOINC (http://loinc.org). LOINC is copyright © 1995-2020, Regenstrief Institute, Inc. and the Logical Observation Identifiers Names and Codes (LOINC) Committee and is available at no cost under the license at http://loinc.org/license. LOINC® is a registered United States trademark of Regenstrief Institute, Inc.
This value set includes content from SNOMED CT, which is copyright © 2002+ International Health Terminology Standards Development Organisation (IHTSDO), and distributed by agreement between IHTSDO and HL7. Implementer use of SNOMED CT is not covered by this agreement.
"""
* ^experimental = false
* $LNC#LA10315-2	"Ultrarapid metabolizer"
* $LNC#LA25391-6	"Normal metabolizer"
* $LNC#LA25390-8	"Rapid metabolizer"
* $LNC#LA10317-8	"Intermediate metabolizer"
* $LNC#LA9657-3	"Poor metabolizer"
* $LNC#LA19542-2	"Low Risk"
* $LNC#LA19541-4	"High Risk"
* $LNC#LA6676-6 	"Resistant"
* $LNC#LA6677-4 	"Responsive"
* $LNC#LA9660-7 	"Presumed resistant"
* $LNC#LA9661-5 	"Presumed responsive"
* $LNC#LA6682-4 	"Unknown Significance"
* $LNC#LA6675-8 	"Benign"
* $LNC#LA6674-1 	"Presumed Benign"
* $LNC#LA9662-3 	"Presumed non-responsive"
* $LNC#LA25392-4	"Increased function"
* $LNC#LA25393-2	"Normal function"
* $LNC#LA25395-7	"Decreased function"
* $LNC#LA25394-0	"Poor function"
* $SCT#444734003 "Does not meet eligibility criteria for clinical trial (finding)"
* $SCT#399223003	"Patient eligible for clinical trial (finding)"

ValueSet:       EvidenceLevelExampleVS
Id:             evidence-level-example-vs
Title:          "Evidence Level Examples"
Description:    "Example sources of values for Evidence Level"
* ^experimental = true
* ^copyright = "This material contains content from LOINC (http://loinc.org). LOINC is copyright © 1995-2020, Regenstrief Institute, Inc. and the Logical Observation Identifiers Names and Codes (LOINC) Committee and is available at no cost under the license at http://loinc.org/license. LOINC® is a registered United States trademark of Regenstrief Institute, Inc."
* codes from system ClinVarEvidenceLevelCustomCS
* codes from system PharmGKBEvidenceLevelCustomCS

ValueSet:       VariantConfidenceStatusVS
Id:             variant-confidence-status-vs
Title:          "Variant Confidence Status"
Description:    "A code that classifies the confidence for calling this variant."
* ^experimental = false
* codes from system VariantConfidenceStatusCS

ValueSet:       CodedAnnotationTypesVS
Id:             coded-annotation-types-vs
Title:          "Coded Annotation Types"
Description:    "Value Set for specific types of coded annotations"
* ^experimental = false
* codes from system CodedAnnotationTypesCS

ValueSet:       MolecularBiomarkerCategoryVS
Id:             molecular-biomarker-category-vs
Title:          "Molecular Biomarker Categories"
Description:    "This value set is drawn from the Molecular Biomarker Ontology code system, which provides codes that characterize a molecular biomarker."
* ^experimental = true
* include codes from system MolecularBiomarkerOntologyCS

ValueSet:       MolecularBiomarkerCodeVS
Id:             molecular-biomarker-code-vs
Title:          "Molecular Biomarker Codes"
Description:    "Value Set for terms that can be used as Biomarkers."
* ^copyright = """
This material contains content from LOINC (http://loinc.org). LOINC is copyright © 1995-2020, Regenstrief Institute, Inc. and the Logical Observation Identifiers Names and Codes (LOINC) Committee and is available at no cost under the license at http://loinc.org/license. LOINC® is a registered United States trademark of Regenstrief Institute, Inc.
This value set includes content from SNOMED CT, which is copyright © 2002+ International Health Terminology Standards Development Organisation (IHTSDO), and distributed by agreement between IHTSDO and HL7. Implementer use of SNOMED CT is not covered by this agreement.
"""
* ^experimental = false
// Note: This ValueSet includes NCIT#C120465 from NCI Thesaurus, which is a large code system
// that may only be available as a fragment on some terminology servers, potentially causing
// expansion warnings. This is expected and acceptable for this use case.
* $LNC#85337-4 "Estrogen receptor Ag [Presence] in Breast cancer specimen by Immune stain"
* $LNC#72382-5 "HER2 Ag [Units/volume] in Tissue by Immunoassay"
* $LNC#77637-7 "HLA-A and B and C (class I) IgG panel [Identifier] - Serum or Plasma by Immunoassay"
* $LNC#40557-1 "Progesterone receptor Ag [Presence] in Tissue by Immune stain"
* $LNC#85147-7 "PD-L1 by clone 22C3 in Tissue by Immune stain Report"
* $LNC#59025-7 "Neutrophil Ab [Units/volume] in Serum by Flow cytometry (FC)"
* $LNC#59003-4 "Lactoferrin Ab [Units/volume] in Serum by Immunoassay"
* $LNC#10495-0 "Insulin Ag [Presence] in Tissue by Immune stain"
* $LNC#16550-6 "Carbohydrates [Identifier] in Urine"
* $LNC#2569-2 "Lipids [Mass/volume] in Serum"
* $LNC#4551-8 "Hemoglobin A2/Hemoglobin.total in Blood"
* $LNC#19195-7 "Prostate specific Ag [Units/volume] in Serum or Plasma"
* $LNC#64083-9 "MGMT gene methylation score in Tissue by Molecular genetics method"
* $LNC#62862-8 "Microsatellite instability [Presence] in Tissue by Immune stain"
* $LNC#81704-9 "Microsatellite instability marker D17S250 in Cancer specimen Qualitative"
* $LNC#94077-5 "Tumor mutation burden [Interpretation]"
* $NCIT#C120465 "Homologous Recombination Repair Deficiency"

ValueSet:       KnowledgeBaseVersionVS
Id:             knowledge-base-version-vs
Title:          "Knowledge Base Version Codes"
Description:    "Value set for example terms to display the knowledge base version used to calculate and/or obtain data"
* ^experimental = false
* codes from system KnowledgeBaseCS