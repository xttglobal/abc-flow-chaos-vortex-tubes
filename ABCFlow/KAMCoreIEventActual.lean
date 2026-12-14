/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIQuarterActual
import ABCFlow.KAMCoreIEventArithmetic

/-! One actual original-section return packet, flux form, and same core.
All event derivatives belong to the retained return neighborhood. -/
set_option autoImplicit false
set_option maxHeartbeats 2000000
set_option maxRecDepth 65536
noncomputable section
namespace ABCFlow.KAM.CoreIEventActual
open ScaledFlowJointInterval CoreINumerator CoreIQuarterActual
open KAMCoreIC0

theorem pi_mem : Real.pi ∈ E.piBox := by
  have he : E.piBox = TrigInterval.piBounds := by decide +kernel
  rw [he]
  exact TrigInterval.pi_mem

theorem trig_mem {b : ℝ} (hb : b ∈ Family.bracket) :
    Mem E.sine (fun i => Real.sin ((Real.pi • chart .i ![0,b]) i)) ∧
    Mem E.cosine (fun i => Real.cos ((Real.pi • chart .i ![0,b]) i)) := by
  have h := Family.position0.input_enclosures Family.position0_accepted
    (physicalCoreIStart b) (Family.initial_mem b hb)
  have hs : Family.position0.sinTable 0 = E.sine := by
    funext i
    fin_cases i <;> decide +kernel
  have hc : Family.position0.cosTable 0 = E.cosine := by
    funext i
    fin_cases i <;> decide +kernel
  rw [hs,hc] at h
  exact h

theorem field_included (i : Fin 3) :
    (((E.sine (sinIndex i)).add (E.cosine (cosIndex i))).dividePositive E.piBox).Included (E.fieldBox i) := by
  fin_cases i <;> decide +kernel

theorem field_mem {b : ℝ} (hb : b ∈ Family.bracket) :
    Mem E.fieldBox (scaledField (chart .i ![0,b])) := by
  obtain ⟨hs,hc⟩ := trig_mem hb
  intro i
  apply RationalInterval.mem_of_included (field_included i)
  have h := RationalInterval.dividePositive_mem
    (by decide +kernel : 0 < E.piBox.lo)
    (RationalInterval.add_mem (hs (sinIndex i)) (hc (cosIndex i)))
    pi_mem
  fin_cases i <;> simpa [scaledField, field, sinIndex, cosIndex, div_eq_mul_inv, mul_comm] using h

theorem event_context_valid {b : ℝ} (hb : b ∈ Family.bracket) : E.Valid ![0,b] :=
  ⟨pi_mem, by decide +kernel, field_mem hb 0,
    (trig_mem hb).1, (trig_mem hb).2, field_mem hb⟩

theorem flux_mem {b : ℝ} (hb : b ∈ Family.bracket) (j : Fin 6) :
    FluxDensityBounds.values .i ![0,b] j ∈ G j := by
  obtain ⟨hs,hc⟩ := trig_mem hb
  have hsa : Real.sin (Real.pi * (![0,b] : Plane) 0) ∈ E.sine 1 := by
    simpa using hs 1
  have hcb : Real.cos (Real.pi * (![0,b] : Plane) 1) ∈ E.cosine 2 := by
    simpa using hc 2
  have hca : Real.cos (Real.pi * (![0,b] : Plane) 0) ∈ E.cosine 1 := by
    simpa using hc 1
  have hsb : Real.sin (Real.pi * (![0,b] : Plane) 1) ∈ E.sine 2 := by
    simpa using hs 2
  have hp : Real.pi ∈ E.piBox := pi_mem
  fin_cases j
  · change density .i ![0,b] ∈ G 0
    rw [density_eq_normal]
    apply RationalInterval.mem_of_included
      (by decide +kernel : (E.fieldBox 0).Included (G 0))
    simpa [orientation, normal, one_mul] using field_mem hb 0
  · exact RationalInterval.mem_of_included (by decide +kernel : (E.sine 1).neg.Included (G 1))
      (RationalInterval.neg_mem hsa)
  · exact hcb
  · apply RationalInterval.mem_of_included
      (by decide +kernel : ((E.piBox.mul (E.cosine 1)).neg).Included (G 3))
    simpa [FluxDensityBounds.values, densityAA, Matrix.cons_val_succ,
      Matrix.cons_val_zero, neg_mul] using RationalInterval.neg_mem (RationalInterval.mul_mem hp hca)
  · apply RationalInterval.mem_of_included
      (by decide +kernel : (RationalInterval.point 0).Included (G 4))
    simpa [FluxDensityBounds.values, densityAB] using RationalInterval.mem_point 0
  · apply RationalInterval.mem_of_included
      (by decide +kernel : ((E.piBox.mul (E.sine 2)).neg).Included (G 5))
    simpa [FluxDensityBounds.values, densityBB, Matrix.cons_val_succ,
      Matrix.cons_val_zero, neg_mul] using RationalInterval.neg_mem (RationalInterval.mul_mem hp hsb)

