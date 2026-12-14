/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Topology.Algebra.ContinuousMonoidHom
import ABCFlow.GenericSuspensionInvariance

/-! A continuous local intertwining at every point intertwines real flows
for all times, by the clopen set of times where the identity holds. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology
namespace ABCFlow

theorem flow_conjugacy_of_local {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [T2Space Y] (F : Flow ℝ X) (G : Flow ℝ Y) (f : X → Y) (hf : Continuous f)
    (hlocal : ∀ x, ∀ᶠ t : ℝ in 𝓝 0, f (F t x)=G t (f x)) (t : ℝ) (x : X) :
    f (F t x)=G t (f x) := by
  let A : Set ℝ := {s | f (F s x)=G s (f x)}
  have hclosed : IsClosed A := isClosed_eq
    (hf.comp (F.continuous continuous_id continuous_const))
    (G.continuous continuous_id continuous_const)
  have hopen : IsOpen A := by
    apply isOpen_iff_mem_nhds.mpr
    intro s hs
    have hsub0 : Tendsto (fun u : ℝ => u-s) (𝓝 s) (𝓝 (s-s)) :=
      continuous_id.continuousAt.sub continuousAt_const
    have hsub : Tendsto (fun u : ℝ => u-s) (𝓝 s) (𝓝 (0 : ℝ)) := by
      simpa only [sub_self] using hsub0
    filter_upwards [hsub.eventually (hlocal (F s x))] with u hu
    change f (F s x)=G s (f x) at hs
    change f (F u x)=G u (f x)
    simpa only [hs,← Flow.map_add,sub_add_cancel] using hu
  have hnonempty : A.Nonempty := ⟨0,by simp only [A,mem_setOf_eq,Flow.map_zero_apply]⟩
  have hA : A=univ := (show IsClopen A from ⟨hclosed,hopen⟩).eq_univ hnonempty
  exact (show t ∈ A from hA.symm ▸ mem_univ t)

end ABCFlow

