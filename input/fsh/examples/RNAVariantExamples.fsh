// RNA Variant examples, from "FHIR Genomics Proposal: RNA Variants" (2026-10-28).
// Each Observation conforms to the RNAVariant profile. Where the proposal gives a
// Molecular Sequence (R4 MolecularSequence), it is included and referenced from derivedFrom.

RuleSet: RNAVariantExampleCommon
* code = TbdCodesCS#rna-variant-assessment "RNA Variant Assessment"
* status = #final
* category[labCategory] = $OBSCAT#laboratory "Laboratory"
* category[geCategory] = $DIAGNOSTICSERVICE#GE "Genetics"
* subject = Reference(ExamplePatient)
* effectiveDateTime = "2026-10-28"
* performer = Reference(ExampleLab)
* valueCodeableConcept = $LNC#LA9633-4 "Present"

// ---------------------------------------------------------------------------
// 1. EGFR::BRAF (no break points specified)
// ---------------------------------------------------------------------------
Instance: RNAVariant-EGFR-BRAF
InstanceOf: RNAVariant
Description: "EGFR::BRAF transcript fusion, reported at the gene level with no break points specified, so there is no r.HGVS."
Usage: #example
* insert RNAVariantExampleCommon
* identifier.system = "https://civicdb.org/molecular-profiles"
* identifier.value = "4162"
* method = $NCIT#C101293 "Next Generation Sequencing"
* component[gene-studied][+].valueCodeableConcept = $HGNCID#HGNC:3236 "EGFR"
* component[gene-studied][=].code = $LNC#48018-6 "Gene studied [ID]"
* component[gene-studied][=].extension[ordinal-position].valueUnsignedInt = 0
* component[gene-studied][+].valueCodeableConcept = $HGNCID#HGNC:1097 "BRAF"
* component[gene-studied][=].code = $LNC#48018-6 "Gene studied [ID]"
* component[gene-studied][=].extension[ordinal-position].valueUnsignedInt = 1
* component[rna-coding-change-type].valueCodeableConcept = $SEQONT#SO:0001886 "transcript_fusion"
* component[rna-coding-change-type].code = TbdCodesCS#rna-coding-change-type "RNA Change Type"
* component[variation-code].valueCodeableConcept.text = "EGFR::BRAF"
* component[variation-code].code = $LNC#81252-9 "Discrete genetic variant"

// ---------------------------------------------------------------------------
// 2. EGFRvIII (exon 2-7 deletion, glioma)
// ---------------------------------------------------------------------------
Instance: RNAVariant-EGFRvIII
InstanceOf: RNAVariant
Description: "EGFRvIII, an aberrant EGFR transcript isoform lacking exons 2-7. derivedFrom references a Molecular Sequence that gives the deleted interval."
Usage: #example
* insert RNAVariantExampleCommon
* identifier.system = "https://civicdb.org/molecular-profiles"
* identifier.value = "308"
* method = $NCIT#C124261 "Whole Transcriptome Sequencing"
* derivedFrom = Reference(egfrviii-rna)
* component[gene-studied].valueCodeableConcept = $HGNCID#HGNC:3236 "EGFR"
* component[gene-studied].code = $LNC#48018-6 "Gene studied [ID]"
* component[rna-hgvs].valueCodeableConcept = $HGVS#"NM_005228.5:r.89_889del" "NM_005228.5:r.89_889del"
* component[rna-hgvs].code = TbdCodesCS#rna-hgvs "RNA Change (r.HGVS)"
* component[rna-coding-change-type].valueCodeableConcept = $SEQONT#SO:0001572 "exon_loss_variant"
* component[rna-coding-change-type].code = TbdCodesCS#rna-coding-change-type "RNA Change Type"
* component[variation-code][+].valueCodeableConcept.text = "EGFRvIII"
* component[variation-code][=].code = $LNC#81252-9 "Discrete genetic variant"
* component[variation-code][+].valueCodeableConcept = $NCIT#C101139 "EGFR NM_005228.3:c.89_889del"
* component[variation-code][=].code = $LNC#81252-9 "Discrete genetic variant"
* component[reading-frame-preserved].valueBoolean = true

