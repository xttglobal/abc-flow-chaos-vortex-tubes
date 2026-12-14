/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIC0.Family.Window
import ABCFlow.KAMCoreShooting
import ABCFlow.CenteredCoordinateShooting

set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAMCoreIC0.Family
open Set KAM

def bracket : RationalInterval := ⟨(7050456708732225 : ℚ) / 18014398509481984, (7050456708732477 : ℚ) / 18014398509481984⟩
def centerTime : ℚ := 6470554641956673 / 8000000000000000

theorem initial_mem (b : ℝ) (hb : b ∈ bracket) :
    ∀ i, physicalCoreIStart b i ∈ initial i := by
  have hx := RationalInterval.mul_mem (RationalInterval.mem_point (-1/2)) TrigInterval.pi_mem
  have hz := RationalInterval.mul_mem TrigInterval.pi_mem hb
  intro i
  fin_cases i
  · apply RationalInterval.mem_of_included
      (show ((RationalInterval.point (-1/2)).mul TrigInterval.piBounds).Included (initial 0) by decide +kernel)
    simpa [physicalCoreIStart, chart_i, mul_comm, div_eq_mul_inv] using hx
  · have h := RationalInterval.mem_point (0 : ℚ)
    apply RationalInterval.mem_of_included
      (show (RationalInterval.point 0).Included (initial 1) by decide +kernel)
    simpa [physicalCoreIStart, chart_i] using h
  · apply RationalInterval.mem_of_included
      (show (TrigInterval.piBounds.mul bracket).Included (initial 2) by decide +kernel)
    simpa [physicalCoreIStart, chart_i] using hz

theorem final_mem (b : ℝ) (hb : b ∈ bracket) :
    ∀ i, coverFlow (centerTime : ℝ) (physicalCoreIStart b) i ∈ finalBox i := by
  have h := FlowTrace.sound initial trace trace_accepted (physicalCoreIStart b) (initial_mem b hb)
  rw [elapsed_exact, finish_exact] at h
  exact h

theorem window_mem (b : ℝ) (hb : b ∈ bracket) (t : ℝ)
    (ht : t ∈ Icc ((centerTime : ℝ)-delta) ((centerTime : ℝ)+delta)) :
    ∀ i, coverFlow t (physicalCoreIStart b) i ∈ window i := by
  have hd : |t-(centerTime : ℝ)| ≤ (delta : ℝ) := abs_le.mpr ⟨by linarith [ht.1], by linarith [ht.2]⟩
  exact fun i => coverFlow_time_pad_mem (physicalCoreIStart b) i hd (final_mem b hb i)

theorem field_mem (b : ℝ) (hb : b ∈ bracket) (t : ℝ)
    (ht : t ∈ Icc ((centerTime : ℝ)-delta) ((centerTime : ℝ)+delta)) :
    ∀ i, field (coverFlow t (physicalCoreIStart b)) i ∈ fieldBox i := by
  have hs (j : Fin 3) := RationalInterval.mem_of_included (sin_included j)
    (TrigInterval.reducedSin_mem 24 (window_mem b hb t ht j) 0 false)
  have hc (j : Fin 3) := RationalInterval.mem_of_included (cos_included j)
    (TrigInterval.reducedCos_mem 24 (window_mem b hb t ht j) 0 false)
  intro i
  fin_cases i
  · exact RationalInterval.mem_of_included (by decide +kernel) (RationalInterval.add_mem (hs 2) (hc 1))
  · exact RationalInterval.mem_of_included (by decide +kernel) (RationalInterval.add_mem (hs 0) (hc 2))
  · exact RationalInterval.mem_of_included (by decide +kernel) (RationalInterval.add_mem (hs 1) (hc 0))

theorem crossing (b : ℝ) (hb : b ∈ bracket) :
    ∃! t, t ∈ Icc ((centerTime : ℝ)-delta) ((centerTime : ℝ)+delta) ∧
      coverFlow t (physicalCoreIStart b) 0 = 0 := by
  apply coverFlow_coordinate_centered_crossing (physicalCoreIStart b) 0
    (centerTime : ℝ) (delta : ℝ) ((fieldBox 0).lo : ℝ)
  · exact_mod_cast (show 0 ≤ delta by decide +kernel)
  · exact_mod_cast (show 0 < (fieldBox 0).lo by decide +kernel)
  · have h := TrigInterval.abs_le_magnitude (final_mem b hb 0)
    have hm : TrigInterval.magnitude (finalBox 0) ≤ (fieldBox 0).lo*delta := by decide +kernel
    exact h.trans (by exact_mod_cast hm)
  · intro t ht
    exact (field_mem b hb t ht 0).1

theorem event_z_mem (b : ℝ) (hb : b ∈ bracket) (t : ℝ)
    (ht : t ∈ Icc ((centerTime : ℝ)-delta) ((centerTime : ℝ)+delta))
    (hhit : coverFlow t (physicalCoreIStart b) 0 = 0) :
    coverFlow t (physicalCoreIStart b) 2 ∈
      (finalBox 2).add ((fieldBox 2).mul ((finalBox 0).neg.dividePositive (fieldBox 0))) := by
  have hd : (0 : ℝ) ≤ delta := by exact_mod_cast (show 0 ≤ delta by decide +kernel)
  exact coverFlow_event_coordinate_mem (physicalCoreIStart b) 0 2
    (show (centerTime : ℝ) ∈ Icc ((centerTime : ℝ)-delta) ((centerTime : ℝ)+delta)
      from ⟨by linarith, by linarith⟩)
    ht hhit (final_mem b hb 0) (final_mem b hb 2)
    (fun r hr => field_mem b hb r hr 0) (fun r hr => field_mem b hb r hr 2)
    (by decide +kernel)

end ABCFlow.KAMCoreIC0.Family
