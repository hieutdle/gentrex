# Answers for the presentation

Each answer starts with a short version to say out loud. The details under it
are for follow-up questions. All numbers come from the repository as of
25 November 2026, and each section names the file to check.

## Words to explain first

A listener without a medical background needs these few words. One sentence
each is enough.

| Word | Plain explanation |
| --- | --- |
| Gene | A stretch of DNA with the instructions for one protein. Humans have about 20,000. Each has a short name, such as BRCA1. |
| Variant | A place where a patient's DNA differs from the reference sequence. Most are harmless and a few cause disease. |
| Genetic test report | The PDF a laboratory sends to the doctor. It says which variants were found and what they mean. |
| Classification | The laboratory's verdict on a variant, on a five-step scale: pathogenic, likely pathogenic, uncertain significance (VUS), likely benign, benign. |
| Zygosity | Whether the variant is on one copy of the gene (heterozygous) or on both (homozygous). |
| HGVS | The standard way to write a variant. `c.5266dupC` means that the C at position 5266 of the gene's coding sequence is duplicated. `p.Gln1756Profs*74` is the effect on the protein. |
| Phenotype, clinical feature | What the doctor observes in the patient, such as seizures or short stature. |
| Karyotype | A description of the patient's chromosomes. `47,XX,+21` is a female with an extra chromosome 21. |
| Ontology | A dictionary in which every concept has one ID and its place in a hierarchy. "Seizure" and "epileptic fit" then get the same ID. |
| HGNC | The official list of human gene names. BRCA1 is HGNC:1100. |
| HPO | The Human Phenotype Ontology, a dictionary of about 19,000 clinical features. Seizure is HP:0001250. |
| MONDO | The Mondo Disease Ontology, a dictionary of diseases that merges older lists such as OMIM and Orphanet. Dravet syndrome is MONDO:0100135. |
| ClinVar | A public database in which laboratories record variants and their classifications. |

## Genetics basics in more detail

These go further than the table above, for when a listener asks.

### A picture to start with

Think of the genome as a set of instruction books.

- Each **chromosome** is one volume. A person has 46 volumes in 23 pairs. In
  each pair, one volume comes from the mother and one from the father.
- Each **gene** is a chapter, with the instructions for one protein.
- A **variant** is a spot where the patient's text differs from the
  reference text, like a typo.

### Classification: is the variant harmful?

Most variants are harmless. Everyone has millions of them. The lab's job is
to judge whether the variant it found causes the patient's disease. It
places the variant on a five-step scale:

| Classification | Meaning | What the doctor does |
| --- | --- | --- |
| Pathogenic | Causes disease. The evidence is strong. | Acts on it: diagnosis, treatment, testing relatives |
| Likely pathogenic | Probably causes disease, at roughly 90% certainty | Treated almost like pathogenic |
| Uncertain significance (VUS) | Not enough evidence either way | Does not act on it, and waits for new evidence |
| Likely benign | Probably harmless | Ignores it |
| Benign | Harmless | Ignores it |

The lab weighs evidence under fixed rules, the ACMG guidelines of 2015.
Examples of evidence:

- How common the variant is in healthy people. A variant that 5% of people
  carry can't cause a rare disease.
- Whether it breaks the protein. A change that cuts the protein short is
  more suspicious than one that swaps a single building block.
- Whether it travels with the disease in the family.
- Whether lab experiments show the protein no longer works.

A VUS is the most common source of confusion. It means "we don't know yet",
not "a little bit harmful". As evidence collects in databases such as
ClinVar, a VUS is later reclassified, most often to benign.

A good analogy is a court verdict on a scale from "guilty" to "innocent",
with "not enough evidence" in the middle.

### Zygosity: one copy or both?

Each gene comes in two copies, one from each parent. Zygosity says how many
of them carry the variant.

| Term | Meaning | Example |
| --- | --- | --- |
| Heterozygous | The variant is on one copy. The other copy is normal. | One changed CFTR copy |
| Homozygous | The variant is on both copies | Two changed CFTR copies |
| Hemizygous | There is only one copy, and it carries the variant | A gene on the X chromosome in a male, because males have only one X |

Zygosity matters because it decides whether the patient is ill. It works
together with how the disease is inherited:

- **Recessive disease**, such as cystic fibrosis. Both copies must be broken
  to cause disease, because one working copy is enough. A heterozygous
  person is healthy but is a **carrier**, and can pass the variant to their
  children. A homozygous person has the disease.
- **Dominant disease**, such as the BRCA1 cancer risk. One broken copy is
  enough, so a heterozygous person is affected.
- **X-linked recessive disease**, such as Duchenne muscular dystrophy. A
  male with the variant has no second copy to make up for it, so he is
  affected. A female with it usually is a carrier.

This is why a wrong zygosity counts as a clinical error in the benchmark.
"Heterozygous" instead of "homozygous" can turn a sick patient into a
healthy carrier on paper.

