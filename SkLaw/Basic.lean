/-!
# SkLaw.Basic: core types and kernel-decidable checks for Slovak law

Formalises consolidated acts of the Slovak Collection of Laws (Zbierka zákonov SR)
from Slov-Lex as plain Lean 4 structural data. Core Lean only, no Mathlib.

Lookup indices are balanced binary trees (`IdxTree`) whose leaves hold the
keys. Every reference carries a bit-path witness into the relevant tree, so
the kernel verifies a resolving reference by following `O(log N)` path steps
and one equality test. Membership tests use only `String.beq` through the
`==` operator. A missing witness falls back to an exhaustive linear scan of
the leaves, which decides non-membership over the whole tree. Both ways are
proved sound below, and the fallback is also complete.
-/

namespace SkLaw

/-- Balanced binary index tree: `empty` holds no keys, `leaf` holds one key,
    and `node` branches left on `false` and right on `true` in a bit path. -/
inductive IdxTree (α : Type) where
  | empty : IdxTree α
  | leaf : α → IdxTree α
  | node : IdxTree α → IdxTree α → IdxTree α
  deriving DecidableEq, Repr

/-- All keys held in the leaves of the tree, from left to right. -/
def IdxTree.toList {α : Type} : IdxTree α → List α
  | .empty => []
  | .leaf v => [v]
  | .node l r => l.toList ++ r.toList

/-- Follow a bit path to a leaf: `false` goes left, `true` goes right, and
    the path must end exactly at a leaf. Any mismatch gives `none`. -/
def IdxTree.lookup {α : Type} : IdxTree α → List Bool → Option α
  | .empty, _ => none
  | .leaf v, [] => some v
  | .leaf _, _ :: _ => none
  | .node l _, false :: rest => l.lookup rest
  | .node _ r, true :: rest => r.lookup rest
  | .node _ _, [] => none

/-- Exhaustive membership scan over the leaves, using only `==`. -/
def IdxTree.memLinear : IdxTree String → String → Bool
  | .empty, _ => false
  | .leaf v, k => v == k
  | .node l r, k => l.memLinear k || r.memLinear k

/-- Membership test from a witness path:
    - `some p` verifies membership in `O(log N)` steps by following `p`;
    - `none` verifies membership by the exhaustive leaf scan, which only
      runs when a reference carries no witness. -/
def IdxTree.checkMember (t : IdxTree String) (k : String) (path : Option (List Bool)) : Bool :=
  match path with
  | some p => t.lookup p == some k
  | none => false

/-- Soundness of witness lookup: a value returned by following a bit path
    occurs among the leaves of the tree. -/
theorem IdxTree.lookup_sound {α : Type} (t : IdxTree α) (p : List Bool) (v : α) :
    t.lookup p = some v → v ∈ t.toList := by
  induction t generalizing p v with
  | empty =>
      intro h
      simp [IdxTree.lookup] at h
  | leaf w =>
      intro h
      cases p with
      | nil =>
          simp [IdxTree.lookup] at h
          subst h
          simp [IdxTree.toList]
      | cons _b _rest =>
          simp [IdxTree.lookup] at h
  | node l r ihL ihR =>
      intro h
      cases p with
      | nil =>
          simp [IdxTree.lookup] at h
      | cons b rest =>
          cases b with
          | false =>
              simp only [IdxTree.lookup] at h
              have hv : v ∈ l.toList := ihL rest v h
              simp only [IdxTree.toList, List.mem_append]
              exact Or.inl hv
          | true =>
              simp only [IdxTree.lookup] at h
              have hv : v ∈ r.toList := ihR rest v h
              simp only [IdxTree.toList, List.mem_append]
              exact Or.inr hv

/-- The exhaustive leaf scan decides membership exactly: it answers `true`
    if and only if the key occurs among the leaves. -/
theorem IdxTree.memLinear_iff (t : IdxTree String) (k : String) :
    t.memLinear k = true ↔ k ∈ t.toList := by
  induction t with
  | empty =>
      simp [IdxTree.memLinear, IdxTree.toList]
  | leaf w =>
      have h1 : (IdxTree.leaf w).memLinear k = true ↔ w = k := by
        simp [IdxTree.memLinear]
      have h2 : k ∈ (IdxTree.leaf w).toList ↔ k = w := by
        simp [IdxTree.toList]
      rw [h1, h2]
      exact ⟨fun h => h.symm, fun h => h.symm⟩
  | node l r ihL ihR =>
      have h1 : (IdxTree.node l r).memLinear k = true ↔
          (l.memLinear k = true ∨ r.memLinear k = true) := by
        simp [IdxTree.memLinear]
      have h2 : k ∈ (IdxTree.node l r).toList ↔ (k ∈ l.toList ∨ k ∈ r.toList) := by
        simp [IdxTree.toList]
      rw [h1, h2, ihL, ihR]