Instance: egfrviii-rna
InstanceOf: MolecularSequence
Description: "EGFRvIII: NM_005228.5 with c.89..c.889 (0-based 349..1150) deleted."
Usage: #example
* type = #rna
* coordinateSystem = 0
* referenceSeq.referenceSeqId = $NCBIREFSEQ#NM_005228.5 "NM_005228.5"
* referenceSeq.orientation = #sense
* referenceSeq.windowStart = 0
* referenceSeq.windowEnd = 9905
* variant.start = 349
* variant.end = 1150
* variant.cigar = "801D"

// ---------------------------------------------------------------------------
// 3. MET exon 14 skipping
// ---------------------------------------------------------------------------
Instance: RNAVariant-MET-exon14-skipping
InstanceOf: RNAVariant
Description: "MET exon 14 skipping, an abnormal splicing isoform, written with exon-aligned positions."
Usage: #example
* insert RNAVariantExampleCommon
* identifier.system = "https://civicdb.org/molecular-profiles"
* identifier.value = "320"
* method = $NCIT#C124261 "Whole Transcriptome Sequencing"
* component[gene-studied].valueCodeableConcept = $HGNCID#HGNC:7029 "MET"
* component[gene-studied].code = $LNC#48018-6 "Gene studied [ID]"
* component[rna-hgvs].valueCodeableConcept = $HGVS#"NM_000245.4:r.2888_3028del" "NM_000245.4:r.2888_3028del"
* component[rna-hgvs].code = TbdCodesCS#rna-hgvs "RNA Change (r.HGVS)"
* component[rna-coding-change-type].valueCodeableConcept = $SEQONT#SO:0001572 "exon_loss_variant"
* component[rna-coding-change-type].code = TbdCodesCS#rna-coding-change-type "RNA Change Type"
* component[variation-code][+].valueCodeableConcept.text = "MET Exon 14 skipping"
* component[variation-code][=].code = $LNC#81252-9 "Discrete genetic variant"
* component[variation-code][+].valueCodeableConcept = $NCIT#C131179 "MET Exon 14 Skipping Mutation"
* component[variation-code][=].code = $LNC#81252-9 "Discrete genetic variant"
* component[reading-frame-preserved].valueBoolean = true

// ---------------------------------------------------------------------------
// 4. AR-V7 (delete terminal exons, add cryptic exon)
// ---------------------------------------------------------------------------
Instance: RNAVariant-AR-V7
InstanceOf: RNAVariant
Description: "AR-V7, an abnormal splicing isoform in which the terminal exons are replaced by a cryptic exon. The r.HGVS uses intronic positions, so it names a genomic reference with the transcript in parentheses."
Usage: #example
* insert RNAVariantExampleCommon
* identifier.system = "https://civicdb.org/molecular-profiles"
* identifier.value = "358"
* method = $NCIT#C124261 "Whole Transcriptome Sequencing"
* component[gene-studied].valueCodeableConcept = $HGNCID#HGNC:644 "AR"
* component[gene-studied].code = $LNC#48018-6 "Gene studied [ID]"
* component[rna-hgvs].valueCodeableConcept = $HGVS#"NC_000023.11(NM_000044.6):r.1886_*6778delins1885+8547_1885+9949" "NC_000023.11(NM_000044.6):r.1886_*6778delins1885+8547_1885+9949"
* component[rna-hgvs].code = TbdCodesCS#rna-hgvs "RNA Change (r.HGVS)"
* component[rna-coding-change-type].valueCodeableConcept = $SEQONT#SO:0001576 "transcript_variant"
* component[rna-coding-change-type].code = TbdCodesCS#rna-coding-change-type "RNA Change Type"
* component[variation-code][+].valueCodeableConcept.text = "AR-V7"
* component[variation-code][=].code = $LNC#81252-9 "Discrete genetic variant"
* component[variation-code][+].valueCodeableConcept = $NCIT#C128292 "Androgen Receptor Splice Variant 3"
* component[variation-code][=].code = $LNC#81252-9 "Discrete genetic variant"

// ---------------------------------------------------------------------------
// 5. FGFR2::? (unknown 3' partner)
// ---------------------------------------------------------------------------
Instance: RNAVariant-FGFR2-unknown-partner
InstanceOf: RNAVariant
Description: "FGFR2::? transcript fusion with an unknown 3' partner, so there is no r.HGVS."
Usage: #example
* insert RNAVariantExampleCommon
* identifier.system = "https://civicdb.org/molecular-profiles"
* identifier.value = "4684"
* method = $NCIT#C124261 "Whole Transcriptome Sequencing"
* component[gene-studied].valueCodeableConcept = $HGNCID#HGNC:3689 "FGFR2"
* component[gene-studied].code = $LNC#48018-6 "Gene studied [ID]"
* component[gene-studied].extension[ordinal-position].valueUnsignedInt = 0
* component[rna-coding-change-type].valueCodeableConcept = $SEQONT#SO:0001886 "transcript_fusion"
* component[rna-coding-change-type].code = TbdCodesCS#rna-coding-change-type "RNA Change Type"
* component[variation-code].valueCodeableConcept.text = "FGFR2::?"
* component[variation-code].code = $LNC#81252-9 "Discrete genetic variant"