theorem axis0 : fluxAxis 0 = (![1,0] : Plane) := by
  ext i
  fin_cases i <;> simp [fluxAxis]
theorem axis1 : fluxAxis 1 = (![0,1] : Plane) := by
  ext i
  fin_cases i <;> simp [fluxAxis]

theorem packet_mem {b t : ℝ} (hit : CoreIQuarterModel.Hit b t)
    (N : AnalyticAreaReturnNeighborhood .i ![0,b] (4*t)) (hJ : EventJetData N) : P.Mem N := by
  have hC := event_context_valid hit.1
  have hclose := core_i_closes_of_quarter_hit b t hit.2.2.1 hit.2.2.2
  have a0 := source1_0_mem hit
  have a1 := source1_1_mem hit
  have h0 := source2_0_mem hit
  have h1 := source2_1_mem hit
  have h2 := source2_2_mem hit
  have k0 := source3_0_mem hit
  have k1 := source3_1_mem hit
  have k2 := source3_2_mem hit
  have k3 := source3_3_mem hit
  refine ⟨?_,?_,?_⟩
  · intro j i
    fin_cases j
    · apply RationalInterval.mem_of_included (raw1_0_included i)
      simpa [AnalyticAreaReturnNeighborhood.rawColumn, axis0] using
        CoreIEventBounds.raw_first_mem hC hclose N hJ a0 i
    · apply RationalInterval.mem_of_included (raw1_1_included i)
      simpa [AnalyticAreaReturnNeighborhood.rawColumn, axis1] using
        CoreIEventBounds.raw_first_mem hC hclose N hJ a1 i
  · intro j i
    fin_cases j
    · apply RationalInterval.mem_of_included (raw2_0_included i)
      simpa [AnalyticAreaReturnNeighborhood.rawHessian, canonicalPair, Matrix.cons_val_zero,
        axis0] using CoreIEventBounds.raw_second_mem hC hclose N hJ a0 a0 h0 i
    · apply RationalInterval.mem_of_included (raw2_1_included i)
      simpa [AnalyticAreaReturnNeighborhood.rawHessian, canonicalPair, Matrix.cons_val_succ,
        Matrix.cons_val_zero, axis0, axis1] using CoreIEventBounds.raw_second_mem hC hclose N hJ a0 a1 h1 i
    · apply RationalInterval.mem_of_included (raw2_2_included i)
      simpa [AnalyticAreaReturnNeighborhood.rawHessian, canonicalPair, Matrix.cons_val_succ,
        Matrix.cons_val_zero, axis1] using CoreIEventBounds.raw_second_mem hC hclose N hJ a1 a1 h2 i
  · intro j i
    fin_cases j
    · apply RationalInterval.mem_of_included (raw3_0_included i)
      simpa [AnalyticAreaReturnNeighborhood.rawCubic, Matrix.cons_val_zero, axis0] using
        CoreIEventBounds.raw_third_mem hC hclose N hJ a0 a0 a0 h0 h0 h0 k0 i
    · apply RationalInterval.mem_of_included (raw3_1_included i)
      simpa [AnalyticAreaReturnNeighborhood.rawCubic, Matrix.cons_val_succ, Matrix.cons_val_zero,
        axis0, axis1] using CoreIEventBounds.raw_third_mem hC hclose N hJ a0 a0 a1 h0 h1 h1 k1 i
    · apply RationalInterval.mem_of_included (raw3_2_included i)
      simpa [AnalyticAreaReturnNeighborhood.rawCubic, Matrix.cons_val_succ, Matrix.cons_val_zero,
        axis0, axis1] using CoreIEventBounds.raw_third_mem hC hclose N hJ a0 a1 a1 h1 h1 h2 k2 i
    · apply RationalInterval.mem_of_included (raw3_3_included i)
      simpa [AnalyticAreaReturnNeighborhood.rawCubic, Matrix.cons_val_succ, Matrix.cons_val_zero,
        axis1] using CoreIEventBounds.raw_third_mem hC hclose N hJ a1 a1 a1 h2 h2 h2 k3 i

end ABCFlow.KAM.CoreIEventActual