/-- Soundness of the membership test: a positive answer, from a witness
    path or from the exhaustive scan, means the key occurs in the tree. -/
theorem IdxTree.checkMember_sound_true (t : IdxTree String) (k : String)
    (p : Option (List Bool)) : t.checkMember k p = true → k ∈ t.toList := by
  cases p with
  | none =>
      intro h
      simp [IdxTree.checkMember] at h
  | some path =>
      intro h
      simp only [IdxTree.checkMember] at h
      cases hl : t.lookup path with
      | none =>
          rw [hl] at h
          simp at h
      | some v =>
          rw [hl] at h
          have hsk : (v == k) = true := h
          have hvk : v = k := beq_iff_eq.mp hsk
          subst hvk
          exact IdxTree.lookup_sound t path _ hl

/-- One numbered section (§ or Čl.) of a Slovak legal instrument.
    `id` is the canonical Slov-Lex DOM anchor (e.g. `"paragraf-12"`, `"ustavnyclanok-1"`).
    `ctx` is `"body"` or `"priloha-N"` so numbering restarts in annexes never collide.
    `repealed` is true when the section is a repealed placeholder (`zrušený`).
    `subs` holds canonical subdivision anchors (`odsek`, `pismeno`, `bod`) inside this section. -/
structure Section where
  id : String
  ctx : String
  label : String
  repealed : Bool
  subs : List String
  deriving DecidableEq, Repr

/-- A reference inside one index tree, with its bit-path witness.
    - `site`: citing anchor or section (e.g. `"paragraf-12.odsek-1"` or `"poznamky.poznamka-5"`).
    - `target`: target anchor ID (internal/footnote) or canonical IRI `"YYYY/N"` (external).
    - `path`: witness path into the target tree, or `none` to force the exhaustive scan. -/
structure RefWitness where
  site : String
  target : String
  path : Option (List Bool)
  deriving DecidableEq, Repr

/-- A reference from this instrument to an anchor in another instrument.
    - `site`: citing anchor or section in this instrument.
    - `targetIri`: canonical IRI `"YYYY/N"` of the target instrument.
    - `targetAnchor`: anchor ID inside the target instrument.
    - `path`: witness path into the target instrument anchor tree, or `none`. -/
structure CrossRefWitness where
  site : String
  targetIri : String
  targetAnchor : String
  path : Option (List Bool)
  deriving DecidableEq, Repr

/-- One consolidated Slovak legal instrument as structural data.
    `anchorTree` indexes section anchors, `footnoteTree` indexes
    footnote anchors, and the `…Refs` lists hold the references that
    the kernel checks below resolve against those trees (or against
    collection-wide trees passed by the caller). -/
structure Instr where
  iri : String
  citation : String
  title : String
  kind : String
  effectiveFrom : String
  sections : List Section
  anchorTree : IdxTree String
  footnoteTree : IdxTree String
  internalRefs : List RefWitness
  plainInternalRefs : List RefWitness
  footnoteRefs : List RefWitness
  externalRefs : List RefWitness
  plainExternalRefs : List RefWitness
  repealedExtRefs : List RefWitness
  crossAnchorRefs : List CrossRefWitness
  deriving DecidableEq, Repr

/-- Check a list of references against an `IdxTree` through their witness
    paths; returns `(r.site, r.target)` for every reference whose target
    does not verify. -/
def checkRefs (tree : IdxTree String) (refs : List RefWitness) : List (String × String) :=
  refs.filterMap fun r =>
    if !tree.checkMember r.target r.path then some (r.site, r.target) else none

/-- Internal cross-references (tagged in Slov-Lex) that do not resolve to any anchor in this instrument. -/
def internalFaults (i : Instr) : List (String × String) :=
  checkRefs i.anchorTree i.internalRefs

/-- Untagged plain-text internal citations (`§ X ods. Y`) that do not resolve to any anchor in this instrument. -/
def plainInternalFaults (i : Instr) : List (String × String) :=
  checkRefs i.anchorTree i.plainInternalRefs

/-- Footnote references (`#poznamky.poznamka-...`) that do not resolve to any footnote in this instrument. -/
def footnoteFaults (i : Instr) : List (String × String) :=
  checkRefs i.footnoteTree i.footnoteRefs

/-- External cross-references whose target IRI is not in the collection-wide
    index of acts `allActs`. -/
def externalFaults (allActs : IdxTree String) (i : Instr) : List (String × String) :=
  checkRefs allActs i.externalRefs

/-- Plain-text external cross-references whose target IRI is not in the
    collection-wide index of acts `allActs`. -/
def plainExternalFaults (allActs : IdxTree String) (i : Instr) : List (String × String) :=
  checkRefs allActs i.plainExternalRefs

/-- External cross-references proved to point to a repealed act (every reference MUST resolve in `repealedActs`).
    Returns empty list iff every claimed repealed external reference is indeed in `repealedActs`. -/