### Karyotype: are the chromosomes complete?

A karyotype is a description of all of a patient's chromosomes, seen under a
microscope. In the book picture, it counts the volumes and checks whether
any volume is missing, doubled or has pages swapped with another. It can't
see single typos, because those are far too small for a microscope.

It is written in a standard notation called ISCN:

| Karyotype | Meaning |
| --- | --- |
| `46,XX` | 46 chromosomes, female. Normal. |
| `46,XY` | 46 chromosomes, male. Normal. |
| `47,XX,+21` | 47 chromosomes, female, with an extra chromosome 21. This is Down syndrome. |
| `45,X` | 45 chromosomes, only one X. This is Turner syndrome. |
| `46,XY,t(11;22)(q23;q11.2)` | A male with all his chromosome material, but pieces of chromosomes 11 and 22 have swapped places (a translocation). |

The last example is often healthy, because nothing is missing. It can still
cause miscarriages or an affected child, because the child may inherit an
unbalanced set.

Different tests look at the genome at different sizes:

| Test | What it sees | In the book picture |
| --- | --- | --- |
| Karyotype | Whole chromosomes and large pieces | Missing or extra volumes |
| Chromosomal microarray | Smaller missing or extra stretches (copy-number changes) | Missing or doubled chapters |
| Sequencing (panel, exome, genome) | Single letters | Typos |

That is why the Gentrex schema has a separate `karyotype` field and a
`copy_number` field next to the HGVS fields. Each kind of test reports its
findings in a different form.

### The kinds of genetic test

The benchmark covers 11 kinds of test. They differ in how much of the
genome they read and in what form they report a finding, so each gives
Gentrex a different kind of report to read.

**Multigene panel (20%).** The lab reads a chosen list of genes that fit one
clinical question, such as 150 genes known to cause epilepsy. In the book
picture, it reads only the chapters that matter for the patient's symptoms.
It is the most common diagnostic test, so it gets the largest share.

**Exome or genome (17%).** An exome reads the protein instructions of all
about 20,000 genes at once, which is only 1 to 2% of the DNA. A genome reads
all 3 billion letters, including the long stretches between genes. Doctors
order them when the symptoms don't point to a clear group of genes, or when
a panel found nothing. The parents are often tested at the same time (a
trio), to see whether a variant is new in the child (de novo) or inherited.
These reports are long, and they often have secondary findings, which are
variants unrelated to the reason for testing that the patient may still want
to know about, such as a BRCA1 cancer risk.

**Carrier screen (16%).** A test of healthy people, usually a couple
planning a pregnancy. It looks for variants in genes of recessive diseases,
such as CFTR for cystic fibrosis or HEXA for Tay-Sachs disease. A carrier is
healthy, but if both partners carry a variant in the same gene, each child
has a 1 in 4 chance of the disease. The result is "carrier" or "negative",
not "positive", which is why `carrier` is its own result category.

**Chromosomal microarray (12%).** It finds missing or extra stretches of DNA
(copy-number changes), from about 50,000 letters to whole chromosome arms.
These are too small for a karyotype and usually too large for sequencing. It
is the first test for children with developmental delay, autism or birth
defects. A finding is written like `arr[GRCh37] 17p11.2(16761827_20304681)x3`,
which means that this region of chromosome 17 is there in three copies
instead of two. The positions depend on the reference genome, GRCh37 or
GRCh38, which is why the schema has a `genome_build` field.

**Single gene (9%).** The lab reads one gene, when the doctor already
suspects one disease, such as the DMD gene for Duchenne muscular dystrophy.
It often includes a search for deleted or doubled exons, the pieces of a
gene.

**One known variant (7%).** The lab checks only one exact variant that was
already found in a relative. After a mother is found to carry BRCA1
`c.5266dupC`, her sisters are tested for that variant alone. The answer is
yes or no. A negative report still names the variant it looked for, which
makes it a trap for extraction, because that variant is not the patient's.

**Repeat expansion (5%).** Some diseases are caused by a short piece of text
that is repeated too many times, like a stutter. In FMR1, the piece is CGG.
Up to about 44 repeats is normal, 55 to 200 is a premutation (the person is
usually healthy, but the repeat can grow in their children), and more than
200 causes fragile X syndrome. HTT with 40 or more CAG repeats causes
Huntington's disease, and C9orf72 with a long GGGGCC repeat causes ALS and
frontotemporal dementia. Normal sequencing can't count long repeats, so a
special test measures them. The report gives numbers, such as
"30 and 56 CGG repeats", one per copy of the gene.

**Chromosome analysis, or karyotype (5%).** Explained in the section on
karyotypes above.

**Mitochondrial genome (4%).** Mitochondria are the power plants of the
cell. They have their own small DNA of 16,569 letters, separate from the
chromosomes and inherited only from the mother. A cell has hundreds of
copies of it, and a variant can be on only some of them. This is called
heteroplasmy and is given as a percentage, such as "Heteroplasmic (28%)".
The more copies carry the variant, the worse the disease usually is. That is
why zygosity has the extra values `heteroplasmic` and `homoplasmic`. The
variants are written with `m.`, as in `m.3243A>G`, which causes MELAS.

