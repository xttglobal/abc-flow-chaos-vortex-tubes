/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CertifiedPhysicalReturnDirections
import FlexibleConeGraph
import ActualAdmissibleIntegration
import ABCFlow.ABCGoal
import Leg0CertifiedCone
import Leg1CertifiedCone
import Leg2CertifiedCone
import Leg3CertifiedCone
import Leg4CertifiedCone
import M0CertifiedCone
import Leg6CertifiedCone
import Leg7CertifiedCone
import Leg8CertifiedCone
import ABCFlow.LeastPeriodStreamlineCount


/-! The existing physical direction construction, with the flexible
matrix gate. The output is the same ReturnFrame with stable multiplier≤1/2
and unstable multiplier≥3; no change to time conversion or physical splitting. -/

set_option autoImplicit false
set_option maxHeartbeats 800000
namespace ABCFlow.CertifiedPhysicalReturnDirections
noncomputable section
open Set
open scoped BoundedContinuousFunction
open CertifiedHyperbolicCocycle ConeGraphTransform PhysicalReturnCocycle

local instance flexible_square_compact : CompactSpace HSet.square :=
  isCompact_iff_compactSpace.mp isCompact_Icc
local instance flexible_base_compact : CompactSpace Base := isCompact_iff_compactSpace.mp
  (ClosedOrbits.orbits_compact (ChartSymbolicSystem.relation_closed certifiedLegData))

theorem exists_return_frame_of_flexible_bounds (hb : ∀ x : Base, FlexibleConeGraph.Bounds (matrix x)) :
    Nonempty ReturnFrame := by
  obtain ⟨hma, hmb, hmc, hmd⟩ := matrix_entries_continuous
  obtain ⟨u, s, hh⟩ := FlexibleConeGraph.exists_invariant_slopes baseMap matrix hb hma hmb hmc hmd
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
    FlexibleConeGraph.unstable_multiplier_bound (matrix x) (hb x) (hh x).2.2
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
      _ ≤ 1 / 2 := FlexibleConeGraph.vertical_bound (matrix x) (hb x)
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
    FlexibleConeGraph.unstable_invariant (matrix x) (hb x) (unit_abs (u x)) (hh x).1
  have hSS : ∀ x, act (matrix x) (vS x) = aS x • vS (baseMap x) := fun x =>
    FlexibleConeGraph.stable_invariant (matrix x) (hb x) (unit_abs (s (baseMap x))) (hh x).2.1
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

/-! The physical horseshoe construction needs the secant cone and graph
bounds.  A separate interval determinant lower bound is not one of its
premises: invertibility of the actual return cocycle is already established.
All nine actual closed-domain derivative enclosures are still required. -/

set_option autoImplicit false
namespace ABCFlow.ConeGraphPhysicalBridge
noncomputable section
open Set EntropyConstants CertifiedHyperbolicCocycle

def Algebra (ε : ℚ) (D : Fin 9 → ConeHullCertificate.Box) : Prop :=
  0 < ε ∧ ∀ e, ConeHullCertificate.Check (D e) ε ∧
    (ConeGraphTransform.Box.Check (D e) ∨ FlexibleConeGraph.Box.ThinCheck (D e))

variable {ε : ℚ} {D : Fin 9 → ConeHullCertificate.Box}

theorem secant_cone (ha : Algebra ε D) (h : AdmissiblePhysicalBridge.ActualBounds D) :
    ChartSymbolicSystem.SecantCone certifiedLegData (ε : ℝ) := by
  intro e u v
  exact ConeSecants.event_secant_cone (legWindows e) (D e) ε (ha.2 e).1 (h e) u v


theorem actual_matrix_bounds (ha : Algebra ε D) (h : AdmissiblePhysicalBridge.ActualBounds D)
    (x : Base) : FlexibleConeGraph.Bounds (matrix x) := by
  have hh := h (edge x) (x.val 0).2 (x.val 0).2.property
  rcases (ha.2 (edge x)).2 with hg | hg
  · exact Or.inl (ConeGraphTransform.Box.sound hg (matrix x)
      hh.1 hh.2.1 hh.2.2.1 hh.2.2.2)
  · exact Or.inr (FlexibleConeGraph.Box.thin_sound hg (matrix x)
      hh.1 hh.2.1 hh.2.2.1 hh.2.2.2)


def graphConjugacy (ha : Algebra ε D) (h : AdmissiblePhysicalBridge.ActualBounds D) :
    ChartSymbolicSystem.invariantSet certifiedLegData ≃ₜ ChartSymbolicSystem.admissible :=
  ChartSymbolicSystem.codeHomeomorph certifiedLegData
    (by exact_mod_cast ha.1 : (0 : ℝ) < ε) (secant_cone ha h)

theorem graphConjugacy_semiconj (ha : Algebra ε D) (h : AdmissiblePhysicalBridge.ActualBounds D) :
    Function.Semiconj (graphConjugacy ha h)
      (ChartSymbolicSystem.returnMap certifiedLegData) ChartSymbolicSystem.symbolicShift :=
  ChartSymbolicSystem.codeHomeomorph_semiconj certifiedLegData
    (by exact_mod_cast ha.1 : (0 : ℝ) < ε) (secant_cone ha h)

