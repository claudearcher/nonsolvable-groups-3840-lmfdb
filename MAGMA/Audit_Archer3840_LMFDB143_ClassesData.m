///////////////////////////////////////////////////////////////////////////
// Audit_Archer3840_LMFDB143_ClassesData.m
//
// First verifies the 143 explicit Archer -> LMFDB identifications.
// Then computes the sorted ClassesData signature for all 5120 Archer groups.
// Groups with the same signature are tested pairwise by IsIsomorphic.
//
// Required files in the same directory:
//   Archer_NonSolvable3840.m
//   Archer_nonsolvable3840_LMFDB143.m
//
// Run in Magma with:
//   load "Audit_Archer3840_LMFDB143_ClassesData.m";
///////////////////////////////////////////////////////////////////////////

print "============================================================";
print "ARCHER ORDER-3840 MAGMA AUDIT";
print "============================================================";

load "Archer_nonsolvable3840_LMFDB143.m";

///////////////////////////////////////////////////////////////////////////
// STEP 1: catalogue loading and the 143 explicit correspondences.
///////////////////////////////////////////////////////////////////////////

catalogueLoaded := (#Archer3840Archive eq Archer3840ArchiveCount);
print "STEP 1 - Archer catalogue has 5120 entries: ", catalogueLoaded;

if not catalogueLoaded then
    error "The Archer catalogue was not loaded completely.";
end if;

lmfdbCount := #ArcherLMFDB3840Archive;
print "STEP 2 - LMFDB correspondence file has 143 entries: ",
      (lmfdbCount eq 143);

if lmfdbCount ne 143 then
    error "The LMFDB companion file does not contain 143 entries.";
end if;

allMapsOK := true;

for r in ArcherLMFDB3840Archive do
    L := ArcherLMFDB3840Group(r);
    A := ArcherLMFDB3840Target(r);
    S := SymmetricGroup(r`targetDegree);
    images := [ A!(S!x) : x in r`imagesOfLMFDBGenerators ];
    isHom, phi := IsHomomorphism(L, A, images);
    thisMapOK := isHom;

    if isHom then
        thisMapOK := (#Kernel(phi) eq 1) and (#Image(phi) eq #A);
    end if;

    allMapsOK := allMapsOK and thisMapOK;

    if thisMapOK then
        print "  TRUE  Archer(", r`catalogueId, ") -> ",
              r`lmfdbLabel;
    else
        print "  FALSE Archer(", r`catalogueId, ") -> ",
              r`lmfdbLabel;
    end if;
end for;

print "STEP 3 - all 143 explicit isomorphisms verified: ", allMapsOK;

///////////////////////////////////////////////////////////////////////////
// STEP 4: ClassesData signatures for the complete Archer catalogue.
///////////////////////////////////////////////////////////////////////////

// Wrapper retained under an Archer-specific name so that Magma's intrinsic
// ClassesData remains visible and unchanged.
function ArcherClassesData(G)
    D := ClassesData(G);
    Sort(~D);
    return D;
end function;

// Short public name corresponding to the requested ClasseData(G) routine.
function ClasseData(G)
    return ArcherClassesData(G);
end function;

// The associative array is indexed by Sprint(signature).  Equal sorted
// ClassesData sequences therefore go into the same bucket.
buckets := AssociativeArray();
allKeys := [];
groupsById := AssociativeArray();

print "STEP 4 - computing ClassesData for all 5120 groups ...";

for i in [1..#Archer3840Archive] do
    r := Archer3840Archive[i];
    G := ArcherGroup(r);
    id := r`catalogueId;
    D := ClasseData(G);
    key := Sprint(D);

    groupsById[id] := G;

    if IsDefined(buckets, key) then
        bucket := buckets[key];
        Append(~bucket, id);
        buckets[key] := bucket;
    else
        buckets[key] := [id];
        Append(~allKeys, key);
    end if;

    if (i mod 250) eq 0 then
        print "  processed ", i, " / ", #Archer3840Archive;
    end if;
end for;

differentSignatures := #Keys(buckets);
print "STEP 5 - distinct ClassesData signatures: ",
      differentSignatures, " / ", #Archer3840Archive;

///////////////////////////////////////////////////////////////////////////
// STEP 6: exact IsIsomorphic tests inside every collision bucket.
// All unordered pairs are tested, so triples and quadruples are handled.
///////////////////////////////////////////////////////////////////////////

collisionBuckets := 0;
collisionPairs := 0;
isomorphicPairs := 0;
nonisomorphicPairs := 0;

print "============================================================";
print "STEP 6 - ClassesData collision buckets";
print "============================================================";

for key in allKeys do
    ids := buckets[key];

    if #ids gt 1 then
        collisionBuckets +:= 1;
        print "ClassesData collision with ", #ids,
              " groups: ", ids;

        for a in [1..#ids] do
            for b in [1..#ids] do
                if a lt b then
                    id1 := ids[a];
                    id2 := ids[b];
                    collisionPairs +:= 1;
                    G1 := groupsById[id1];
                    G2 := groupsById[id2];
                    t := Cputime();

                    // In a conditional Magma uses the Boolean result only;
                    // no large isomorphism map is printed.
                    if IsIsomorphic(G1, G2) then
                        isomorphicPairs +:= 1;
                        print "  Archer(", id1, ") vs Archer(", id2,
                              ") : ISOMORPHIC ; time = ",
                              Cputime(t), " seconds";
                    else
                        nonisomorphicPairs +:= 1;
                        print "  Archer(", id1, ") vs Archer(", id2,
                              ") : NON-ISOMORPHIC ; time = ",
                              Cputime(t), " seconds";
                    end if;
                end if;
            end for;
        end for;
    end if;
end for;

if collisionBuckets eq 0 then
    print "No ClassesData collisions were found.";
end if;

print "============================================================";
print "FINAL SUMMARY";
print "============================================================";
print "Catalogue loaded: ", catalogueLoaded;
print "143 LMFDB records loaded: ", (lmfdbCount eq 143);
print "143 explicit maps verified: ", allMapsOK;
print "Distinct ClassesData signatures: ", differentSignatures;
print "Collision buckets: ", collisionBuckets;
print "Collision pairs tested: ", collisionPairs;
print "Isomorphic collision pairs: ", isomorphicPairs;
print "Non-isomorphic collision pairs: ", nonisomorphicPairs;

if allMapsOK and (differentSignatures eq #Archer3840Archive) then
    print "DECISION: TRUE - ClassesData alone separates all 5120 groups.";
elif allMapsOK and (nonisomorphicPairs eq collisionPairs) then
    print "DECISION: TRUE - all ClassesData collisions are resolved as";
    print "          non-isomorphic by Magma IsIsomorphic.";
else
    print "DECISION: FALSE - inspect the collision results above.";
end if;
