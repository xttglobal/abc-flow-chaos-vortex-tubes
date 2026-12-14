/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CertifiedPhysicalReturnDirections
import ReadConeCell
import SharedConeCell
import ReadSharedCone
import ReadConeCover
import ABCFlow.RuntimeConeCheck
import AdmissibleConeCover
import ABCFlow.HyperbolicSetRestriction

/-! Proof-only adapter. The existing return-frame construction uses the
recorded-hull hypothesis only through actual cocycle matrix bounds. Expose that
smaller input without changing the installed theorem or the physical frame. -/

set_option autoImplicit false
set_option maxHeartbeats 800000
namespace ABCFlow.CertifiedPhysicalReturnDirections
noncomputable section
open Set
open scoped BoundedContinuousFunction
open CertifiedHyperbolicCocycle ConeGraphTransform PhysicalReturnCocycle

local instance admissible_square_compact : CompactSpace HSet.square :=
  isCompact_iff_compactSpace.mp isCompact_Icc
local instance admissible_base_compact : CompactSpace Base := isCompact_iff_compactSpace.mp
  (ClosedOrbits.orbits_compact (ChartSymbolicSystem.relation_closed certifiedLegData))

theorem exists_return_frame_of_bounds (hb : ∀ x : Base, Bounds (matrix x)) :
    Nonempty ReturnFrame := by
  obtain ⟨hma, hmb, hmc, hmd⟩ := matrix_entries_continuous
  obtain ⟨u, s, hh⟩ := exists_invariant_slopes baseMap matrix hb hma hmb hmc hmd
  let vU : Base → Plane := fun x => unstableVector (u x)
  let vS : Base → Plane := fun x => stableVector (s x)
  have hu : Continuous fun x : Base => (u x : ℝ) := continuous_subtype_val.comp u.continuous
  have hs : Continuous fun x : Base => (s x : ℝ) := continuous_subtype_val.comp s.continuous
  have hvU : Continuous vU := by
    apply continuous_pi
    intro i
    fin_cases i
    · exact continuous_const
    · exact hu
  have hvS : Continuous vS := by
    apply continuous_pi
    intro i
    fin_cases i
    · exact hs
    · exact continuous_const
  have hvU0 : ∀ x, vU x ≠ 0 := by
    intro x he
    have hh0 : vU x 0 = 1 := rfl
    rw [he] at hh0
    norm_num at hh0
  have hvS0 : ∀ x, vS x ≠ 0 := by
    intro x he
    have hh1 : vS x 1 = 1 := rfl
    rw [he] at hh1
    norm_num at hh1
  let aU : Base →ᵇ ℝ := BoundedContinuousFunction.mkOfCompact
    ⟨fun x => (matrix x).a + (matrix x).b * (u x : ℝ), hma.add (hmb.mul hu)⟩
  let aS : Base →ᵇ ℝ := BoundedContinuousFunction.mkOfCompact
    ⟨fun x => (matrix x).c * (s x : ℝ) + (matrix x).d, (hmc.mul hs).add hmd⟩
  have hUbound : ∀ x, (3 : ℝ) ≤ |aU x| := fun x =>
    (hb x).1.trans (denominator_lower (matrix x) (unit_abs (u x)))
  have hSbound : ∀ x, |aS x| ≤ (1 / 2 : ℝ) := by
    intro x
    change |(matrix x).c * (s x : ℝ) + (matrix x).d| ≤ 1 / 2
    have hcs : |(matrix x).c * (s x : ℝ)| ≤ |(matrix x).c| := by
      simpa only [abs_mul, mul_one] using
        mul_le_mul_of_nonneg_left (unit_abs (s x)) (abs_nonneg (matrix x).c)
    calc
      |(matrix x).c * (s x : ℝ) + (matrix x).d| ≤
          |(matrix x).c * (s x : ℝ)| + |(matrix x).d| := abs_add_le _ _
      _ ≤ |(matrix x).c| + |(matrix x).d| := add_le_add hcs le_rfl
      _ ≤ 1 / 2 := (hb x).2.2.1
  have hU0 : ∀ x, aU x ≠ 0 := by
    intro x hz
    have hbound := hUbound x
    rw [hz, abs_zero] at hbound
    norm_num at hbound
  have hUinv : ∀ x, |(aU x)⁻¹| ≤ (1 / 3 : NNReal) := by
    intro x
    simp only [NNReal.coe_div, NNReal.coe_one, NNReal.coe_ofNat, abs_inv]
    simpa only [one_div] using
      one_div_le_one_div_of_le (by norm_num : (0 : ℝ) < 3) (hUbound x)
  have hSU : ∀ x, act (matrix x) (vU x) = aU x • vU (baseMap x) := fun x =>
    unstable_invariant (matrix x) (hb x) (unit_abs (u x)) (hh x).1
  have hSS : ∀ x, act (matrix x) (vS x) = aS x • vS (baseMap x) := fun x =>
    stable_invariant (matrix x) (hb x) (unit_abs (s (baseMap x))) (hh x).2.1
  obtain ⟨fS, hSc, hSn, hSi, _⟩ := exists_contracting_direction vS hvS hvS0 aS
    (q := (1 / 2 : NNReal)) (by norm_num)
    (by intro x; simpa only [NNReal.coe_div, NNReal.coe_one, NNReal.coe_ofNat] using hSbound x) hSS
  obtain ⟨fU, hUc, hUn, hUi, _⟩ := exists_expanding_direction vU hvU hvU0 aU hU0
    (q := (1 / 3 : NNReal)) (by norm_num) hUinv hSU
  refine ⟨{
    stable := corrected vS fS
    unstable := corrected vU fU
    stable_continuous := hSc
    unstable_continuous := hUc
    stable_ne_zero := hSn
    unstable_ne_zero := hUn
    stableMultiplier := aS
    unstableMultiplier := aU
    stable_bound := hSbound
    unstable_bound := hUbound
    stable_transport := hSi
    unstable_transport := hUi
    span := ?_
    unique := ?_ }⟩
  · intro x w
    exact (PhysicalSectionSplitting.actual_rectangle (x.val 0).1 (x.val 0).2
      (u x) (s x) (hh x).2.2 (unit_abs (s x)) (fU x) (fS x)).1 w
  · intro x a b c d e f he
    exact (PhysicalSectionSplitting.actual_rectangle (x.val 0).1 (x.val 0).2
      (u x) (s x) (hh x).2.2 (unit_abs (s x)) (fU x) (fS x)).2 a b c d e f he