**SMN1 copy number (3%).** Spinal muscular atrophy, a disease that weakens
the muscles of babies, is mostly caused by a missing gene, not a typo. The
test counts the copies of SMN1. Zero copies means the child is affected, one
copy means a healthy carrier, and two or more is normal. A nearby backup
gene, SMN2, softens the disease, so the report also gives its copy number.
There are treatments now, and many countries test newborns for it. The
report gives counts, not variants, which is why the schema has a
`copy_number` field.

**Methylation test (2%).** Methylation is a set of chemical tags on DNA
that switch genes off without changing the letters. In one region of
chromosome 15 (15q11.2-q13), some genes are normally active only on the copy
from the father, and others only on the copy from the mother. This is called
imprinting. If the father's active copy is missing, the child has
Prader-Willi syndrome. If the mother's is missing, Angelman syndrome. The
test reads the pattern of tags. A positive result can come without any
variant at all, so the record has a positive result and an empty variant
list. The schema says this explicitly, because the model's first instinct
was to make the abnormal pattern a variant.

## 1. How are the reports generated?

**Short answer.** Code decides the content of every report first, from public
databases, and writes it to a truth file. A language model then writes only
the free text around those values. A template prints both as a PDF, and a
check confirms that the PDF really contains the truth. Real reports can't be
shared because they hold patient data, so this gives a test set with known
answers that anyone can rebuild.

**Why the truth comes first.** A model that invents the values while writing
the report can contradict itself. It may give a protein change that doesn't
follow from the DNA change, or a table and a paragraph with different
zygosities. Then nobody knows what the right answer is. With the truth fixed
first, every value has one known answer.

**The five steps** (`gentrex-bench/generator/`):

1. **Sample the case** (`sample.py`). Code draws everything from a random
   stream that starts from a seed, `gentrex-synthetic-2`. The same seed and
   the same reference files always give the same 300 cases.
2. **Write the text** (`write.py`, `prompt.md`). A language model gets a short
   card with the test, the patient's age and sex, the result and the variants.
   It answers with six pieces of text, such as a summary and an
   interpretation. That is about 1,500 tokens per report.
3. **Fill and print** (`fill.py`, `render.py`). Code fills the template's HTML
   with the truth and the model's text. Chrome prints it as a PDF.
4. **Check** (`check.py`). Code reads the PDF's text and compares it with the
   truth. A report that fails is written again, up to three attempts.
5. **Scan** (`scan.py`). Each PDF also gets a scanned copy and a faxed copy.

**How the truth is sampled, in order:**

1. **The test and its result.** The kind of test is drawn first, for example
   a multigene panel. Each kind has its possible results. A panel can be
   positive, negative, VUS only, or positive with a VUS.
2. **The clinical area.** Panels, exomes and single-gene tests belong to one
   of nine areas, such as epilepsy, cardiomyopathy or hereditary cancer. The
   area gives the genes, the patient's age range and the reason for testing.
3. **The variants.** They are real variants from ClinVar's release of
   November 2026, in the genes of the test. A variant qualifies only when
   laboratories agree on its classification, and when its disease has a MONDO
   ID, a mode of inheritance and features in HPO. No variant is used twice in
   the benchmark.
4. **The patient.** The patient follows from the finding. An X-linked
   recessive finding makes the patient male. A patient diagnosed with a
   recessive disease is homozygous. The patient's clinical features are two
   to five of the disease's most frequent features in HPO.
5. **The template, IDs, dates and challenges.** The case gets a report
   template that reports its kind of test, IDs and dates in that template's
   formats, and one or two challenges (question 2).

So the gene, the HGVS change, the classification, the disease and all IDs are
real and consistent with each other. Only the patient is invented.

**What the model may not write.** The prompt forbids IDs, dates, names, the
patient's features, karyotypes, array results and genomic positions, because
code prints those. The writing model must not be a Gemma model, because
Gentrex extracts with Gemma and would then read text that its own model
family wrote. The default is Meta's Muse Glimmer 30B.

**What the check requires.** Every page has the "synthetic" footer. Every
value of the truth and every distractor is in the text. The text names no
DNA change, protein change or karyotype other than those of the truth. The
last rule catches a model that copies a variant wrongly.

**The three copies.** `native` is the PDF as printed, with its text stored
inside. `scan` is page images with a slight skew, blur and noise. `fax` is
black and white at lower resolution with speckles. All three share one truth
file, so a drop in accuracy from native to fax comes from the scanning alone.

**Good sentence for the talk.** "The language model writes the prose, and
code writes the facts."

Source: `docs/development/benchmark-generator.md`.

## 2. What are the templates and the challenges?

### Templates

