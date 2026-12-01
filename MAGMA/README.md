## Magma catalogue and verification

This directory contains a Magma representation of the 5,120 nonsolvable groups of order 3,840 in the Archer catalogue, together with data for the 143 explicit correspondences with groups already represented in the LMFDB.
https://news.mit.edu/2016/international-team-launches-atlas-mathematical-objects-0510

### Files

- `Archer_nonsolvable3840.m` — generator-image data for all 5,120 catalogue groups.
- `Archer_nonsolvable3840.zip` — compressed copy of the complete catalogue data file.
- `Archer_nonsolvable3840_LMFDB143.m` — the 143 LMFDB groups and their explicit maps to catalogue groups.
- `Verify_Archer_LMFDB143.m` — checks the 143 explicit isomorphisms.
- `Audit_Archer3840_LMFDB143_ClassesData.m` — computes `ClassesData` signatures for the full catalogue and tests colliding pairs with Magma's `IsIsomorphic`.

Keep the `.m` files in the same directory when running the verification scripts.

### Run the checks

Start Magma in this directory and run:

```magma
load "Verify_Archer_LMFDB143.m";

To run the full catalogue audit, use:

load "Audit_Archer3840_LMFDB143_ClassesData.m";

The audit groups catalogue entries by their ClassesData signatures, then tests every pair within each collision bucket using IsIsomorphic. Equal signatures alone are not treated as proof of isomorphism.

The GAP and Magma data are provided for reproducible computational checks of the order-3,840 catalogue and its LMFDB correspondences.