theorem binaryCode_injective (ha : Algebra ε D) (h : AdmissiblePhysicalBridge.ActualBounds D) :
    Function.Injective certifiedReturnSystem.code := by
  have hp : (0 : ℝ) < ε := by exact_mod_cast ha.1
  exact certifiedLegData.returnData.code_injective_of_branchCone certifiedLegData.branchLabel
    hp (certifiedLegData.branch_cone hp (secant_cone ha h))

def binaryConjugacy (ha : Algebra ε D) (h : AdmissiblePhysicalBridge.ActualBounds D) :
    certifiedReturnSystem.invariantSet ≃ₜ TwoShift := by
  letI : CompactSpace certifiedReturnSystem.invariantSet :=
    isCompact_iff_compactSpace.mp certifiedReturnSystem.compact
  exact Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective certifiedReturnSystem.code
      ⟨binaryCode_injective ha h, certifiedReturnSystem.onto_code⟩)
    certifiedReturnSystem.continuous_code

private def finTwoBool : Fin 2 ≃ₜ Bool where
  toFun i := if i = 0 then false else true
  invFun b := if b then 1 else 0
  left_inv i := by fin_cases i <;> rfl
  right_inv b := by cases b <;> rfl
  continuous_toFun := continuous_of_discreteTopology
  continuous_invFun := continuous_of_discreteTopology

def cantorHomeomorph (ha : Algebra ε D) (h : AdmissiblePhysicalBridge.ActualBounds D) :
    certifiedReturnSystem.invariantSet ≃ₜ cantorSet :=
  (binaryConjugacy ha h).trans
    ((Homeomorph.piCongrRight fun _ : ℤ => finTwoBool).trans
      ((Homeomorph.piCongrLeft (Y := fun _ : ℕ => Bool) Equiv.intEquivNat).trans
        cantorSetHomeomorphNatToBool.symm))

theorem fullSectionTube_uniformly_hyperbolic (ha : Algebra ε D)
    (h : AdmissiblePhysicalBridge.ActualBounds D) :
    Nonempty (PhysicalHyperbolicSplitting (FullSectionFactor.flowTube certifiedLegData)
      (FullSectionFactor.flowTube_mapsTo certifiedLegData)
      (Real.log 2 / tauPlus) (Real.log 3 / tauPlus)) := by
  obtain ⟨frame⟩ := CertifiedPhysicalReturnDirections.exists_return_frame_of_flexible_bounds (actual_matrix_bounds ha h)
  obtain ⟨F⟩ := PhysicalReturnCocycle.hyperbolicTubeData_of_frame frame
  exact ⟨F.toPhysicalHyperbolicSplitting.restrict PhysicalReturnCocycle.segmentTube_eq_fullSectionTube.ge
    (FullSectionFactor.flowTube_mapsTo certifiedLegData)⟩

theorem certifiedFlowTube_uniformly_hyperbolic (ha : Algebra ε D)
    (h : AdmissiblePhysicalBridge.ActualBounds D) :
    Nonempty (PhysicalHyperbolicSplitting certifiedFlowTube
      certifiedReturnSystem.flowTube_mapsTo (Real.log 2 / tauPlus) (Real.log 3 / tauPlus)) := by
  obtain ⟨F⟩ := fullSectionTube_uniformly_hyperbolic ha h
  exact ⟨F.restrict certifiedLegData.induced_flowTube_subset_full certifiedReturnSystem.flowTube_mapsTo⟩

theorem cantor_flow_horseshoe (ha : Algebra ε D) (h : AdmissiblePhysicalBridge.ActualBounds D) :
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
end ABCFlow.ConeGraphPhysicalBridge

/-! Literal assembly of the nine original actual event derivatives.
The boxes are sufficient enclosures, not the recorded hulls
`ConeHullCertificate.recorded`.
No actual enclosure or numerical acceptance is a hypothesis. -/
set_option autoImplicit false
namespace ABCFlow.AllActualConeBounds

def hulls : Fin 9 → ConeHullCertificate.Box :=
  ![Leg0ScalarData.hull, Leg1ScalarData.hull, Leg2ScalarData.hull,
    Leg3ScalarData.hull, Leg4ScalarData.hull, M0CertifiedCone.hull,
    Leg6ScalarData.hull, Leg7ScalarData.hull, Leg8ScalarData.hull]