end
end ABCFlow.CertifiedPhysicalReturnDirections

/-! Proof-only final binding. The data readers do not import it, which keeps
the large certificate dependency graph out of their checks. -/

set_option autoImplicit false
namespace ABCFlow.FastConeStep

theorem recordedWindow_left (e : Fin 9) :
    (recordedWindow e).left = (RuntimeConeCheck.recordedEvent e).left := by
  fin_cases e <;> rfl

theorem recordedWindow_right (e : Fin 9) :
    (recordedWindow e).right = (RuntimeConeCheck.recordedEvent e).right := by
  fin_cases e <;> rfl

theorem recordedWindow_winding (e : Fin 9) :
    (recordedWindow e).winding = (RuntimeConeCheck.recordedEvent e).winding := by
  fin_cases e <;> rfl

theorem Reader.ParsedCell.sound (p : Reader.ParsedCell) (h : p.check = true) :
    ConeSecants.Encloses (legWindows p.leg).mapDerivative (SourceGrid.cell p.grid p.index)
      (ConeHullCertificate.recorded p.leg) := by
  apply p.encloses (legWindows p.leg) h
  · rw [recordedWindow_left]
    exact RuntimeConeCheck.recordedEvent_left p.leg
  · rw [recordedWindow_right]
    exact RuntimeConeCheck.recordedEvent_right p.leg
  · rw [recordedWindow_winding]
    exact RuntimeConeCheck.recordedEvent_level p.leg