**Short answer.** A template is one laboratory's report form. Every
laboratory has its own layout, like a letterhead. The header fields, the
place of the result, the variant table and the wording stay the same between
that lab's reports, and only the patient's values change. Gentrex has to read
all of these layouts without a parser for each one, so the benchmark needs
many of them.

**Where they come from.** Genetics labs publish sample reports with made-up
patients on their websites. 61 of these, from Ambry, Blueprint,
PreventionGenetics, Labcorp, ARUP, Invitae and the NHS, were sorted into 21
layout families. Each family became one template. The lab names are invented
colours with the real lab's first letter, such as Indigo for Invitae. The
sentences are rewritten, so no lab's own text is copied.

**What a template fixes:**

- the header fields and their labels,
- how the result and the variants are shown (a banner, a table, one line),
- the lab's fixed text, such as methods and limitations,
- the wording of values, for example "HET" for heterozygous, and
- the formats of IDs and dates.

Two templates follow the UK's NHS style, with day-first dates and the NHS
number.

### The share of each kind of test

| Test | Share | Cases of 300 |
| --- | --- | --- |
| Multigene panel | 20% | 60 |
| Exome or genome | 17% | 51 |
| Carrier screen | 16% | 48 |
| Chromosomal microarray | 12% | 36 |
| Single gene | 9% | 27 |
| One known variant | 7% | 21 |
| Repeat expansion (FMR1, HTT, C9orf72) | 5% | 15 |
| Chromosome analysis (karyotype) | 5% | 15 |
| Mitochondrial genome | 4% | 12 |
| SMN1 copy number | 3% | 9 |
| Methylation test | 2% | 6 |

