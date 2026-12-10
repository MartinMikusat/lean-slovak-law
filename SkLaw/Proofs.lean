import SkLaw.Basic

/-!
# SkLaw.Proofs: soundness and completeness of the checker predicates

Meta-theorems certifying `SkLaw.Basic` checkers (core Lean only, no Mathlib).
A reference absent from the fault list verifies, so its target occurs in
the tree by `IdxTree.checkMember_sound_true`; a listed fault comes from a
reference whose witness check fails. The exhaustive scan corollary certifies
true non-membership from `IdxTree.memLinear_iff`.
-/

namespace SkLaw

/-- Soundness: a reference not listed by `checkRefs` resolves in the tree. -/
theorem checkRefs_passing_mem {tree : IdxTree String} {refs : List RefWitness}
    {r : RefWitness} (hr : r ∈ refs)
    (h : (r.site, r.target) ∉ checkRefs tree refs) :
    r.target ∈ tree.toList := by
  cases hc : tree.checkMember r.target r.path with
  | true =>
      exact IdxTree.checkMember_sound_true tree r.target r.path hc
  | false =>
      exfalso
      apply h
      simp only [checkRefs, List.mem_filterMap]
      exact ⟨r, hr, by simp [hc]⟩

/-- Completeness: every listed fault comes from a reference in `refs`
    whose witness check fails. -/
theorem checkRefs_fault_origin {tree : IdxTree String} {refs : List RefWitness}
    {site target : String} (h : (site, target) ∈ checkRefs tree refs) :
    ∃ r ∈ refs, r.site = site ∧ r.target = target ∧
      tree.checkMember r.target r.path = false := by
  simp only [checkRefs, List.mem_filterMap] at h
  obtain ⟨r, hr, hfr⟩ := h
  cases hc : tree.checkMember r.target r.path with
  | true =>
      simp [hc] at hfr
  | false =>
      simp [hc] at hfr
      exact ⟨r, hr, hfr.1, hfr.2, hc⟩

/-- No internal faults means every internal reference resolves in this
    instrument. -/
theorem internalFaults_zero_implies_all_resolve {i : Instr}
    (h : internalFaults i = []) :
    ∀ r ∈ i.internalRefs, r.target ∈ i.anchorTree.toList := by
  intro r hr
  apply checkRefs_passing_mem hr
  intro hmem
  have hmem' : (r.site, r.target) ∈ internalFaults i := hmem
  rw [h] at hmem'
  simp at hmem'

/-- No external faults means every external reference resolves in the
    collection-wide act index. -/
theorem externalFaults_zero_implies_all_resolve {allActs : IdxTree String}
    {i : Instr} (h : externalFaults allActs i = []) :
    ∀ r ∈ i.externalRefs, r.target ∈ allActs.toList := by
  intro r hr
  apply checkRefs_passing_mem hr
  intro hmem
  have hmem' : (r.site, r.target) ∈ externalFaults allActs i := hmem
  rw [h] at hmem'
  simp at hmem'

/-- No repealed-act faults means every claimed repealed external reference
    occurs in the repealed-act index. -/
theorem repealedExtCheck_zero_implies_all_repealed {repealedActs : IdxTree String}
    {i : Instr} (h : repealedExtCheck repealedActs i = []) :
    ∀ r ∈ i.repealedExtRefs, r.target ∈ repealedActs.toList := by
  intro r hr
  apply checkRefs_passing_mem hr
  intro hmem
  have hmem' : (r.site, r.target) ∈ repealedExtCheck repealedActs i := hmem
  rw [h] at hmem'
  simp at hmem'

/-- Soundness for cross-statute anchors: a cross reference not listed by
    `crossAnchorFaults` passes the supplied lookup. -/
theorem crossAnchorFaults_passing_resolve
    {lookup : String → String → Option (List Bool) → Bool} {i : Instr}
    {r : CrossRefWitness} (hr : r ∈ i.crossAnchorRefs)
    (h : (r.site, r.targetIri, r.targetAnchor) ∉ crossAnchorFaults lookup i) :
    lookup r.targetIri r.targetAnchor r.path = true := by
  cases hc : lookup r.targetIri r.targetAnchor r.path with
  | true =>
      rfl
  | false =>
      exfalso
      apply h
      simp only [crossAnchorFaults, List.mem_filterMap]
      exact ⟨r, hr, by simp [hc]⟩

/-- Completeness of the exhaustive scan: a `false` answer certifies true
    non-membership of the key in the tree. -/
theorem memLinear_false_not_mem {tree : IdxTree String} {k : String}
    (h : tree.memLinear k = false) : k ∉ tree.toList := by
  intro hk
  have ht : tree.memLinear k = true := (IdxTree.memLinear_iff tree k).mpr hk
  simp [h] at ht

end SkLaw