end ABCFlow.FastConeStep

namespace ABCFlow.SharedConeCore
open FastConeStep

theorem Cell.actual_encloses {m : ℕ} (p : Cell m) (pool : Fin m → StepCore)
    (hp : poolCheck pool = true) (e : Fin 9)
    (n : Fin 2 → ℕ) (k : SourceGrid.Index n) (h : p.check pool e n k = true) :
    ConeSecants.Encloses (legWindows e).mapDerivative (SourceGrid.cell n k)
      (ConeHullCertificate.recorded e) := by
  apply p.encloses pool hp e (legWindows e) n k h
  · rw [recordedWindow_left]
    exact RuntimeConeCheck.recordedEvent_left e
  · rw [recordedWindow_right]
    exact RuntimeConeCheck.recordedEvent_right e
  · rw [recordedWindow_winding]
    exact RuntimeConeCheck.recordedEvent_level e

theorem actual_encloses_square {m : ℕ} (pool : Fin m → StepCore)
    (hp : poolCheck pool = true) (e : Fin 9) (n : Fin 2 → ℕ) (hn : ∀ j, 0 < n j)
    (cells : SourceGrid.Index n → Cell m)
    (hc : ∀ k, (cells k).check pool e n k = true) :
    ConeSecants.Encloses (legWindows e).mapDerivative HSet.square
      (ConeHullCertificate.recorded e) := by
  apply encloses_square pool hp e (legWindows e) n hn cells hc
  · rw [recordedWindow_left]
    exact RuntimeConeCheck.recordedEvent_left e
  · rw [recordedWindow_right]
    exact RuntimeConeCheck.recordedEvent_right e
  · rw [recordedWindow_winding]
    exact RuntimeConeCheck.recordedEvent_level e


theorem Reader.ParsedBatch.actual_encloses (p : Reader.ParsedBatch) (i : Fin p.cells.size)
    (h : p.check = true) :
    ConeSecants.Encloses (legWindows (p.cells[i]).leg).mapDerivative
      (SourceGrid.cell (p.cells[i]).grid (p.cells[i]).index)
      (ConeHullCertificate.recorded (p.cells[i]).leg) := by
  apply p.encloses i (legWindows (p.cells[i]).leg) h
  · rw [recordedWindow_left]
    exact RuntimeConeCheck.recordedEvent_left (p.cells[i]).leg
  · rw [recordedWindow_right]
    exact RuntimeConeCheck.recordedEvent_right (p.cells[i]).leg
  · rw [recordedWindow_winding]
    exact RuntimeConeCheck.recordedEvent_level (p.cells[i]).leg


theorem CoverReader.ParsedCover.actual_encloses_square (p : CoverReader.ParsedCover)
    (h : p.check = true) :
    ConeSecants.Encloses (legWindows p.leg).mapDerivative HSet.square
      (ConeHullCertificate.recorded p.leg) := by
  apply p.encloses_square (legWindows p.leg) h
  · rw [recordedWindow_left]
    exact RuntimeConeCheck.recordedEvent_left p.leg
  · rw [recordedWindow_right]
    exact RuntimeConeCheck.recordedEvent_right p.leg
  · rw [recordedWindow_winding]
    exact RuntimeConeCheck.recordedEvent_level p.leg

/-- Exactly nine fixed-leg full-cover verdicts discharge the literal derivative
predicate used by the existing horseshoe and hyperbolicity theorems. -/
theorem covers_certify_derivatives (covers : Fin 9 → CoverReader.ParsedCover)
    (hleg : ∀ e, (covers e).leg = e) (hc : ∀ e, (covers e).check = true) :
    CertifiedConeDerivativeBounds := by
  intro e
  exact (congrArg (fun i : Fin 9 =>
    ConeSecants.Encloses (legWindows i).mapDerivative HSet.square
      (ConeHullCertificate.recorded i)) (hleg e)).mp
        ((covers e).actual_encloses_square (hc e))

