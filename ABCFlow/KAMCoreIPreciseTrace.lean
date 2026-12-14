/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIEllipticity
import ABCFlow.KAMReturnNeighborhoodOfGerm

/-! Literal manuscript trace bounds from the accepted first-core
quarter scalar. No new numerical trajectory or derivative data are introduced.
The interval inclusion below is checked by the kernel.
No rotation interval, producer-box uniqueness, or twist is asserted. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAMCoreIPrecise
open Set KAM KAMCoreIC0 KAMCoreIC1

def traceBox : RationalInterval :=
  ⟨-1964531550/1000000000, -1964531549/1000000000⟩

def scalarTraceBox : RationalInterval :=
  ((((RationalInterval.point 4).mul scalarBox).add (RationalInterval.point (-2))).pow 2).add
    (RationalInterval.point (-2))

theorem scalar_gate : scalarTraceBox.Included traceBox := by
  decide +kernel

theorem scalar_trace_mem (q : ℝ) (hq : q ∈ scalarBox) :
    (4*q-2)^2-2 ∈ traceBox := by
  have h := RationalInterval.add_mem
    (RationalInterval.pow_mem
      (RationalInterval.add_mem
        (RationalInterval.mul_mem (RationalInterval.mem_point 4) hq)
        (RationalInterval.mem_point (-2))) 2)
    (RationalInterval.mem_point (-2))
  apply RationalInterval.mem_of_included scalar_gate
  simpa only [scalarTraceBox, Rat.cast_ofNat, Rat.cast_neg, sub_eq_add_neg] using h

theorem core_i_precise_return_exists :
    ∃ m ∈ recordedFixedBox .i, ∃ T ∈ periodBox, 0<T ∧
      scaledFlow T (chart .i m) = chart .i m + scaledDeck (winding .i) ∧
      ∃ (τ : Plane → ℝ) (P : Plane → Plane),
        τ m=T ∧ P m=m ∧ AnalyticAt ℝ τ m ∧ AnalyticAt ℝ P m ∧
        ReturnEquation .i τ P m ∧ (fderiv ℝ P m).toLinearMap.det=1 ∧
        Matrix.trace (LinearMap.toMatrix' (fderiv ℝ P m).toLinearMap) ∈ traceBox := by
  obtain ⟨b,hb,t,ht,hx,hz,hp,hT,hclose,hs⟩ := exists_quarter_hit_with_scalar_bound
  have hm : ![0,b] ∈ recordedFixedBox .i := by
    constructor
    · change ((recordedFixedA .i).lo : ℝ) ≤ 0 ∧ 0 ≤ ((recordedFixedA .i).hi : ℝ)
      norm_num [recordedFixedA]
    · exact hb
  have hf := recordedFixedBox_subset_fluxBox .i hm
  obtain ⟨τ,P,hτ,hP,haτ,haP,he,hd⟩ := exists_analytic_return_germ .i ![0,b] (4*t) hf hclose
  have hn : scaledField (chart .i ![0,b]) 0 ≠ 0 := normal_field_ne_zero_on_fluxBox .i hf
  have htrace := core_i_return_trace ![0,b] (4*t) τ P
    haτ.differentiableAt haP.differentiableAt hτ hP he hn
  rw [core_i_spatial_trace b t hx hz, quarterCubic_eq_scalar] at htrace
  have hbound : Matrix.trace (LinearMap.toMatrix' (fderiv ℝ P ![0,b]).toLinearMap) ∈ traceBox := by
    rw [htrace]
    exact scalar_trace_mem (quarterScalar b t) hs
  exact ⟨![0,b],hm,4*t,hT,hp,hclose,τ,P,hτ,hP,haτ,haP,he,hd,hbound⟩

theorem core_i_precise_neighborhood_exists :
    ∃ m ∈ recordedFixedBox .i, ∃ T ∈ periodBox, 0<T ∧
      scaledFlow T (chart .i m) = chart .i m + scaledDeck (winding .i) ∧
      ∃ N : AnalyticAreaReturnNeighborhood .i m T,
        AnalyticAt ℝ N.time m ∧ AnalyticAt ℝ N.returnMap m ∧
        (fderiv ℝ N.returnMap m).toLinearMap.det=1 ∧
        Matrix.trace (LinearMap.toMatrix' (fderiv ℝ N.returnMap m).toLinearMap) ∈ traceBox := by
  obtain ⟨m,hm,T,hT,hp,hclose,τ,P,hτ,hP,haτ,haP,he,hd,htrace⟩ :=
    core_i_precise_return_exists
  obtain ⟨N,hNt,hNP⟩ := exists_analytic_area_return_neighborhood_of_germ
    .i m T τ P (recordedFixedBox_subset_fluxBox .i hm) hp hτ hP haτ haP he
  refine ⟨m,hm,T,hT,hp,hclose,N,?_,?_,?_,?_⟩
  · simpa only [hNt] using haτ
  · simpa only [hNP] using haP
  · simpa only [hNP] using hd
  · simpa only [hNP] using htrace

end ABCFlow.KAMCoreIPrecise