// ---------------------------------------------------------------------------
// 6. EGFR::RAD51 e24::e4 (junction-only assay)
// ---------------------------------------------------------------------------
Instance: RNAVariant-EGFR-RAD51
InstanceOf: RNAVariant
Description: "EGFR::RAD51 e24::e4 transcript fusion from a junction-only assay, so the r.HGVS uses '?' for the outer bounds. derivedFrom references the first Molecular Sequence segment; follow its pointer for the second."
Usage: #example
* insert RNAVariantExampleCommon
* identifier.system = "https://civicdb.org/molecular-profiles"
* identifier.value = "5422"
* method = $NCIT#C18136 "Reverse Transcriptase-Polymerase Chain Reaction"
* derivedFrom = Reference(egfr-rad51-seg0-egfr)
* component[gene-studied][+].valueCodeableConcept = $HGNCID#HGNC:3236 "EGFR"
* component[gene-studied][=].code = $LNC#48018-6 "Gene studied [ID]"
* component[gene-studied][=].extension[ordinal-position].valueUnsignedInt = 0
* component[gene-studied][+].valueCodeableConcept = $HGNCID#HGNC:9817 "RAD51"
* component[gene-studied][=].code = $LNC#48018-6 "Gene studied [ID]"
* component[gene-studied][=].extension[ordinal-position].valueUnsignedInt = 1
* component[rna-hgvs].valueCodeableConcept = $HGVS#"NM_005228.5:r.?_2946::NM_002875.5:r.226_?" "NM_005228.5:r.?_2946::NM_002875.5:r.226_?"
* component[rna-hgvs].code = TbdCodesCS#rna-hgvs "RNA Change (r.HGVS)"
* component[rna-coding-change-type].valueCodeableConcept = $SEQONT#SO:0001886 "transcript_fusion"
* component[rna-coding-change-type].code = TbdCodesCS#rna-coding-change-type "RNA Change Type"
* component[variation-code][+].valueCodeableConcept.text = "EGFR::RAD51 e24::e4"
* component[variation-code][=].code = $LNC#81252-9 "Discrete genetic variant"
* component[variation-code][+].valueCodeableConcept.text = "NM_005228.5(EGFR):e.24::NM_002875.5(RAD51):e.4"
* component[variation-code][=].code = $LNC#81252-9 "Discrete genetic variant"
* component[reading-frame-preserved].valueBoolean = true
* component[fusion-exon-boundary][+].valueInteger = 24
* component[fusion-exon-boundary][=].extension[ordinal-position].valueUnsignedInt = 0
* component[fusion-exon-boundary][+].valueInteger = 4
* component[fusion-exon-boundary][=].extension[ordinal-position].valueUnsignedInt = 1

Instance: egfr-rad51-seg0-egfr
InstanceOf: MolecularSequence
Description: "EGFR::RAD51 segment 0: the EGFR 5' partner (NM_005228.5), up to the junction. windowStart is absent because only the junction was assayed."
Usage: #example
* type = #rna
* coordinateSystem = 0
* referenceSeq.referenceSeqId = $NCBIREFSEQ#NM_005228.5 "NM_005228.5"
* referenceSeq.orientation = #sense
* referenceSeq.windowEnd = 3207
* pointer = Reference(egfr-rad51-seg1-rad51)

Instance: egfr-rad51-seg1-rad51
InstanceOf: MolecularSequence
Description: "EGFR::RAD51 segment 1: the RAD51 3' partner (NM_002875.5), from the junction. windowEnd is absent because only the junction was assayed."
Usage: #example
* type = #rna
* coordinateSystem = 0
* referenceSeq.referenceSeqId = $NCBIREFSEQ#NM_002875.5 "NM_002875.5"
* referenceSeq.orientation = #sense
* referenceSeq.windowStart = 479

