### Introduction

This profile provides guidance for the structured representation of **assayed RNA variants**. Gene fusions and other assayed RNA variants are reported at widely varying levels of detail, from precise DNA break coordinates and exon–exon junctions to gene-level and gene-family descriptions (see the [VICC fusions project](https://cancervariants.org/projects/fusions/)). Each level carries a different set of data elements and is potentially relevant to a different audience. 

The RNA Variant profile attempts to balance the extensive work on RNA variants by the research community with what labs are generally reporting today or foresee reporting in the near future, by making reference to a corresponding Molecular Sequence where necessary (see examples). The combination of an RNA Variant observation with a [Molecular Sequence](http://hl7.org/fhir/R4/molecularsequence.html) (in FHIR R6, Molecular Definition) can support capturing assayed RNA variant data at different granularities. 

#### Differentiation from other profiles

- **[DNA Variant](StructureDefinition-variant.html) profile**: The DNA Variant profile is designed for assayed DNA variants, whereas this profile is intended for assayed RNA variants.
- **[Molecular Biomarker](StructureDefinition-molecular-biomarker.html) profile**: The Molecular Biomarker profile is designed for aggregate or non-variant observations, whereas this profile mainly reports sequencing observations. In addition, RNA variants have specific data needs that would create confusion if added to the general Molecular Biomarker profile.
- **[Molecular Consequence](StructureDefinition-molecular-consequence.html) profile**: The Molecular Consequence profile is for inferred consequences of DNA variants, whereas this profile is intended for observations on assayed RNA variants.
- **[Molecular Sequence](http://hl7.org/fhir/R4/molecularsequence.html) resource** (in FHIR R6, Molecular Definition): The Molecular Sequence resource can provide precise nucleotide-level details of an RNA variant. The RNA Variant profile may include meta observations about the variant (e.g. exon numbers of each fusion partner), and can reference a more detailed Molecular Sequence as necessary.

#### Scope

In scope:

- Transcript fusions (e.g. EGFR::BRAF)
- Abnormal splicing isoforms (e.g. MET exon 14 skipping; AR-V7)
- Aberrant transcript isoforms (e.g. EGFRvIII)
- Guidance on DNA variant findings (such as translocations) that potentially underlie a transcript fusion finding

Out of scope:

- RNA editing events (e.g. mRNA adenosine-to-inosine change)
- Quantitative transcript levels
- Post-transcriptional chemical modifications
- Allele-specific expression imbalances
- Non-mRNA findings (e.g. presence of pathogenic lncRNA)
- Non-human RNA

### DNA vs. RNA Assayed Variants

Some gene fusions are inferable via DNA sequencing, whereas for some transcript fusions, there may be no underlying DNA variant, or the underlying DNA variant is not in and of itself recognizable as a gene fusion. DNA events that can result in transcript fusions include translocations, inversions, interstitial deletions, tandem duplications, insertions, and complex rearrangements. For some assayed RNA fusions, there may be no recognizable DNA change, where the basis of the transcript fusion is read-through transcription (e.g. SLC45A3::ELK4) or trans-splicing (e.g. JAZF1::SUZ12 in normal tissue). The following figure illustrates these scenarios. Testing laboratories should use the [DNA Variant](StructureDefinition-variant.html) (+/- [Molecular Consequence](StructureDefinition-molecular-consequence.html)) and/or RNA Variant profiles, depending on the exact nature of what was tested.

<div style="text-align: left; margin: 20px 0; clear: both; overflow: hidden;">
<img src="rna-variant-dna-vs-rna.png" alt="Five scenarios for representing a fusion finding, depending on what was assayed: a DNA variant only; a DNA variant plus an inferred molecular consequence; an RNA variant only (read-through, with no DNA change); the same fusion found in DNA and RNA; and a DNA mechanism (an inversion) with the resulting RNA fusion. The RNA Variant references the DNA Variant through derivedFrom." style="max-width: 100%; display: block; margin: 0; float: none; border: 1px solid #999;" />
</div>

### Attribute Level Guidance

#### identifier

Can be used to store the accession number in a variant database such as ClinVar, given for cross-reference.

#### derivedFrom

Can be used to reference:

1. an artifact from which the current observation is inferred (e.g. when deriving an observation from a more detailed [Molecular Sequence](http://hl7.org/fhir/R4/molecularsequence.html)); or
2. the (etiologic) DNA variant. In the RNA Variant profile, `derivedFrom` referencing a [DNA Variant](StructureDefinition-variant.html) asserts that the RNA finding is the observed consequence of that DNA variant (the etiologic link), not that its value was computed from it.

For multi-segment fusions, reference the first Molecular Sequence segment, and follow `MolecularSequence.pointer` for the rest.

#### component: gene-studied

In this profile, `gene-studied` with the [ordinal-position](StructureDefinition-ordinal-position.html) extension identifies a fusion partner (ordinal-position 0 = most 5′).

#### component: rna-hgvs

- **Must Support.** The component is optional because there are no r.HGVS expressions for some RNA variants (e.g. "EGFR::BRAF"). But the intent is that this component is **always** populated when the variant does have an r.HGVS representation.
- **Transcript selection.** Short-read sequencing often can't definitively determine the mRNA transcript. When the isoform is ambiguous, report on the MANE Select transcript unless the affected exon isn't in MANE Select; in that case, use a transcript that contains it.
- **Data normalization.** Use exon-aligned positions for fusion junctions and exon skipping, following HGVS's examples (DMD exon 8 skipping, TPM3::PDGFRB). Note that normalizing tools such as Mutalyzer may 3′-shift these descriptions. The figure below shows the two ways the same MET exon 14 skipping event can be written.

<div style="text-align: left; margin: 20px 0; clear: both; overflow: hidden;">
<img src="rna-variant-exon-aligned-hgvs.png" alt="MET exon 14 skipping written two ways: exon-aligned (NM_000245.4:r.2888_3028del, recommended) and 3′-shifted by Mutalyzer (NM_000245.4:r.2891_3031del). Both describe the same resulting RNA." style="max-width: 100%; display: block; margin: 0; float: none; border: 1px solid #999;" />
</div>

- **Junction-only vs. full-transcript HGVS.** Use "?" for the outer bounds (e.g. `NM_005228.5:r.?_2946::NM_002875.5:r.226_?`) when only the junction was assayed. Make sure the r.HGVS doesn't claim more than the assay observed.
- **Intronic positions.** Intronic positions require a genomic reference. An mRNA reference such as NM_000044.6 doesn't contain intron sequence, so any HGVS expression that uses intronic positions (e.g. 1885+8547) must name a genomic reference, with the transcript in parentheses. For AR-V7, that's `NC_000023.11(NM_000044.6):r.…`. This follows the [HGVS Reference Sequences](https://hgvs-nomenclature.org/stable/background/refseq/) page, which gives `NM_004006.2:c.357+1G>A` as not correct and `NC_000023.10(NM_004006.2):c.357+1G>A` as correct.
- **When there's no HGVS expression.** Gene-level fusions (EGFR::BRAF) and fusions with an unknown partner (FGFR2::?) that lack any positional coordinates don't have an r.HGVS representation. Use `gene-studied` plus `variation-code` text instead, along with an `rna-coding-change-type`.

#### component: variation-code

We recommend including [draft VICC / ClinGen fusion syntax](https://fusions.cancervariants.org/en/latest/) as a `variation-code`. Because the VICC guidelines are draft, this IG does not formally declare a VICC / ClinGen code system (the VICC string is simply sent as text), although we anticipate this in a future version.

#### component: reading-frame-preserved

When `rna-coding-change-type` already includes a Sequence Ontology in-frame or frameshift term, `reading-frame-preserved` duplicates it. The component is most useful for fusions and exon skipping, where the Sequence Ontology terms (transcript_fusion, exon_loss_variant) say nothing about frame.

#### component: fusion-exon-boundary

An exon number only means something on a specific transcript. `fusion-exon-boundary` is relative to the transcripts in `rna-hgvs`.

#### component: fusion-inserted-sequence-at-junction

Use uppercase single-letter DNA nucleotides (A, C, G, T) without ambiguity codes. This aligns with VICC / ClinGen syntax, but differs from the lowercase single-letter RNA nucleotides (a, c, g, u) found in r.HGVS.

### Relationship to GA4GH, VICC / ClinGen, and HGVS

This profile draws from similar concepts represented by other standards bodies:

- GA4GH has defined a [Gene Fusion](https://cat-vrs.ga4gh.org/en/1.1/concepts/Recipes/GeneFusion.html) specification that describes the representation of adjoined elements, with a possible intervening sequence.
- VICC / ClinGen has defined a [draft VICC / ClinGen fusion syntax](https://fusions.cancervariants.org/en/latest/) that describes the representation of positional information, exon boundaries, intervening sequences, reading frame preservation, and more.
- HGVS provides both [general fusion guidance](https://hgvs-nomenclature.org/stable/recommendations/general/) and specific guidance for the representation of [adjoined transcripts](https://hgvs-nomenclature.org/stable/recommendations/RNA/adjoined_transcript/).

Some of these external specifications include components designed for the representation of categorical, as opposed to assayed, RNA variants, and are therefore not applicable here. This profile provides a slot for including a VICC / ClinGen representation (component `variation-code`) and/or an HGVS fusion representation (component `rna-hgvs`).
