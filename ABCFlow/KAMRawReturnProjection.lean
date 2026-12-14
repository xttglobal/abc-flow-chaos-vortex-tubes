/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreEventJets
import ABCFlow.KAMSourcePhysicalJets
import ABCFlow.KAMCoreIIFrameTrace

/-! Exact projection of actual core-II higher return derivatives.
The same return neighborhood and its deck closure are retained. Leading
physical derivatives stay projected before interval evaluation. -/

set_option autoImplicit false
noncomputable section

namespace ABCFlow.KAM.RawReturnProjection

open KAMCoreIIFrameTrace ReturnEventJet

def row (f : Space) (i : Fin 2) : Space := ![coefficientA f, coefficientB f] i

-- Keep the elementary row algebra independent of concrete numerator data.
private theorem dotA_formula (f U : Space) :
    dot (coefficientA f) U = -U 1 + f 1 * coreIIEvent U / coreIIEvent f := by
  simp only [dot, coefficientA, Fin.sum_univ_three, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val_two, coreIIEvent, normal,
    ContinuousLinearMap.neg_apply, ContinuousLinearMap.add_apply,
    ContinuousLinearMap.sub_apply, ContinuousLinearMap.proj_apply]
  simp only [div_eq_mul_inv, Matrix.vecHead, Matrix.vecTail, Function.comp_apply,
    Matrix.cons_val_zero, Matrix.cons_val_one, Fin.succ_zero_eq_one]
  ring

private theorem dotB_formula (f U : Space) :
    dot (coefficientB f) U = U 2 - f 2 * coreIIEvent U / coreIIEvent f := by
  simp only [dot, coefficientB, Fin.sum_univ_three, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val_two, coreIIEvent, normal,
    ContinuousLinearMap.neg_apply, ContinuousLinearMap.add_apply,
    ContinuousLinearMap.sub_apply, ContinuousLinearMap.proj_apply]
  simp only [div_eq_mul_inv, Matrix.vecHead, Matrix.vecTail, Function.comp_apply,
    Matrix.cons_val_zero, Matrix.cons_val_one, Fin.succ_zero_eq_one]
  ring

theorem dot_add (a u v : Space) : dot a (u + v) = dot a u + dot a v := by
  simp only [dot, Pi.add_apply, mul_add, Finset.sum_add_distrib]

