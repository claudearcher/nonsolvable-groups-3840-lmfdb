README — Magma verification of the Archer order-3840 catalogue
================================================================

Purpose
-------

This package provides a first independent Magma check of:

  * the complete catalogue of 5,120 nonsolvable groups of order 3840;
  * the 143 explicit Archer–LMFDB correspondences;
  * the separation of the catalogue by Magma ClassesData, followed by exact
    IsIsomorphic tests for every ClassesData collision.

Files required
--------------

Place the following files in one directory:

  Archer_NonSolvable3840.m
      Complete catalogue of 5,120 groups, in Magma permutation-group format.

  Archer_nonsolvable3840_LMFDB143.m
      The 143 LMFDB groups and their explicit maps to Archer groups.

  Verify_Archer_LMFDB143.m
      Short verification script for the 143 explicit maps.

  Audit_Archer3840_LMFDB143_ClassesData.m
      Combined audit of the 143 maps and the 5,120-group ClassesData filter.

The companion file `Archer_nonsolvable3840_LMFDB143.m` loads
`Archer_NonSolvable3840.m`, so the spelling and capitalization should be kept
exactly as shown on case-sensitive systems.

Step 1 — Verify the 143 LMFDB correspondences
----------------------------------------------

Start Magma in the directory containing the four files and run:

  load "Verify_Archer_LMFDB143.m";

During the run, each correspondence should be printed as `OK`. The expected
summary is:

  Verified explicit isomorphisms: 143 / 143
  ALL 143 EXPLICIT ISOMORPHISMS VERIFIED

If a line begins with `FAIL`, stop and report the corresponding Archer ID and
LMFDB label.

Step 2 — Full catalogue and ClassesData audit
----------------------------------------------

Run:

  load "Audit_Archer3840_LMFDB143_ClassesData.m";

The first checkpoints should be:

  STEP 1 - Archer catalogue has 5120 entries: true
  STEP 2 - LMFDB correspondence file has 143 entries: true
  STEP 3 - all 143 explicit isomorphisms verified: true

The script then computes, for every group, the sorted `ClassesData` sequence.
For every conjugacy class, Magma records:

  < order of a representative, size of the conjugacy class >.

The script reports:

  STEP 5 - distinct ClassesData signatures: ... / 5120

Groups with equal signatures are placed in collision buckets. Every unordered
pair in every bucket is tested by Magma `IsIsomorphic`; consequently a bucket
of size 3 produces 3 tests, and a bucket of size 4 produces 6 tests.

The final report contains:

  Distinct ClassesData signatures: ...
  Collision buckets: ...
  Collision pairs tested: ...
  Isomorphic collision pairs: ...
  Non-isomorphic collision pairs: ...

The expected successful final decision is:

  DECISION: TRUE - all ClassesData collisions are resolved as
            non-isomorphic by Magma IsIsomorphic.

Interpretation
--------------

`ClassesData` is used only as a fast Magma-side discriminating filter. Equal
signatures do not imply isomorphism. They are resolved by the exact Magma
`IsIsomorphic` test.

In GAP, the `FingerPrintFF` invariant distinguished 99.9% of the 5,120 groups;
the seven remaining pairs were resolved with GAP's general
`IsomorphismGroups` function. The Magma audit is intended as an independent,
software-neutral confirmation.

References
----------

  https://groups.quendi.de/?order_min=3840&order_max=3840
  https://arxiv.org/abs/2608.26491

Contact
-------

Claude Archer