end ABCFlow.SharedConeCore

/-! Explicit admissible derivative hulls imply the same actual-flow horseshoe
conclusion. The input is membership of the real return derivatives on ALL nine
closed source squares, not a certificate count or a hyperbolicity assumption.
No implication to the tighter recorded hulls is asserted. -/

set_option autoImplicit false
namespace ABCFlow.AdmissiblePhysicalBridge
noncomputable section
open Set EntropyConstants
open SharedConeCore CertifiedHyperbolicCocycle

def ActualBounds (D : Fin 9 → ConeHullCertificate.Box) : Prop :=
  ∀ e, ConeSecants.Encloses (legWindows e).mapDerivative HSet.square (D e)

def Algebra (D : Fin 9 → ConeHullCertificate.Box) : Prop :=
  ∀ e, admissibleCheck (D e) = true

theorem secant_cone {D : Fin 9 → ConeHullCertificate.Box} (ha : Algebra D) (h : ActualBounds D) :
    ChartSymbolicSystem.SecantCone certifiedLegData (3 / 10) := by
  intro e u v
  have hd : Admissible (D e) := of_decide_eq_true (ha e)
  simpa only [certifiedLegData, sectionLegDataOfWindows, Rat.cast_div, Rat.cast_ofNat] using
    ConeSecants.event_secant_cone (legWindows e) (D e) (3 / 10) hd.1 (h e) u v

theorem actual_matrix_bounds {D : Fin 9 → ConeHullCertificate.Box}
    (ha : Algebra D) (h : ActualBounds D) (x : Base) : ConeGraphTransform.Bounds (matrix x) := by
  have hh := h (edge x) (x.val 0).2 (x.val 0).2.property
  exact (admissible_matrix (D (edge x)) (ha (edge x)) (matrix x)
    hh.1 hh.2.1 hh.2.2.1 hh.2.2.2).1

def graphConjugacy {D : Fin 9 → ConeHullCertificate.Box} (ha : Algebra D) (h : ActualBounds D) :
    ChartSymbolicSystem.invariantSet certifiedLegData ≃ₜ ChartSymbolicSystem.admissible :=
  ChartSymbolicSystem.codeHomeomorph certifiedLegData (by norm_num : (0 : ℝ) < 3 / 10)
    (secant_cone ha h)

theorem graphConjugacy_semiconj {D : Fin 9 → ConeHullCertificate.Box} (ha : Algebra D) (h : ActualBounds D) :
    Function.Semiconj (graphConjugacy ha h)
      (ChartSymbolicSystem.returnMap certifiedLegData) ChartSymbolicSystem.symbolicShift :=
  ChartSymbolicSystem.codeHomeomorph_semiconj certifiedLegData
    (by norm_num : (0 : ℝ) < 3 / 10) (secant_cone ha h)

theorem binaryCode_injective {D : Fin 9 → ConeHullCertificate.Box} (ha : Algebra D) (h : ActualBounds D) :
    Function.Injective certifiedReturnSystem.code :=
  certifiedLegData.returnData.code_injective_of_branchCone certifiedLegData.branchLabel
    (by norm_num : (0 : ℝ) < 3 / 10)
    (certifiedLegData.branch_cone (by norm_num : (0 : ℝ) < 3 / 10) (secant_cone ha h))

def binaryConjugacy {D : Fin 9 → ConeHullCertificate.Box} (ha : Algebra D) (h : ActualBounds D) :
    certifiedReturnSystem.invariantSet ≃ₜ TwoShift := by
  letI : CompactSpace certifiedReturnSystem.invariantSet :=
    isCompact_iff_compactSpace.mp certifiedReturnSystem.compact
  exact Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective certifiedReturnSystem.code
      ⟨binaryCode_injective ha h, certifiedReturnSystem.onto_code⟩)
    certifiedReturnSystem.continuous_code