theorem dot_smul (a u : Space) (r : ℝ) : dot a (r • u) = r * dot a u := by
  simp only [dot, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  ring

theorem time_functional (f R : Space) (hs : coreIIEvent f ≠ 0) :
    -normal .ii R / normal .ii (Real.pi⁻¹ • f) =
      (-coreIIEvent R * Real.pi) / coreIIEvent f := by
  have hf : normal .ii f ≠ 0 := by
    simpa only [coreIIEvent, ContinuousLinearMap.neg_apply, neg_ne_zero] using hs
  simp only [coreIIEvent, ContinuousLinearMap.neg_apply, map_smul, smul_eq_mul]
  field_simp [Real.pi_ne_zero, hf]

theorem event_projector (f R : Space) (hs : coreIIEvent f ≠ 0) :
    sectionCoordinates .ii
      (R + (-normal .ii R / normal .ii (Real.pi⁻¹ • f)) • (Real.pi⁻¹ • f)) =
      ![dot (coefficientA f) R, dot (coefficientB f) R] := by
  rw [time_functional f R hs, smul_smul]
  have hc : ((-coreIIEvent R * Real.pi) / coreIIEvent f) * Real.pi⁻¹ =
      -coreIIEvent R / coreIIEvent f := by
    field_simp [Real.pi_ne_zero, hs]
  rw [hc]
  ext i
  fin_cases i
  · simp [sectionCoordinates, dotA_formula, div_eq_mul_inv]
    <;> ring
  · simp [sectionCoordinates, dotB_formula, div_eq_mul_inv]
    <;> ring

theorem closing_velocity {m : Plane} {T : ℝ}
    (hclose : scaledFlow T (chart .ii m) = chart .ii m + scaledDeck (winding .ii)) :
    velocity .ii T m = Real.pi⁻¹ • field (Real.pi • chart .ii m) := by
  rw [velocity, endpoint, fixedTimeSource, hclose, scaledField_deck]
  rfl

theorem physical_speed_ne_zero {m : Plane} {T : ℝ}
    (N : AnalyticAreaReturnNeighborhood .ii m T) (hJ : EventJetData N)
    (hclose : scaledFlow T (chart .ii m) = chart .ii m + scaledDeck (winding .ii)) :
    coreIIEvent (field (Real.pi • chart .ii m)) ≠ 0 := by
  intro hz
  have hn : normal .ii (field (Real.pi • chart .ii m)) = 0 := by
    simpa only [coreIIEvent, ContinuousLinearMap.neg_apply, neg_eq_zero] using hz
  apply hJ.speed_ne_zero
  rw [speed, closing_velocity hclose, map_smul, hn, smul_zero]

theorem second_projected_remainder {m : Plane} {T : ℝ}
    (N : AnalyticAreaReturnNeighborhood .ii m T) (hJ : EventJetData N)
    (hclose : scaledFlow T (chart .ii m) = chart .ii m + scaledDeck (winding .ii))
    (u v : Plane) :
    LocalJet.second N.returnMap m u v =
      ![dot (coefficientA (field (Real.pi • chart .ii m))) (remainder2 .ii T m u v),
        dot (coefficientB (field (Real.pi • chart .ii m))) (remainder2 .ii T m u v)] := by
  rw [LocalJet.second_eq_iterated, (hJ.second u v).2]
  simp only [time2, speed, closing_velocity hclose]
  exact event_projector _ _ (physical_speed_ne_zero N hJ hclose)

theorem third_projected_remainder {m : Plane} {T : ℝ}
    (N : AnalyticAreaReturnNeighborhood .ii m T) (hJ : EventJetData N)
    (hclose : scaledFlow T (chart .ii m) = chart .ii m + scaledDeck (winding .ii))
    (w u v : Plane) :
    LocalJet.third N.returnMap m w u v =
      ![dot (coefficientA (field (Real.pi • chart .ii m))) (remainder3 .ii T m w u v),
        dot (coefficientB (field (Real.pi • chart .ii m))) (remainder3 .ii T m w u v)] := by
  rw [LocalJet.third_eq_iterated, (hJ.third w u v).2]
  simp only [time3, speed, closing_velocity hclose]
  exact event_projector _ _ (physical_speed_ne_zero N hJ hclose)

theorem second_axis {m : Plane} {T : ℝ}
    (N : AnalyticAreaReturnNeighborhood .ii m T) (hJ : EventJetData N)
    (hclose : scaledFlow T (chart .ii m) = chart .ii m + scaledDeck (winding .ii))
    (a b i : Fin 2) :
    LocalJet.second N.returnMap m (fluxAxis a) (fluxAxis b) i =
      Real.pi * dot (row (field (Real.pi • chart .ii m)) i)
        (flowHessian T (Real.pi • chart .ii m) (![e₁ .ii,e₂ .ii] a) (![e₁ .ii,e₂ .ii] b)) +
      dot (row (field (Real.pi • chart .ii m)) i)
        (joint2 .ii T m (graph1 .ii T m (fluxAxis a)) (graph1 .ii T m (fluxAxis b))) := by
  rw [second_projected_remainder N hJ hclose]
  simp only [remainder2, SourcePhysicalJets.source2_eq]
  fin_cases i <;> simp only [row, dot_add, dot_smul] <;> rfl

theorem third_axis {m : Plane} {T : ℝ}
    (N : AnalyticAreaReturnNeighborhood .ii m T) (hJ : EventJetData N)
    (hclose : scaledFlow T (chart .ii m) = chart .ii m + scaledDeck (winding .ii))
    (w u v i : Fin 2) :
    LocalJet.third N.returnMap m (fluxAxis w) (fluxAxis u) (fluxAxis v) i =
      (((Real.pi^2 * dot (row (field (Real.pi • chart .ii m)) i)
        (flowThirdDerivative T (Real.pi • chart .ii m)
          (![e₁ .ii,e₂ .ii] w) (![e₁ .ii,e₂ .ii] u) (![e₁ .ii,e₂ .ii] v)) +
        dot (row (field (Real.pi • chart .ii m)) i)
          (joint3 .ii T m (graph1 .ii T m (fluxAxis w))
            (graph1 .ii T m (fluxAxis u)) (graph1 .ii T m (fluxAxis v)))) +
        dot (row (field (Real.pi • chart .ii m)) i)
          (joint2 .ii T m (graph2 .ii T m (fluxAxis w) (fluxAxis u))
            (graph1 .ii T m (fluxAxis v)))) +
        dot (row (field (Real.pi • chart .ii m)) i)
          (joint2 .ii T m (graph1 .ii T m (fluxAxis u))
            (graph2 .ii T m (fluxAxis w) (fluxAxis v)))) +
        dot (row (field (Real.pi • chart .ii m)) i)
          (joint2 .ii T m (graph1 .ii T m (fluxAxis w))
            (graph2 .ii T m (fluxAxis u) (fluxAxis v))) := by
  rw [third_projected_remainder N hJ hclose]
  simp only [remainder3, SourcePhysicalJets.source3_eq]
  fin_cases i <;> simp only [row, dot_add, dot_smul] <;> rfl

end ABCFlow.KAM.RawReturnProjection

