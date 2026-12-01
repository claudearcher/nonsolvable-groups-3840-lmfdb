# nonsolvable-groups-3840-lmfdb
GAP and Magma permutation-generator archives for the 5,120 non-solvable groups of order 3,840, with explicit verified isomorphisms matching the catalogue to all 143 groups of that order currently represented in the LMFDB. 
# Non-solvable groups of order 3,840

This project provides compact permutation-generator data for the non-solvable groups of order
\(3,840 = 60\cdot 64\), together with explicit identifications of the groups already represented
in the LMFDB. The data are intended to support reproducible computations and LMFDB
integration. https://www.lmfdb.org/Groups/Abstract/

## Catalogue

The catalogue contains 5,120 isomorphism types, organized into five archives:

| Family | Number |
|---|---:|
| Semicentral extensions with perfect residuum \(\mathrm{SL}(2,5)\) | 3,026 |
| Central products with perfect residuum \(\mathrm{SL}(2,5)\) | 649 |
| Extensions with perfect residuum of order 1,920 and centre \(C_2\) | 34 |
| Extensions with centreless perfect residuum | 1,404 |
| Perfect groups of order 3,840 | 7 |
| **Total** | **5,120** |

The five GAP archives are distributed in [`NonSolvable_Groups3840_LMFDB_archive_Archer.zip`](NonSolvable_Groups3840_LMFDB_archive_Archer.zip):

- `SL25_generators_n64.g`
- `SL25_central_products_n64.g`
- `BA1920_fast_34_archive.g`
- `GC3840_nocentre_archive.g`
- `GC3840_perfectgroups_archive.g`

The representations are substantially smaller than the original natural constructions. In the
current archive, about 95% have degree below approximately 104, and degree 56 is the most frequent.
Degrees are not claimed to be minimal in every case: some are proved minimal, while others are the
best compact representations found so far.

## LMFDB correspondences

The catalogue has been matched to the 143 non-solvable groups of order 3,840 already present in the
LMFDB. The companion GAP file `LMFDB3840_Archer_explicit_isomorphisms_143.g` records the LMFDB
labels, the corresponding catalogue entries, and explicit generator images. Its 143 maps were
verified to be bijective. The seven perfect groups also have a focused correspondence file,
`GC3840_LMFDB_Perfect3840_correspondences.g`.

When assembling this repository, include these correspondence files alongside the catalogue data.

## Loading a GAP record

For example, after loading `SL25_generators_n64.g` in GAP:

```gap
r := SL25P_GeneratorArchive_n64[1];;
G := Group(r.generators);;
Size(G);
```

The example record has order 3,840. Archive records also store family-specific metadata, such as
the source small-group identifier, the degree, and relevant quotient or orbit data.

## Magma example

`Magma version catalogue/Format_Archer_NonSolvable3840_for_LMFDB_online.m` is a small example
file for reconstructing permutation groups in Magma, including the online calculator. It is not a
Magma export of all 5,120 records. The GAP ZIP archive is the complete data bundle described above.

## Related order-3,840 representations

The 34 extensions with perfect residuum of order 1,920 arise from selected perfect groups
`PerfectGroup(1920,k)` with \(k\in\{1,2,3,5,6,7\}\), extended by a quotient of order 2. Companion
GAP data are available as `BA1920_semicentral_optimized_archive.g` (22 semicentral cases) and
`BA1920_central_products_archive.g` (12 central cases). The combined
`BA1920_fast_34_archive.g` is a convenient alternative, but its degree strategy is not minimal in
every case. The records identify the degrees proved minimal and those retained as compact known
representations.

## Scope

This repository records a computational catalogue and verified identifications with existing LMFDB
entries. It does not claim that the full 5,120-group catalogue has already been incorporated into
the live LMFDB.