[The kinds of genetic test](#the-kinds-of-genetic-test), above, explains
what each test is.

**How these shares were chosen.** They are set by hand in `_KIND_WEIGHTS` in
`sample.py`. They are a design choice and not a measurement of how often a
hospital sees each test. The common sequencing tests get the most cases, and
each rare kind still gets enough cases to show whether Gentrex can read it at
all. Results are reported per kind of test, so a reader can weigh them by
their own hospital's mix. Expect this question, and say it openly.

### The share of each template

Each template gets 12 to 18 of the 300 cases. The numbers can't be equal,
because the shares of the tests are fixed first and a template only gets
cases of the tests it reports. The `karyotype` template is the only one for
chromosome analysis, so it gets exactly that test's 15 cases. The four
templates that report only carrier screens share the 48 carrier cases, 12
each.

The spreading is done before any case is drawn. The kinds of test that the
fewest templates report are placed first. Then cases move from fuller to
emptier templates until every template has at least 12.

### Challenges

**Short answer.** A challenge makes a report harder in one known way that
real reports show. The truth file records each case's challenges, so the
results can be split by challenge and show what Gentrex is weak at.

| Challenge | What it does to the report |
| --- | --- |
| `split_table` | The variant table breaks across two pages |
| `late_page` | Needed values come late, after a cover sheet or on a last page |
| `similar_ids` | Other IDs that look like the lab number or the patient ID |
| `distractor_variants` | A gene list or an example variant that isn't the patient's finding |
| `family_history` | A relative's feature, as "maternal aunt with seizures" |
| `negated_features` | A feature that is absent or uncertain, as "no seizures" |
| `unusual_notation` | An old gene name, a one-letter protein change such as p.R412W, or a rare date format |
| `missing_values` | A value is left out or reads "Not provided" |

**How the rates are chosen.** Each case draws one or two challenges, with
equal chance of one or two. The challenge that has been used least so far is
taken first. This keeps them balanced, so each of the eight appears in 49 to
52 of the 300 cases. About 50 cases per challenge is enough to compare a
challenge with the rest. A challenge that can't change a report is dropped
from it, such as an old gene name for a gene that never had one. That leaves
12 cases without a challenge.

Four more variations belong to no challenge, and each fitting case gets one
at a rate of 1 in 10: a second variant, parents' columns in an exome, the
variant repeated in the prose, and an unclear specimen such as
"Saliva/Buccal".

Each report also gets zero to five appendix pages, such as methods or
billing. With them, the reports have about as many pages as the public
sample reports, which have a median of six. These pages are what
`gentrex select` has to drop.

**Why not draw challenges at their real-world rate.** Nobody has measured
those rates, and a rare challenge would then appear in too few cases to say
anything about it. Balanced challenges answer "how much does this one
hurt?", which is the question the benchmark asks.

Source: `docs/development/benchmark-generator.md`, sections Templates and
Challenges, and `docs/development/benchmark.md`.

## 3. How does page selection work, and why this way?

**Short answer.** A report has about six pages, and the findings sit on two
or three of them. The rest is methods, disclaimers and billing.
`gentrex select` asks the model three yes/no questions about each page and
keeps the page if any answer is yes. It doesn't read the answer the model
writes. It reads how probable "Yes" is as the first word, which gives a score
between 0 and 1.

**The three questions:**

- `has_result`: does this page state the patient's result or list the
  variants found?
- `has_phenotype`: does this page describe the patient's own symptoms or the
  reason for testing?
- `has_dates`: does this page list the dates of the specimen or the report?

**How the score is read.** The model computes a probability for every
possible first word before it writes anything. Gentrex asks the server for
the 20 most likely ones:

| First word | Probability |
| --- | --- |
| `Yes` | 0.951 |
| `No` | 0.041 |
| ` yes` | 0.002 |

The spellings of the same answer are added up, so yes has 0.953 and no has
0.041. The score is 0.953 / (0.953 + 0.041) = 0.96. A page is kept at 0.5 or
more (`select.keep_threshold`).

**Why it is better than sending all pages:**

- **Fewer distractors.** The dropped pages are where the traps are. Methods
  pages give example variants, and panel descriptions list hundreds of genes.
  A model that never sees them can't extract them.
- **Shorter input.** Extraction reads about half the pages. Long reports
  stay inside the context length, the most text one request can hold.
  Without selection, a long report can exceed it, and its request fails.
- **Less time on the expensive step.** Extraction writes a long JSON record.
  Selection writes nothing, so it costs little more than reading the page.

**Why it is better than asking "which pages are important?":**

- **"Important" is vague.** A methods page is important in some sense. Three
  concrete questions say exactly what to look for.
- **Each decision can be explained.** `decisions.jsonl` shows which question
  kept a page and with what score. A person can check why a page was dropped.
- **It can be tuned without the model.** The scores are saved, so another
  threshold can be tried offline, and a question can be reworded or added.
- **A score instead of a written answer.** A written list of page numbers
  has no confidence, and the model can name a wrong page number. Asking
  about one page at a time has no such error.
- **Fair comparison built in.** The benchmark can run both alternatives on
  the same pages and model. `--no-select` sends all pages, and
  `--select-methods` tries one general question per page and a per-page
  extraction (`gentrex-bench/select_methods.py`).

**It fails safe.** A page is kept whenever Gentrex can't tell: OCR failed, a
request failed, or the model's first word was neither Yes nor No. Dropping a
result page loses data, and keeping an extra page only costs time.

**How the method came about** (adjust this to your own account):

1. The first observation was that most pages of a report describe the test
   and not the patient.
2. The cheapest way to use a language model as a classifier is a yes/no
   question, because the answer is one token and its probability is already
   computed when the model has read the page.
3. The questions follow the fields of the extraction schema. One covers the
   result and variants, one the clinical features.
4. The third question came from an error. In the first benchmark run, one
   template printed the specimen dates only in a table on a later page
   without the result. Selection dropped that page, and 27 values were lost.
   `has_dates` was added for it. In a small probe on the 21 example reports,
   the values lost on dropped pages fell from 18 to 1, while the kept pages
   rose from 46 to 52 of 65.

**Be ready for this.** The measured comparison against all pages and against
one general question comes from the Minerva runs. Put those numbers on the
slide from `scores.md` (table under Pages) before the talk. The repository
doesn't hold them yet.

Source: `docs/user-guide/select.md`, `docs/development/run-benchmark.md`
(Compare ways to choose pages).

## 4. How was the extraction schema designed?

**Short answer.** The schema is the list of fields that Gentrex fills for
each report, 18 for the report and 19 for each variant. It serves two
purposes at once. The model reads it to learn what each field means, and the
server enforces it, so the answer is always valid JSON with every field.

**Where the fields come from** (adjust this to your own account):

- **What reports print.** The fields are what the public sample reports
  state: patient IDs, dates, specimen, test, result, clinical features and
  the variants.
- **What the output formats need.** Phenopackets, FHIR and OMOP all need the
  gene, the HGVS change, the classification, the zygosity and the disease.
- **Coverage of test kinds.** `karyotype`, `genome_build` and `copy_number`
  were added when the scope grew from sequencing tests to chromosome tests.

**Four design rules:**

1. **Copy first, then categorize.** A field with fixed categories comes
   right after a `_raw` field with the report's own words. The model writes
   fields in schema order, so it first copies "Pathogenic (Class 5)" and then
   picks `pathogenic`. The original wording stays, and a person can check
   the choice.
2. **Every field can be null.** Without that, the model must invent a value
   when the report states none.
3. **Nothing that a lookup can give.** The schema has no ClinVar IDs,
   dbSNP IDs or population frequencies. A database lookup by gene and HGVS
   gives them more reliably than a model copying them.
4. **Descriptions are written for the model.** Each says what the field
   holds and when to leave it empty. Several were sharpened after the first
   benchmark run. The MRN description now says that an account or order
   number isn't the patient's. The variants description says that a normal
   result, such as two copies of SMN1, is no variant.

**Checks after the answer.** Gentrex looks for every copied value in the
text of the pages. A value that isn't there is listed in `not_in_pages`,
because the model may have filled it in from its own knowledge. Each
variant's page number is set by code, by finding its DNA change in the page
texts.

The schema is a file, `schema.yaml`, and `--schema` replaces it, so another
hospital can add or remove fields without touching the code.

Source: `src/gentrex/defaults/schema.yaml`, `docs/user-guide/extract.md`
(How it works).

## 5. How does normalization work?

**Short answer.** Extraction copies what the report prints. Every lab prints
it differently, so the copies can't be compared. `gentrex normalize` turns
them into standard values. It uses rules and lookups, not a language model,
so it runs on a CPU in a minute or two and gives the same answer every time.

| Value | As printed | Standard value | How |
| --- | --- | --- | --- |
| Date | `29-JUN-1984` | `1984-06-29` | Rules for 11 date formats. An unreadable date becomes empty instead of a guess. |
| Specimen | `Blood in EDTA` | `whole_blood` | Word rules into 8 categories. Only if exactly one category matches. The FHIR and OMOP exports then give each category its SNOMED CT code, such as 258580003 for whole blood. |
| Overall result | "POSITIVE: One pathogenic variant and one VUS were identified." | `positive` | Rules on the lab's own statement, with the variants' classifications as a second opinion. |
| Gene | `MLL2` | `KMT2D`, HGNC:7133 | Lookup in the HGNC list: approved names first, then old names and aliases. |
| Disease | `Ataxia-telangiectasia` | MONDO:0008840 | Exact match on MONDO's labels and exact synonyms. |
| Clinical feature | `seizures since infancy` | the closest HPO term | Embedding similarity with two models. |

**Why IDs matter, for a lay listener.** One lab writes "fits", another
"seizures", a third "epileptic seizures". A search for the word "seizure"
misses two of them. With the HPO ID, one query finds all three. The
hierarchy adds more: a query for "neurodevelopmental delay" also finds the
patients with the more specific "delayed speech".

**Overall result.** The lab's statement decides, because the lab has already
weighed the variants. If the statement and the classifications disagree,
`overall_result_conflict` is true, and a person should check that report.

**Specimen.** No ontology is used here. Each of 8 categories has a word rule
(`src/gentrex/normalize/rules.py`), and upper and lower case don't matter:

| Category | Words it looks for |
| --- | --- |
| `whole_blood` | blood, whole blood |
| `buccal_swab` | buccal, cheek swab, OraCollect |
| `saliva` | saliva |
| `bone_marrow` | bone marrow |
| `amniotic_fluid` | amniotic fluid |
| `chorionic_villus` | chorionic villi, chorionic villus |
| `fibroblast` | fibroblast, fibroblasts |
| `tissue` | tissue, fresh tissue, frozen tissue, tumor tissue |

The category is kept only if exactly one rule matches. `Blood in EDTA`
becomes `whole_blood`, and `Blood and saliva` stays empty, because two rules
match. The FHIR and OMOP exports then give each category its SNOMED CT code
from a fixed table, such as 258580003 "Whole blood specimen". SNOMED CT is
the medical terminology that health record systems use. A short rule list is
enough because there are only a few specimen types, while the thousands of
clinical features and diseases need HPO and MONDO.

**Genes.** A symbol that is an old name of several genes is `ambiguous` and
gets no ID. Gentrex doesn't guess.

**Diseases.** Only exact names count. Abbreviations don't, because one
abbreviation often stands for several diseases. "RTS" is Rett syndrome in
MONDO, and labs also write it for Rubinstein-Taybi syndrome. A name such as
"SCN1A-related disorders" stays unmapped, because it isn't one disease. On
9,278 disease names from ClinVar, the lookup found the right ID for 95.2%,
and a wrong one for 0.2%.

**Clinical features.** An embedding is a list of numbers that a model
computes for a text, and texts with similar meanings get similar lists.
Gentrex has the embeddings of all 45,178 HPO names and synonyms. It embeds
each clinical feature and takes the closest names. Two models vote. SapBERT
learned biomedical synonyms, and EmbeddingGemma 2 learned general language.
The top five terms are kept as candidates, and `models_agree` says whether
both models chose the same first term. On GSC+, a public test set of 939
mentions, the first term was the experts' term for 67.1%, and the experts'
term was among the five for 86.0%. Where the models agreed, 78.5% were
right, and where they disagreed, 36.1%. So the flag tells a person which
matches to check first.

**Be ready for this.** 67% is the weakest number in the pipeline. The honest
answer is that the benchmark reports print HPO's own names, so the real
difficulty shows only on GSC+, and that the candidates and the agreement
flag exist for that reason.

Source: `docs/user-guide/normalize.md`, `evaluation_results/hpo-matching.md`,
`evaluation_results/mondo-matching.md`.

## 6. How are variants verified and normalized?

**Short answer.** A variant passes four checks. Each one writes a status and
never silently changes the copied value, so a person sees which variants to
look at.

**Check 1: is the value in the report at all?** (`gentrex extract`)
The copied text is searched in the pages. Only letters and digits are
compared, so line breaks and table borders don't matter.

| Extracted | On the page | Result |
| --- | --- | --- |
| `c.5266dupC` | `c.5266dupC` | found |
| `c.5266dupC` | `c.5266` at a line end, `dupC` on the next line | found |
| `c.5266dupC` | not printed | listed in `not_in_pages` |

**Check 2: is it valid HGVS?** (`hgvs_c_status`, `hgvs_p_status`)
The Mutalyzer HGVS parser reads the syntax.

| Value | Status | Why |
| --- | --- | --- |
| `c.5266dup` | `valid` | Current HGVS |
| `c.5266dupC` | `valid` | An older spelling that labs still print |
| `p.R412W` | `valid` | One-letter code |
| `c.5266duplication` | `invalid` | Not HGVS |
| `m.3243A>G` in the c. field | `invalid` | Another kind of change |

The check reads only the notation. It doesn't compare the change with the
gene's sequence, so `c.76A>T` is valid even if position 76 isn't an A.

**Check 3: is it a known variant?** (`clinvar_status`)
Gentrex looks for the c. change among ClinVar's variants of the same gene.

| Report | ClinVar | Status |
| --- | --- | --- |
| BRCA1 `c.5266dupC` | `NM_007294.4(BRCA1):c.5266dup` | `found`, with the ClinVar ID |
| The same on `NM_007294.3` | `NM_007294.4` | `found`, because the version doesn't count |
| The same c. change on another transcript | only on `NM_007294.4` | `other_transcript`, no ID |
| A change ClinVar doesn't have | none | `unmapped` |

The same c. change on another transcript can be a different variant, so
Gentrex gives no ID there. `unmapped` doesn't mean wrong, because many real
variants aren't in ClinVar.

**Check 4: do the DNA change and the protein change belong together?**
(`clinvar_hgvs_p_status`)
ClinVar's name of a variant ends with its protein change. Gentrex compares
that with the report's.

| Report's `hgvs_p` | ClinVar's | Status |
| --- | --- | --- |
| `p.(Arg412Trp)` | `p.Arg412Trp` | `same` |
| `p.R412W` | `p.Arg412Trp` | `same` |
| `p.Gln1756Profs*74` | `p.Gln1756fs` | `same` |
| `p.Arg421Trp` | `p.Arg412Trp` | `different` |

`different` is the useful one. It means a digit was probably misread, by OCR
or by the model, in either the DNA or the protein change.

**The gene uses ClinVar too.** MLL2 is an old name of KMT2D and an alias of
KMT2B. HGNC alone can't decide. If ClinVar has the variant's c. change for
only one of the two genes, that gene is taken, with `gene_status: clinvar`.

**What happens downstream.** A c. change with the status `invalid` is not
exported as an HGVS expression in FHIR and Phenopackets. The ClinVar ID goes
into the database and both exports.

**Limits to name.** Copy-number changes, repeat sizes and mitochondrial
changes aren't looked up in ClinVar. Checking a change against the
transcript's sequence isn't done yet.

Source: `docs/user-guide/normalize.md` (Variants), `docs/user-guide/extract.md`.

## 7. What do the SQL tables look like?

**Short answer.** `gentrex load` puts the records into eight tables, the
same in SQLite, PostgreSQL and MySQL. Four hold the reports and four hold
the HPO dictionary.

```
reports                       one row per report
├── variants                  one row per variant
└── patient_phenotypes        one row per clinical feature
    └── phenotype_candidates  the 5 candidate HPO terms of each feature

hpo_terms                     every HPO term with its label
hpo_ancestors                 every term with each term above it
hpo_release                   which HPO release is loaded
schema_version                the version of the tables
```

**What is in them:**

- `reports` has the patient IDs, dates, specimen, test, the overall result
  and the full JSON record.
- `variants` has the gene, HGNC ID, HGVS changes with their statuses,
  ClinVar ID, classification, zygosity, disease and MONDO ID.
- `patient_phenotypes` has the feature's text, whether the patient has it
  (`present`), the HPO ID and `models_agree`.

**Two conventions:**

- A column ending in `_raw` holds the text as printed, and the column
  without `_raw` holds the standard value. `date_of_birth_raw` is
  `29-JUN-1984`, and `date_of_birth` is the date 1984-06-29.
- `patient_key` links reports of the same patient. It is the MRN if the
  report has one, otherwise the submitter's patient ID, otherwise the file
  name. A patient with a panel and a later exome then counts once.

**Example 1.** Which patients carry a pathogenic BRCA2 variant?

```sql
SELECT DISTINCT r.patient_key
FROM variants v
JOIN reports r ON r.file = v.file
WHERE v.gene_symbol = 'BRCA2' AND v.classification = 'pathogenic';
```

**Example 2.** How many patients have a neurodevelopmental delay of any
kind?

```sql
SELECT count(DISTINCT r.patient_key) AS patients
FROM patient_phenotypes p
JOIN hpo_ancestors a ON a.hpo_id = p.hpo_id
JOIN reports r ON r.file = p.file
WHERE a.ancestor_id = 'HP:0012758' AND p.present;
```

The second query is why the HPO hierarchy is loaded. `hpo_ancestors` lists
each term with every term above it, so one join finds all the more specific
features too. `p.present` leaves out "no developmental delay".

Source: `docs/user-guide/database-tables.md`, `docs/user-guide/load.md`.

## 8. What are the export options, and why are they needed?

**Short answer.** The SQL tables are Gentrex's own format, good for a
researcher's own questions. Hospitals and research networks already have
systems that expect a standard format. Each export writes the same records
in one of those formats, so the data can go where it is needed without
anyone learning Gentrex's tables.

| Command | Format | Who uses it | What comes out |
| --- | --- | --- | --- |
| `gentrex load` | SQL tables | A researcher with their own questions | 8 tables in SQLite, PostgreSQL or MySQL |
| `gentrex export phenopackets` | GA4GH Phenopackets | Rare-disease research and diagnosis tools | One JSON file per patient |
| `gentrex export omop` | OMOP CDM | Hospital research databases, the OHDSI network | Rows in the standard tables of an existing database |
| `gentrex export omop-extended` | OMOP CDM plus 4 extra tables | The same, without losing fields | The same rows plus extension tables |
| `gentrex export fhir` | HL7 FHIR | Electronic health records such as Epic | One JSON Bundle per report |

### Phenopackets

A Phenopacket is a JSON file for one patient with their clinical features
and genetic findings. It is a standard of GA4GH, the Global Alliance for
Genomics and Health, and of ISO. Tools such as Exomiser and LIRICAL read it
to rank candidate diagnoses, and rare-disease centers exchange it. Shortened:

```json
{
  "subject": {"id": "mrn:SYN-MRN-0001", "sex": "FEMALE"},
  "phenotypicFeatures": [
    {"type": {"id": "HP:0001250", "label": "Seizure"}},
    {"type": {"id": "HP:0000365", "label": "Hearing impairment"}, "excluded": true}
  ],
  "interpretations": [{
    "diagnosis": {
      "disease": {"id": "MONDO:0100135", "label": "Dravet syndrome"},
      "genomicInterpretations": [{
        "variantInterpretation": {
          "variationDescriptor": {
            "geneContext": {"valueId": "HGNC:10585", "symbol": "SCN1A"},
            "expressions": [{"syntax": "hgvs.c", "value": "NM_001165963.4:c.4933C>T"}],
            "allelicState": {"label": "heterozygous"}
          },
          "acmgPathogenicityClassification": "PATHOGENIC"
        }
      }]
    }
  }]
}
```

This is where the IDs from normalization pay off. The format has no place
for free text such as "fits", only for HPO, MONDO and HGNC IDs.

### OMOP

The OMOP Common Data Model is a fixed set of tables, such as PERSON and
MEASUREMENT, that many hospitals fill with their health record data. Because
every hospital uses the same tables, one study can run at many hospitals
without the data leaving them. With the genetic reports in the same
database, one query can combine a variant with diagnoses and drugs from the
health record. One variant becomes these rows:

| Table | Row |
| --- | --- |
| PROCEDURE_OCCURRENCE | The test, as "Molecular genetic test" |
| MEASUREMENT | The variant, as "SCN1A gene variant measurement", value Present |
| MEASUREMENT | Its clinical significance, Pathogenic |
| MEASUREMENT | Its allelic state, Heterozygous |
| MEASUREMENT | Its gene, SCN1A |

### OMOP with extension tables

OMOP has no place for some fields, and it cuts long text to 50 characters.
`gentrex export omop-extended` writes the same standard rows and four extra
tables in a schema of their own. They keep each value at full length and add
fields such as the parental origin, the mode of inheritance and the HPO
candidates. Standard OMOP tools see no difference, because the standard
tables are unchanged.

### FHIR

FHIR is the HL7 standard for exchanging health data between systems. Data
comes in resources, such as a Patient or an Observation, and a Bundle is a
file with several of them. The Bundles follow HL7's Genomics Reporting
guide for FHIR R4, the release that Epic uses. One report becomes:

- a Patient with the MRN,
- a DiagnosticReport with the overall result,
- an Observation for each variant, with gene, HGVS and zygosity,
- an Observation for what the variant means, such as pathogenic for Dravet
  syndrome, and
- an Observation for each clinical feature.

This is the way back into the health record. The result arrived as a PDF,
and it returns as structured data that the record system can search.

**One sentence for the talk.** "SQL is for asking your own questions,
Phenopackets for rare-disease tools, OMOP for studies across hospitals, and
FHIR for the health record."

Source: `docs/user-guide/export-phenopackets.md`, `export-omop.md`,
`export-omop-extended.md`, `export-fhir.md`.
