/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoherentNonzeroModel
import ABCFlow.KAMUniformErgodicRates

/-! The physical KAM family conclusion from one coherent nonzero model.
Every retained property at a scale concerns the same family and geometry.
The target radius is arbitrary and positive; no effective cutoff is claimed. -/

set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology

namespace ABCFlow.KAM
open OrientedEllipticBasis NormalForm ComplexRealTaylor Annular Moser RecordedRate

def CoherentPhysicalFamilies {c : Core} {m : Plane} {T : ℝ}
    (N : AnalyticAreaReturnNeighborhood c m T) : Prop :=
  ∃ R : LocalDiscReturnNeighborhood N,
  ∃ z : ℂ, Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z ∧
    ‖z‖ = 1 ∧ 0 < sigma N.areaDerivativeMatrix z ∧
    let f := N.normalizedAreaReturn z
    let H := coordinateChange z (quadraticCoefficients f 0) (cubicCoefficients f 0)
    let γ := twistExpression z (N.normalizedCoefficients z)
    ∃ I : ℂ → ℂ,
    let K := I ∘ (f ∘ H)
    ∃ e : OpenPartialHomeomorph ℂ ℂ,
    ∃ he : (e : ℂ → ℂ) = K,
    (0 : ℂ) ∈ e.source ∧
    ∃ hzero : K 0 = 0,
    ∃ C : NormalFormChartNeighborhood N z H I K,
    ∃ D : ExtensionData K (Complex.arg z) γ,
      SmallRadialIntersection K ∧ γ ≠ 0 ∧
      ∀ r : ℝ, 0 < r → ∀ narrow : Bool,
        ∃ C' : NormalFormChartNeighborhood N z H I K, C'.domain ⊆ C.domain ∧
          (∀ w ∈ C'.domain, 0 < density c (N.normalFormSectionChart z H w)) ∧
          (∀ w ∈ C'.domain, N.time (N.normalFormSectionChart z H w) ∈
            Ioo (roofLo c narrow) (roofHi c narrow)) ∧
          ∃ A a q t0 : ℝ, 0 < A ∧ 0 < a ∧ 0 < q ∧ q ≤ 1 ∧
            0 < t0 ∧ t0 ≤ 1/2 ∧ a+16*q ≤ 1 ∧
            ∀ (t : ℝ) (ht : 0 < t), t ≤ t0 →
              ∃ P : PerfectInvariantFamily D a q t A,
              ∃ S' : InvariantLiftFamily (scaledPhysicalMap K (t^2)) (D.lift (t^2)) P.frequencies,
                S'.lowerRadius = 1/2 ∧ S'.upperRadius = 5/2 ∧
                ∃ G' : C'.FilledFamilyGeometry S' R e (pow_pos ht 2).ne' r,
                  C'.SolidFamilyGeometry S' R (pow_pos ht 2) e he hzero G' ∧
                  (∀ η, C'.HasPositiveRoofCohomology (S'.data η)) ∧
                  C'.FamilyPhysicalTimeLinearization S' R (pow_pos ht 2).ne' G'.localized.geometry ∧
                  C'.FamilyAnalyticPhysicalTime S' R (pow_pos ht 2).ne' G'.localized.geometry ∧
                  (∀ (η : P.frequencies)
                    (x : (C'.familyCircleReturnData S' R (pow_pos ht 2).ne' G'.localized.geometry η).flowTube),
                    DenseRange (fun u : Ici (0 : ℝ) =>
                      (C'.familyCircleReturnData S' R (pow_pos ht 2).ne' G'.localized.geometry η).tubeFlow u.val x)) ∧
                  C'.FamilyBallistic S' R (pow_pos ht 2).ne' G'.localized.geometry ∧
                  C'.FamilyRecordedRates S' narrow ∧
                  C'.FamilyUniqueEquidistribution S' R (pow_pos ht 2).ne' G'.localized.geometry

theorem coherent_physical_families {c : Core} {m : Plane} {T : ℝ}
    (N : AnalyticAreaReturnNeighborhood c m T) (hm : m ∈ fluxBox c)
    (hT : CertifiedPeriod c T) (hDisc : Nonempty (LocalDiscReturnNeighborhood N))
    (hModel : CoherentNonzeroModel N) : CoherentPhysicalFamilies N := by
  obtain ⟨R⟩ := hDisc
  obtain ⟨z,heig,hn,hσ,I,e,he,he0,hzero,C,D,hRadial,hγ⟩ := hModel
  refine ⟨R,z,heig,hn,hσ,I,e,he,he0,hzero,C,D,hRadial,hγ,?_⟩
  intro r hr narrow
  exact C.uniform_ergodic_rate_families R e he hzero hm he0 D
    (s := 1) zero_lt_one hγ hRadial hr hT narrow

end ABCFlow.KAM

