/-!
# SkLaw.Basic: core types and kernel-decidable checks for Slovak law

Formalises consolidated acts of the Slovak Collection of Laws (Zbierka zákonov SR)
from Slov-Lex as plain Lean 4 structural data. Core Lean only, no Mathlib.

To keep kernel `decide` proofs O(log N) per reference across 25,000+ statutes and
large codes (1,000+ anchors), lookup indices use a balanced binary tree (`IdxTree`)
indexed by a compact bit path (`Nat` depth-bounded or `List Bool`).
-/

namespace SkLaw

/-- Compact balanced binary tree for O(log N) kernel lookups without `List.get?` linear scans. -/
inductive IdxTree (α : Type) where
  | empty : IdxTree α
  | leaf : α → IdxTree α
  | node : IdxTree α → IdxTree α → IdxTree α
  deriving DecidableEq, Repr

/-- Lookup by path of bits (false = left, true = right). -/
def IdxTree.lookup : IdxTree α → List Bool → Option α
  | .empty, _ => none
  | .leaf v, [] => some v
  | .leaf _, _ :: _ => none
  | .node l _, false :: rest => l.lookup rest
  | .node _ r, true :: rest => r.lookup rest
  | .node _ _, [] => none

/-- Build a balanced `IdxTree` from a list (used only if needed in Lean; generator emits trees directly). -/
def IdxTree.size : IdxTree α → Nat
  | .empty => 0
  | .leaf _ => 1
  | .node l r => l.size + r.size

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

/-- A cross-reference with a precomputed tree-path witness into its target index.
    - `site`: citing anchor or section (e.g. `"paragraf-12.odsek-1"` or `"poznamky.poznamka-5"`).
    - `target`: target anchor ID (internal/footnote) or canonical IRI `"YYYY/N"` (external).
    - `path`: bit-path witness in the target `IdxTree`. For a genuine fault (target absent),
      `path` is `[]` (or any path that does not match `some target`). -/
structure RefWitness where
  site : String
  target : String
  path : List Bool
  deriving DecidableEq, Repr

/-- One consolidated Slovak legal instrument as structural data. -/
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
  repealedExtRefs : List RefWitness
  deriving DecidableEq, Repr

/-- Check a list of witnessed references against an `IdxTree`; returns `(site, target)` for every
    reference whose witness does not resolve to `some target`. -/
def checkRefs (tree : IdxTree String) (refs : List RefWitness) : List (String × String) :=
  refs.filterMap fun r =>
    if tree.lookup r.path == some r.target then none else some (r.site, r.target)

/-- Internal cross-references (tagged in Slov-Lex) that do not resolve to any anchor in this instrument. -/
def internalFaults (i : Instr) : List (String × String) :=
  checkRefs i.anchorTree i.internalRefs

/-- Untagged plain-text internal citations (`§ X ods. Y`) that do not resolve to any anchor in this instrument. -/
def plainInternalFaults (i : Instr) : List (String × String) :=
  checkRefs i.anchorTree i.plainInternalRefs

/-- Footnote references (`#poznamky.poznamka-...`) that do not resolve to any footnote in this instrument. -/
def footnoteFaults (i : Instr) : List (String × String) :=
  checkRefs i.footnoteTree i.footnoteRefs

/-- External cross-references whose target IRI does not resolve in the Collection of Laws index. -/
def externalFaults (allActs : IdxTree String) (i : Instr) : List (String × String) :=
  checkRefs allActs i.externalRefs

/-- External cross-references proved to point to a repealed act (every witness MUST resolve in `repealedActs`).
    Returns empty list iff every claimed repealed external reference is indeed in `repealedActs`. -/
def repealedExtCheck (repealedActs : IdxTree String) (i : Instr) : List (String × String) :=
  checkRefs repealedActs i.repealedExtRefs

end SkLaw
