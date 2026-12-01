# GAP archives: non-solvable groups of order 3,840
This project provides compact permutation-generator data for the 5120 non-solvable groups of order 3840 (designed for the LMFDB project)
https://www.lmfdb.org/Groups/Abstract/ 
https://news.mit.edu/2016/international-team-launches-atlas-mathematical-objects-0510

This directory contains five GAP archives covering the **5,120 isomorphism
types of non-solvable groups of order 3,840** in the Archer catalogue. Each
record gives permutation generators for a group, together with family-specific
metadata. The five `.g` files are also bundled in
[`NonSolvable_Groups3840_LMFDB_archive_Archer.zip`](NonSolvable_Groups3840_LMFDB_archive_Archer.zip).



## The five archives

| File | GAP variable | Family | Entries |
|---|---|---|---:|
| `SL25_generators_n64.g` | `SL25P_GeneratorArchive_n64` | Semicentral extensions with perfect residuum \(\mathrm{SL}(2,5)\) | 3,026 |
| `SL25_central_products_n64.g` | `SL25CP_Archive_n64` | Central products with perfect residuum \(\mathrm{SL}(2,5)\) | 649 |
| `BA1920_fast_34_archive.g` | `BA1920_FastArchive` | Extensions with perfect residuum of order 1,920 and centre of order 2 | 34 |
| `GC3840_nocentre_archive.g` | `GC3840_NoCentreArchive` | Extensions with centreless perfect residuum | 1,404 |
| `GC3840_perfectgroups_archive.g` | `GC3840_Perfect3840Archive` | Perfect groups of order 3,840 | 7 |
| **Total** |  |  | **5,120** |

## Loading a group

Run GAP from this directory, or use the appropriate path in each `Read`
command. For example, to load the first group in the semicentral archive:

```gap
Read("SL25_generators_n64.g");;
r := SL25P_GeneratorArchive_n64[1];;
G := Group(r.generators);;
Size(G);  # 3840
```

The other archives use the same record field `generators`. Change the file and
archive variable as follows:

```gap
Read("SL25_central_products_n64.g");;
r := SL25CP_Archive_n64[1];;
G := Group(r.generators);;
Size(G);  # 3840
```

```gap
Read("BA1920_fast_34_archive.g");;
r := BA1920_FastArchive[1];;
G := Group(r.generators);;
Size(G);  # 3840
```

```gap
Read("GC3840_nocentre_archive.g");;
r := GC3840_NoCentreArchive[1];;
G := Group(r.generators);;
Size(G);  # 3840
```

```gap
Read("GC3840_perfectgroups_archive.g");;
r := GC3840_Perfect3840Archive[1];;
G := Group(r.generators);;
Size(G);  # 3840
```

The selected record also contains metadata such as its permutation degree,
family, and catalogue-specific identifiers. The available fields vary by
archive; inspect a record with `RecNames(r)`.

## Dependencies and scope

The archives contain explicit permutation generators in GAP syntax and can be
loaded with GAP's built-in `Read` and `Group` commands; no additional package is
needed to reconstruct the groups. These files provide the catalogue data.
Separate correspondence data are needed to load the explicit maps to the 143
order-3,840 groups currently represented in the LMFDB.
GAP non solvable group database of order 3840
