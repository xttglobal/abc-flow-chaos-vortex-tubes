/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMPhysicalSection

/-! Local projection injection and the uniquely prescribed deck sheet.
Physical section injection is local, including for the tilted second section. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology

namespace ABCFlow

theorem exists_project_injective_open_nhds (x : Space) :
    ∃ U : Set Space, IsOpen U ∧ x ∈ U ∧ InjOn project U := by
  let U : Set Space := ⋂ i : Fin 3,
    {u : Space | u i ∈ Ioo (x i-Real.pi) (x i+Real.pi)}
  have hU : IsOpen U := by
    apply isOpen_iInter_of_finite
    intro i
    exact isOpen_Ioo.preimage (continuous_apply i)
  have hx : x ∈ U := by
    apply mem_iInter.mpr
    intro i
    constructor <;> linarith [Real.pi_pos]
  refine ⟨U,hU,hx,?_⟩
  intro u hu v hv huv
  ext i
  have hui : u i ∈ Ioo (x i-Real.pi) (x i+Real.pi) := (mem_iInter.mp hu) i
  have hvi : v i ∈ Ioo (x i-Real.pi) (x i+Real.pi) := (mem_iInter.mp hv) i
  have huI : u i ∈ Ico (x i-Real.pi) ((x i-Real.pi)+2*Real.pi) :=
    ⟨hui.1.le,by linarith [hui.2]⟩
  have hvI : v i ∈ Ico (x i-Real.pi) ((x i-Real.pi)+2*Real.pi) :=
    ⟨hvi.1.le,by linarith [hvi.2]⟩
  have hi : (u i : AddCircle (2*Real.pi))=(v i : AddCircle (2*Real.pi)) := congrFun huv i
  exact (AddCircle.coe_eq_coe_iff_of_mem_Ico huI hvI).mp hi

theorem eventually_project_eq_iff_deck (x : Space) (k : Fin 3 → ℤ) :
    ∀ᶠ p : Space × Space in 𝓝 (x,x+deck k),
      project p.1=project p.2 ↔ p.2=p.1+deck k := by
  obtain ⟨U,hU,hx,hinj⟩ := exists_project_injective_open_nhds x
  have hfirst : ∀ᶠ p : Space × Space in 𝓝 (x,x+deck k), p.1 ∈ U :=
    continuous_fst.continuousAt.eventually (hU.mem_nhds hx)
  have hsub : Continuous (fun p : Space × Space => p.2-deck k) :=
    continuous_snd.sub continuous_const
  have hsecond : ∀ᶠ p : Space × Space in 𝓝 (x,x+deck k), p.2-deck k ∈ U := by
    have hn : U ∈ 𝓝 ((x+deck k)-deck k) := by
      rw [add_sub_cancel_right]
      exact hU.mem_nhds hx
    exact hsub.continuousAt.eventually_mem hn
  filter_upwards [hfirst,hsecond] with p hp₁ hp₂
  constructor
  · intro hp
    have hshift : project p.2=project (p.2-deck k) := by
      simpa only [sub_add_cancel] using project_deck (p.2-deck k) k
    have heq : p.1=p.2-deck k := hinj hp₁ hp₂ (hp.trans hshift)
    calc
      p.2 = (p.2-deck k)+deck k := (sub_add_cancel _ _).symm
      _ = p.1+deck k := congrArg (fun w : Space => w+deck k) heq.symm
  · intro hp
    rw [hp]
    exact (project_deck p.1 k).symm

namespace KAM

theorem physicalSection_injective_nhds (c : Core) (m : Plane) :
    ∃ V ∈ 𝓝 m, InjOn (physicalSection c) V := by
  obtain ⟨U,hU,hx,hinj⟩ := exists_project_injective_open_nhds (Real.pi • chart c m)
  let V : Set Plane := {u | Real.pi • chart c u ∈ U}
  have hV : V ∈ 𝓝 m :=
    ((chart_analyticAt c m).continuousAt.const_smul Real.pi).eventually (hU.mem_nhds hx)
  refine ⟨V,hV,?_⟩
  intro u hu v hv huv
  have hscaled : Real.pi • chart c u=Real.pi • chart c v := hinj hu hv huv
  have hchart : chart c u=chart c v := by
    have h := congrArg (fun w : Space => Real.pi⁻¹ • w) hscaled
    simpa only [smul_smul,inv_mul_cancel₀ Real.pi_ne_zero,one_smul] using h
  simpa only [coordinates_chart] using congrArg (coordinates c) hchart

theorem physicalSection_injective_closedBall (c : Core) (m : Plane) :
    ∃ r > 0, InjOn (physicalSection c) (Metric.closedBall m r) := by
  obtain ⟨V,hV,hinj⟩ := physicalSection_injective_nhds c m
  obtain ⟨δ,hδ,hball⟩ := Metric.mem_nhds_iff.mp hV
  refine ⟨δ/2,by linarith,hinj.mono ?_⟩
  intro u hu
  apply hball
  simp only [Metric.mem_closedBall] at hu
  simp only [Metric.mem_ball]
  linarith

end KAM
end ABCFlow