theorem binaryConjugacy_semiconj {D : Fin 9 → ConeHullCertificate.Box} (ha : Algebra D) (h : ActualBounds D) :
    Function.Semiconj (binaryConjugacy ha h) certifiedReturnSystem.returnMap shift :=
  certifiedReturnSystem.semiconjugacy

private def finTwoBool : Fin 2 ≃ₜ Bool where
  toFun i := if i = 0 then false else true
  invFun b := if b then 1 else 0
  left_inv i := by fin_cases i <;> rfl
  right_inv b := by cases b <;> rfl
  continuous_toFun := continuous_of_discreteTopology
  continuous_invFun := continuous_of_discreteTopology

def cantorHomeomorph {D : Fin 9 → ConeHullCertificate.Box} (ha : Algebra D) (h : ActualBounds D) :
    certifiedReturnSystem.invariantSet ≃ₜ cantorSet :=
  (binaryConjugacy ha h).trans
    ((Homeomorph.piCongrRight fun _ : ℤ => finTwoBool).trans
      ((Homeomorph.piCongrLeft (Y := fun _ : ℕ => Bool) Equiv.intEquivNat).trans
        cantorSetHomeomorphNatToBool.symm))

theorem fullSectionTube_uniformly_hyperbolic {D : Fin 9 → ConeHullCertificate.Box}
    (ha : Algebra D) (h : ActualBounds D) :
    Nonempty (PhysicalHyperbolicSplitting (FullSectionFactor.flowTube certifiedLegData)
      (FullSectionFactor.flowTube_mapsTo certifiedLegData)
      (Real.log 2 / tauPlus) (Real.log 3 / tauPlus)) := by
  obtain ⟨frame⟩ := CertifiedPhysicalReturnDirections.exists_return_frame_of_bounds (actual_matrix_bounds ha h)
  obtain ⟨F⟩ := PhysicalReturnCocycle.hyperbolicTubeData_of_frame frame
  exact ⟨F.toPhysicalHyperbolicSplitting.restrict PhysicalReturnCocycle.segmentTube_eq_fullSectionTube.ge
    (FullSectionFactor.flowTube_mapsTo certifiedLegData)⟩

theorem certifiedFlowTube_uniformly_hyperbolic {D : Fin 9 → ConeHullCertificate.Box}
    (ha : Algebra D) (h : ActualBounds D) :
    Nonempty (PhysicalHyperbolicSplitting certifiedFlowTube
      certifiedReturnSystem.flowTube_mapsTo (Real.log 2 / tauPlus) (Real.log 3 / tauPlus)) := by
  obtain ⟨F⟩ := fullSectionTube_uniformly_hyperbolic ha h
  exact ⟨F.restrict certifiedLegData.induced_flowTube_subset_full certifiedReturnSystem.flowTube_mapsTo⟩

theorem cantor_flow_horseshoe {D : Fin 9 → ConeHullCertificate.Box}
    (ha : Algebra D) (h : ActualBounds D) :
    Function.Bijective certifiedReturnSystem.code ∧
    Function.Semiconj certifiedReturnSystem.code certifiedReturnSystem.returnMap shift ∧
    Nonempty (certifiedReturnSystem.invariantSet ≃ₜ cantorSet) ∧
    certifiedFlowTube.Nonempty ∧ IsCompact certifiedFlowTube ∧
    Nonempty (PhysicalHyperbolicSplitting certifiedFlowTube
      certifiedReturnSystem.flowTube_mapsTo (Real.log 2 / tauPlus) (Real.log 3 / tauPlus)) ∧
    (((1313142 : ℝ) / 100000000 : ℝ) : EReal) < Dynamics.coverEntropy
      ((certifiedReturnSystem.flowTube_mapsTo 1).restrict (torusFlow 1) certifiedFlowTube certifiedFlowTube) univ := by
  refine ⟨⟨binaryCode_injective ha h, certifiedReturnSystem.onto_code⟩,
    certifiedReturnSystem.semiconjugacy, ⟨cantorHomeomorph ha h⟩, ?_,
    certifiedFlowTube_compact, certifiedFlowTube_uniformly_hyperbolic ha h, certifiedFlowTube_entropy_gt⟩
  obtain ⟨x, hx⟩ := certifiedReturnSystem.nonempty
  exact ⟨x, certifiedReturnSystem.subset_flowTube hx⟩

