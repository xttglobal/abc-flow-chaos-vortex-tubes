/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMSharedCanonicalBounds
import ABCFlow.KAMSharedFluxBounds

/-! Semantic bridge for the compact shared numerator evaluator. The exact
same return germ supplies raw jets and multiplier; six density bounds may be
reused after one set of inclusion proofs. No concrete memberships or finite
sign are supplied by this module. -/
set_option autoImplicit false
namespace ABCFlow.KAM.SharedNumeratorCore
open RationalInterval FluxJetBounds CanonicalPacketBounds NormalForm OrientedEllipticBasis
variable {c : Core} {m : Plane} {T : ℝ} {G : Fin 6 → RationalInterval}

theorem actualTwistNumerator_mem (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ recordedFixedBox c) (ha : AnalyticAt ℝ N.returnMap m)
    (hG : ∀ j, FluxDensityBounds.values c m j ∈ G j)
    {P : Packet} (hP : P.Mem N) {z : ℂ} {Z : RationalComplexBox} (hz : z ∈ Z) :
    N.actualTwistNumerator z ∈ (evaluate (mkContext c G) P Z).numerator := by
  change N.actualTwistNumerator z ∈ (finish (canonical (mkContext c G) P) Z).numerator
  rw [SharedFluxBounds.finish_numerator_eq]
  obtain ⟨hA,hH,hK⟩ := canonical_mem N hm hG hP
  exact SharedFluxBounds.actualTwistNumerator_mem_of_canonical N
    (recordedFixedBox_subset_fluxBox c hm) ha hA hH hK hz

theorem actualTwistNumerator_mem_of_flux_included (n : ℕ)
    (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ recordedFixedBox c) (ha : AnalyticAt ℝ N.returnMap m)
    (hG : ∀ j, (FluxDensityBounds.boxes n c j).Included (G j))
    {P : Packet} (hP : P.Mem N) {z : ℂ} {Z : RationalComplexBox} (hz : z ∈ Z) :
    N.actualTwistNumerator z ∈ (evaluate (mkContext c G) P Z).numerator :=
  actualTwistNumerator_mem N hm ha (flux_mem_of_included n hm hG) hP hz

theorem actualTwistNumerator_mem_of_included (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ recordedFixedBox c) (ha : AnalyticAt ℝ N.returnMap m)
    (hG : ∀ j, FluxDensityBounds.values c m j ∈ G j)
    {P : Packet} (hP : P.Mem N) {z : ℂ} {Z : RationalComplexBox} (hz : z ∈ Z)
    {I : RationalInterval} (hI : (evaluate (mkContext c G) P Z).numerator.Included I) :
    N.actualTwistNumerator z ∈ I :=
  mem_of_included hI (actualTwistNumerator_mem N hm ha hG hP hz)

theorem actual_twist_ne_zero (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ recordedFixedBox c) (ha : AnalyticAt ℝ N.returnMap m)
    (hG : ∀ j, FluxDensityBounds.values c m j ∈ G j)
    {P : Packet} (hP : P.Mem N) {z : ℂ} {Z : RationalComplexBox} (hzBox : z ∈ Z)
    {I : RationalInterval} (hI : (evaluate (mkContext c G) P Z).numerator.Included I)
    (hsign : 0 < I.lo ∨ I.hi < 0)
    (hdet : N.areaDerivativeMatrix.det = 1)
    (he : Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z)
    (hσ : 0 < sigma N.areaDerivativeMatrix z) (hz : ‖z‖ = 1)
    (hd : ∀ j : Fin 8, denominator z j ≠ 0) :
    twistExpression z (N.normalizedCoefficients z) ≠ 0 := by
  apply (N.actual_twist_ne_zero_iff_numerator hdet z he hσ hz hd).mpr
  have h := actualTwistNumerator_mem_of_included N hm ha hG hP hzBox hI
  rcases hsign with hpos | hneg
  · exact (lt_of_lt_of_le (Rat.cast_pos.mpr hpos) h.1).ne'
  · exact (lt_of_le_of_lt h.2 (Rat.cast_lt_zero.mpr hneg)).ne

end ABCFlow.KAM.SharedNumeratorCore

