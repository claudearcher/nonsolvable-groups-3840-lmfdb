///////////////////////////////////////////////////////////////////////////
// Verify all 143 explicit Archer <-> LMFDB correspondences.
// Put this file next to Archer_nonsolvable3840_LMFDB143.m and run:
//
//     load "Verify_Archer_LMFDB143.m";
///////////////////////////////////////////////////////////////////////////

load "Archer_nonsolvable3840_LMFDB143.m";

okCount := 0;
badLabels := [];

for r in ArcherLMFDB3840Archive do
    L := ArcherLMFDB3840Group(r);
    A := ArcherLMFDB3840Target(r);
    S := SymmetricGroup(r`targetDegree);
    images := [ A!(S!x) : x in r`imagesOfLMFDBGenerators ];
    isHom, phi := IsHomomorphism(L, A, images);

    if isHom and (#Kernel(phi) eq 1) and (#Image(phi) eq #A) then
        okCount +:= 1;
        print "OK Archer(", r`catalogueId, ") -> ", r`lmfdbLabel,
            " [", r`catalogueFamily, "/", r`cataloguePosition, "]";
    else
        Append(~badLabels, r`lmfdbLabel);
        print "FAIL Archer(", r`catalogueId, ") -> ", r`lmfdbLabel;
    end if;
end for;

print "";
print "Verified explicit isomorphisms: ", okCount, " / ",
    #ArcherLMFDB3840Archive;

if #badLabels eq 0 then
    print "ALL 143 EXPLICIT ISOMORPHISMS VERIFIED";
else
    print "FAILED LABELS: ", badLabels;
end if;