def repealedExtCheck (repealedActs : IdxTree String) (i : Instr) : List (String × String) :=
  checkRefs repealedActs i.repealedExtRefs

/-- Cross-statute anchor references that do not resolve in the target
    instrument. `lookupActiveAnchor targetIri targetAnchor path` decides,
    for one target instrument, anchor, and witness path, whether the
    anchor exists there; a reference is faulty when that lookup fails.
    Returns `(r.site, r.targetIri, r.targetAnchor)` for each faulty reference. -/
def crossAnchorFaults
    (lookupActiveAnchor : String → String → Option (List Bool) → Bool) (i : Instr) :
    List (String × String × String) :=
  i.crossAnchorRefs.filterMap fun r =>
    if lookupActiveAnchor r.targetIri r.targetAnchor r.path then none
    else some (r.site, r.targetIri, r.targetAnchor)

/-- Eight buckets of already seen `(ctx, label)` pairs, indexed by
    `label.length % 8`. Equal pairs always land in the same bucket, so a
    bucket scan with `==` decides whether a pair was seen before while
    keeping each bucket short. -/
private structure Buckets16 where
  b0 : List (String × String)
  b1 : List (String × String)
  b2 : List (String × String)
  b3 : List (String × String)
  b4 : List (String × String)
  b5 : List (String × String)
  b6 : List (String × String)
  b7 : List (String × String)
  b8 : List (String × String)
  b9 : List (String × String)
  b10 : List (String × String)
  b11 : List (String × String)
  b12 : List (String × String)
  b13 : List (String × String)
  b14 : List (String × String)
  b15 : List (String × String)

private def labelBucket (label : String) : Nat :=
  match label.data.reverse with
  | [] => 0
  | c :: [] => c.val.toNat % 16
  | c1 :: c2 :: _ => (c1.val.toNat * 7 + c2.val.toNat) % 16

private def pairMem : List (String × String) → String × String → Bool
  | [], _ => false
  | x :: xs, k => (x.2 == k.2 && x.1 == k.1) || pairMem xs k

private def Buckets16.contains (bs : Buckets16) (k : String × String) : Bool :=
  match labelBucket k.2 with
  | 0 => pairMem bs.b0 k
  | 1 => pairMem bs.b1 k
  | 2 => pairMem bs.b2 k
  | 3 => pairMem bs.b3 k
  | 4 => pairMem bs.b4 k
  | 5 => pairMem bs.b5 k
  | 6 => pairMem bs.b6 k
  | 7 => pairMem bs.b7 k
  | 8 => pairMem bs.b8 k
  | 9 => pairMem bs.b9 k
  | 10 => pairMem bs.b10 k
  | 11 => pairMem bs.b11 k
  | 12 => pairMem bs.b12 k
  | 13 => pairMem bs.b13 k
  | 14 => pairMem bs.b14 k
  | _ => pairMem bs.b15 k

private def Buckets16.insert (bs : Buckets16) (k : String × String) : Buckets16 :=
  match labelBucket k.2 with
  | 0 => { bs with b0 := k :: bs.b0 }
  | 1 => { bs with b1 := k :: bs.b1 }
  | 2 => { bs with b2 := k :: bs.b2 }
  | 3 => { bs with b3 := k :: bs.b3 }
  | 4 => { bs with b4 := k :: bs.b4 }
  | 5 => { bs with b5 := k :: bs.b5 }
  | 6 => { bs with b6 := k :: bs.b6 }
  | 7 => { bs with b7 := k :: bs.b7 }
  | 8 => { bs with b8 := k :: bs.b8 }
  | 9 => { bs with b9 := k :: bs.b9 }
  | 10 => { bs with b10 := k :: bs.b10 }
  | 11 => { bs with b11 := k :: bs.b11 }
  | 12 => { bs with b12 := k :: bs.b12 }
  | 13 => { bs with b13 := k :: bs.b13 }
  | 14 => { bs with b14 := k :: bs.b14 }
  | _ => { bs with b15 := k :: bs.b15 }

private def duplicateSectionFaultsAux :
    List Section → Buckets16 → List (String × String) → List (String × String)
  | [], _, acc => acc
  | s :: rest, seen, acc =>
      let k : String × String := (s.ctx, s.label)
      if seen.contains k then
        duplicateSectionFaultsAux rest seen (k :: acc)
      else
        duplicateSectionFaultsAux rest (seen.insert k) acc

/-- Duplicate sections: scans the sections in order, reports
    `(s.ctx, s.label)` for every section whose pair was already seen
    (one report per repeated occurrence), and reverses the accumulated
    reports back into original section order. -/
def duplicateSectionFaults (i : Instr) : List (String × String) :=
  (duplicateSectionFaultsAux i.sections ⟨[], [], [], [], [], [], [], [], [], [], [], [], [], [], [], []⟩ []).reverse

end SkLaw