end
end ABCFlow.AdmissiblePhysicalBridge

/-! Final proof-only connection from nine complete explicit-target covers to
the actual A=B=C=1 return maps and physical-flow horseshoe. A finite runtime
verdict is NOT supplied as a Lean proof here. All nine acceptance premises
remain explicit. -/

set_option autoImplicit false
namespace ABCFlow.SharedConeCore.CoverReader
open FastConeStep

theorem ParsedCover.actual_encloses_squareTo (p : ParsedCover) (D : ConeHullCertificate.Box)
    (h : p.checkTo D = true) :
    ConeSecants.Encloses (legWindows p.leg).mapDerivative HSet.square D := by
  apply p.encloses_squareTo D (legWindows p.leg) h
  · rw [recordedWindow_left]
    exact RuntimeConeCheck.recordedEvent_left p.leg
  · rw [recordedWindow_right]
    exact RuntimeConeCheck.recordedEvent_right p.leg
  · rw [recordedWindow_winding]
    exact RuntimeConeCheck.recordedEvent_level p.leg

theorem covers_algebra (D : Fin 9 → ConeHullCertificate.Box) (covers : Fin 9 → ParsedCover)
    (hc : ∀ e, (covers e).checkTo (D e) = true) : AdmissiblePhysicalBridge.Algebra D := by
  intro e
  have he := hc e
  change (admissibleCheck (D e) && _) = true at he
  simp only [Bool.and_eq_true] at he
  exact he.1

theorem covers_actual_bounds (D : Fin 9 → ConeHullCertificate.Box)
    (covers : Fin 9 → ParsedCover) (hleg : ∀ e, (covers e).leg = e)
    (hc : ∀ e, (covers e).checkTo (D e) = true) : AdmissiblePhysicalBridge.ActualBounds D := by
  intro e
  exact (congrArg (fun i : Fin 9 =>
    ConeSecants.Encloses (legWindows i).mapDerivative HSet.square (D e)) (hleg e)).mp
      ((covers e).actual_encloses_squareTo (D e) (hc e))

/-- Same conditional horseshoe statement as
`AdmissiblePhysicalBridge.cantor_flow_horseshoe`, here with
explicit algebraic and complete numerical certificates for every actual leg. -/
theorem covers_cantor_flow_horseshoe (D : Fin 9 → ConeHullCertificate.Box)
    (covers : Fin 9 → ParsedCover) (hleg : ∀ e, (covers e).leg = e)
    (hc : ∀ e, (covers e).checkTo (D e) = true) :
    Function.Bijective certifiedReturnSystem.code ∧
    Function.Semiconj certifiedReturnSystem.code certifiedReturnSystem.returnMap shift ∧
    Nonempty (certifiedReturnSystem.invariantSet ≃ₜ cantorSet) ∧
    certifiedFlowTube.Nonempty ∧ IsCompact certifiedFlowTube ∧
    Nonempty (PhysicalHyperbolicSplitting certifiedFlowTube
      certifiedReturnSystem.flowTube_mapsTo (Real.log 2 / EntropyConstants.tauPlus)
        (Real.log 3 / EntropyConstants.tauPlus)) ∧
    (((1313142 : ℝ) / 100000000 : ℝ) : EReal) < Dynamics.coverEntropy
      ((certifiedReturnSystem.flowTube_mapsTo 1).restrict (torusFlow 1) certifiedFlowTube certifiedFlowTube) Set.univ :=
  AdmissiblePhysicalBridge.cantor_flow_horseshoe (covers_algebra D covers hc)
    (covers_actual_bounds D covers hleg hc)


end ABCFlow.SharedConeCore.CoverReader