// ---------------------------------------------------------------------------
// 7. NM_152263.4:r.-82_775::aggcucccuugg::NM_002609.4:r.1580_*1924 (TPM3::PDGFRB)
// ---------------------------------------------------------------------------
Instance: RNAVariant-TPM3-PDGFRB
InstanceOf: RNAVariant
Description: "TPM3::PDGFRB transcript fusion with 12 nucleotides inserted at the junction (the HGVS adjoined-transcript example). derivedFrom references the first of three Molecular Sequence segments (TPM3, linker, PDGFRB), chained by pointer."
Usage: #example
* insert RNAVariantExampleCommon
* method = $NCIT#C158252 "Targeted Transcriptome Sequencing"
* derivedFrom = Reference(tpm3-pdgfrb-seg0-tpm3)
* component[gene-studied][+].valueCodeableConcept = $HGNCID#HGNC:12012 "TPM3"
* component[gene-studied][=].code = $LNC#48018-6 "Gene studied [ID]"
* component[gene-studied][=].extension[ordinal-position].valueUnsignedInt = 0
* component[gene-studied][+].valueCodeableConcept = $HGNCID#HGNC:8804 "PDGFRB"
* component[gene-studied][=].code = $LNC#48018-6 "Gene studied [ID]"
* component[gene-studied][=].extension[ordinal-position].valueUnsignedInt = 1
* component[rna-hgvs].valueCodeableConcept = $HGVS#"NM_152263.4:r.-82_775::aggcucccuugg::NM_002609.4:r.1580_*1924" "NM_152263.4:r.-82_775::aggcucccuugg::NM_002609.4:r.1580_*1924"
* component[rna-hgvs].code = TbdCodesCS#rna-hgvs "RNA Change (r.HGVS)"
* component[rna-coding-change-type].valueCodeableConcept = $SEQONT#SO:0001886 "transcript_fusion"
* component[rna-coding-change-type].code = TbdCodesCS#rna-coding-change-type "RNA Change Type"
* component[variation-code].valueCodeableConcept.text = "NM_152263.4(TPM3):e.1_8::AGGCTCCCTTGG::NM_002609.4(PDGFRB):e.11_23"
* component[variation-code].code = $LNC#81252-9 "Discrete genetic variant"
* component[reading-frame-preserved].valueBoolean = true
* component[fusion-exon-boundary][+].valueInteger = 8
* component[fusion-exon-boundary][=].extension[ordinal-position].valueUnsignedInt = 0
* component[fusion-exon-boundary][+].valueInteger = 11
* component[fusion-exon-boundary][=].extension[ordinal-position].valueUnsignedInt = 1
* component[fusion-inserted-sequence-at-junction].valueString = "AGGCTCCCTTGG"
* component[fusion-inserted-sequence-at-junction].code = TbdCodesCS#fusion-inserted-sequence-at-junction "Fusion Inserted Sequence at Junction"

Instance: tpm3-pdgfrb-seg0-tpm3
InstanceOf: MolecularSequence
Description: "TPM3::PDGFRB segment 0: TPM3 (NM_152263.4) c.-82..c.775."
Usage: #example
* type = #rna
* coordinateSystem = 0
* referenceSeq.referenceSeqId = $NCBIREFSEQ#NM_152263.4 "NM_152263.4"
* referenceSeq.orientation = #sense
* referenceSeq.windowStart = 0
* referenceSeq.windowEnd = 857
* pointer = Reference(tpm3-pdgfrb-seg1-linker)

Instance: tpm3-pdgfrb-seg1-linker
InstanceOf: MolecularSequence
Description: "TPM3::PDGFRB segment 1: the 12 nucleotides inserted at the junction."
Usage: #example
* type = #rna
* coordinateSystem = 0
* referenceSeq.referenceSeqString = "AGGCTCCCTTGG"
* referenceSeq.windowStart = 0
* referenceSeq.windowEnd = 12
* pointer = Reference(tpm3-pdgfrb-seg2-pdgfrb)

Instance: tpm3-pdgfrb-seg2-pdgfrb
InstanceOf: MolecularSequence
Description: "TPM3::PDGFRB segment 2: PDGFRB (NM_002609.4) c.1580..*1924."
Usage: #example
* type = #rna
* coordinateSystem = 0
* referenceSeq.referenceSeqId = $NCBIREFSEQ#NM_002609.4 "NM_002609.4"
* referenceSeq.orientation = #sense
* referenceSeq.windowStart = 2034
* referenceSeq.windowEnd = 5700