theorem algebra (e : Fin 9) : ConeHullCertificate.Check (hulls e) (1/10) ∧
    (ConeGraphTransform.Box.Check (hulls e) ∨ FlexibleConeGraph.Box.ThinCheck (hulls e)) := by
  fin_cases e
  · exact ⟨Leg0ScalarData.algebra.1, Or.inl Leg0ScalarData.algebra.2⟩
  · exact ⟨Leg1ScalarData.algebra.1, Or.inl Leg1ScalarData.algebra.2⟩
  · exact ⟨Leg2ScalarData.algebra.1, Or.inl Leg2ScalarData.algebra.2⟩
  · exact ⟨Leg3ScalarData.algebra.1, Or.inr Leg3ScalarData.algebra.2⟩
  · exact ⟨Leg4ScalarData.algebra.1, Or.inl Leg4ScalarData.algebra.2⟩
  · exact ⟨M0CertifiedCone.algebra.1, Or.inl M0CertifiedCone.algebra.2⟩
  · exact ⟨Leg6ScalarData.algebra.1, Or.inl Leg6ScalarData.algebra.2⟩
  · exact ⟨Leg7ScalarData.algebra.1, Or.inr Leg7ScalarData.algebra.2⟩
  · exact ⟨Leg8ScalarData.algebra.1, Or.inl Leg8ScalarData.algebra.2⟩

theorem actual_derivative_encloses (e : Fin 9) :
    ConeSecants.Encloses (legWindows e).mapDerivative HSet.square (hulls e) := by
  fin_cases e
  · exact Leg0CertifiedCone.actual_derivative_encloses
  · exact Leg1CertifiedCone.actual_derivative_encloses
  · exact Leg2CertifiedCone.actual_derivative_encloses
  · exact Leg3CertifiedCone.actual_derivative_encloses
  · exact Leg4CertifiedCone.actual_derivative_encloses
  · exact M0CertifiedCone.actual_derivative_encloses
  · exact Leg6CertifiedCone.actual_derivative_encloses
  · exact Leg7CertifiedCone.actual_derivative_encloses
  · exact Leg8CertifiedCone.actual_derivative_encloses

end ABCFlow.AllActualConeBounds

/-! Unconditional physical horseshoe for the original equal-parameter ABC
flow. The actual enclosures `AllActualConeBounds.hulls` discharge every cone
premise; the invariant sets, return maps, physical flow and certified rates are
unchanged. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.ActualHorseshoeRelease
open Set EntropyConstants

theorem algebra : ConeGraphPhysicalBridge.Algebra (1/10) AllActualConeBounds.hulls :=
  ⟨by norm_num, AllActualConeBounds.algebra⟩

theorem cantor_flow_horseshoe :
    Function.Bijective certifiedReturnSystem.code ∧
    Function.Semiconj certifiedReturnSystem.code certifiedReturnSystem.returnMap shift ∧
    Nonempty (certifiedReturnSystem.invariantSet ≃ₜ cantorSet) ∧
    certifiedFlowTube.Nonempty ∧ IsCompact certifiedFlowTube ∧
    Nonempty (PhysicalHyperbolicSplitting certifiedFlowTube
      certifiedReturnSystem.flowTube_mapsTo (Real.log 2 / tauPlus) (Real.log 3 / tauPlus)) ∧
    (((1313142 : ℝ) / 100000000 : ℝ) : EReal) < Dynamics.coverEntropy
      ((certifiedReturnSystem.flowTube_mapsTo 1).restrict (torusFlow 1) certifiedFlowTube certifiedFlowTube) univ :=
  ConeGraphPhysicalBridge.cantor_flow_horseshoe algebra AllActualConeBounds.actual_derivative_encloses

def binaryConjugacy : certifiedReturnSystem.invariantSet ≃ₜ TwoShift :=
  ConeGraphPhysicalBridge.binaryConjugacy algebra AllActualConeBounds.actual_derivative_encloses

def fullSectionConjugacy :
    ChartSymbolicSystem.invariantSet certifiedLegData ≃ₜ ChartSymbolicSystem.admissible :=
  ConeGraphPhysicalBridge.graphConjugacy algebra AllActualConeBounds.actual_derivative_encloses

theorem fullSectionConjugacy_semiconj :
    Function.Semiconj fullSectionConjugacy
      (ChartSymbolicSystem.returnMap certifiedLegData) ChartSymbolicSystem.symbolicShift :=
  ConeGraphPhysicalBridge.graphConjugacy_semiconj algebra AllActualConeBounds.actual_derivative_encloses

theorem fullSectionTube_uniformly_hyperbolic :
    Nonempty (PhysicalHyperbolicSplitting (FullSectionFactor.flowTube certifiedLegData)
      (FullSectionFactor.flowTube_mapsTo certifiedLegData)
      (Real.log 2 / tauPlus) (Real.log 3 / tauPlus)) :=
  ConeGraphPhysicalBridge.fullSectionTube_uniformly_hyperbolic algebra
    AllActualConeBounds.actual_derivative_encloses

/-- Distinct geometric streamlines, counted by their attained least physical
period, in the same full-section tube whose hyperbolicity is proved above. -/
theorem periodic_streamlines_at_certified_rate :
    ∀ᶠ T : ℝ in Filter.atTop, ∃ O : Finset (Set Torus),
      (∀ o ∈ O, PeriodicWordCounting.HasLeastFlowPeriodAtMost T o ∧
        o ⊆ FullSectionFactor.flowTube certifiedLegData) ∧
        Real.exp (((887226 : ℝ) / 100000000) * T) ≤ O.card :=
  ExponentialStreamlines.eventually_least_period_rate_00887226

end ABCFlow.ActualHorseshoeRelease
