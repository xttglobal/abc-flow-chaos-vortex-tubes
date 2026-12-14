/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Normed.Operator.Basic
import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Topology.MetricSpace.UniformConvergence

/-! A contraction family of linear averaging functionals converges on every
observable once it converges on a set with dense linear span. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology
namespace ABCFlow
variable {ι E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

def averagingSubmodule (A : ι → E →L[ℂ] F) (M : E →L[ℂ] F) (l : Filter ι) :
    Submodule ℂ E where
  carrier := {x | Tendsto (fun i => A i x) l (𝓝 (M x))}
  zero_mem' := by simp only [mem_setOf_eq,map_zero]; exact tendsto_const_nhds
  add_mem' := by
    intro x y hx hy
    simpa only [mem_setOf_eq,map_add] using hx.add hy
  smul_mem' := by
    intro c x hx
    simpa only [mem_setOf_eq,map_smul] using hx.const_smul c

theorem averagingSubmodule_closed (A : ι → E →L[ℂ] F) (M : E →L[ℂ] F) (l : Filter ι)
    (hA : ∀ i, LipschitzWith 1 (A i)) : IsClosed (averagingSubmodule A M l : Set E) := by
  exact (LipschitzWith.uniformEquicontinuous (fun i x => A i x) 1 hA).equicontinuous
    |>.isClosed_setOf_tendsto M.continuous

theorem tendsto_linear_averages_of_dense_span
    (A : ι → E →L[ℂ] F) (M : E →L[ℂ] F) (l : Filter ι)
    (hA : ∀ i, LipschitzWith 1 (A i)) (S : Set E)
    (hS : (Submodule.span ℂ S).topologicalClosure=⊤)
    (hgen : ∀ x ∈ S, Tendsto (fun i => A i x) l (𝓝 (M x))) (x : E) :
    Tendsto (fun i => A i x) l (𝓝 (M x)) := by
  have hspan : Submodule.span ℂ S ≤ averagingSubmodule A M l :=
    Submodule.span_le.mpr hgen
  have htop : (⊤ : Submodule ℂ E) ≤ averagingSubmodule A M l := by
    rw [← hS]
    exact (Submodule.span ℂ S).topologicalClosure_minimal hspan
      (averagingSubmodule_closed A M l hA)
  exact htop (show x ∈ (⊤ : Submodule ℂ E) from trivial)

end ABCFlow

