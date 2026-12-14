/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ActualAreaNormalForm

/-! Actual analytic Taylor remainder after the identified cubic normal form.
The bound is local and existential; no numerical radius or constant is claimed. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.NormalForm
open Filter Asymptotics ComplexRealTaylor
open scoped Topology

theorem analytic_taylor_remainder {f : ℂ → ℂ} (ha : AnalyticAt ℝ f 0) (n : ℕ) :
    (fun w => f w-∑ k∈Finset.range n, term f 0 k w) =O[𝓝 (0 : ℂ)]
      (fun w => ‖w‖^n) := by
  obtain ⟨p,hp⟩ := ha
  have hs (w : ℂ) : p.partialSum n w=∑ k∈Finset.range n, term f 0 k w := by
    unfold FormalMultilinearSeries.partialSum
    apply Finset.sum_congr rfl
    intro k _
    exact (term_eq_series hp k w).symm
  simpa only [zero_add,hs] using hp.isBigO_sub_partialSum_pow n

theorem actual_cubic_remainder {K : ℂ → ℂ} {z : ℂ} {γ : ℝ}
    (ha : AnalyticAt ℝ K 0) (h0 : K 0=0) (h1 : ∀ w, fderiv ℝ K 0 w=z*w)
    (h2 : ∀ w, term K 0 2 w=0)
    (h3 : ∀ w, term K 0 3 w=Complex.I*z*(γ : ℂ)*w^2*star w) :
    (fun w => K w-(z*w+Complex.I*z*(γ : ℂ)*w^2*star w)) =O[𝓝 (0 : ℂ)]
      (fun w => ‖w‖^4) := by
  have hzero (w : ℂ) : term K 0 0 w=0 := by
    simp [term,iteratedFDeriv_zero_apply,h0]
  have hone (w : ℂ) : term K 0 1 w=z*w := by
    simp [term,iteratedFDeriv_one_apply,h1]
  simpa only [Finset.sum_range_succ,Finset.sum_range_zero,zero_add,hzero,hone,h2,h3,
    add_zero] using analytic_taylor_remainder ha 4

theorem actual_cubic_remainder_bound {K : ℂ → ℂ} {z : ℂ} {γ : ℝ}
    (ha : AnalyticAt ℝ K 0) (h0 : K 0=0) (h1 : ∀ w, fderiv ℝ K 0 w=z*w)
    (h2 : ∀ w, term K 0 2 w=0)
    (h3 : ∀ w, term K 0 3 w=Complex.I*z*(γ : ℂ)*w^2*star w) :
    ∃ C>0, ∃ r>0, ∀ w : ℂ, ‖w‖<r →
      ‖K w-(z*w+Complex.I*z*(γ : ℂ)*w^2*star w)‖≤C*‖w‖^4 := by
  obtain ⟨C,hC,hB⟩ := (actual_cubic_remainder ha h0 h1 h2 h3).exists_pos
  have hn : ∀ᶠ w in 𝓝 (0 : ℂ),
      ‖K w-(z*w+Complex.I*z*(γ : ℂ)*w^2*star w)‖≤C*‖w‖^4 := by
    simpa only [Real.norm_eq_abs,abs_pow,abs_norm] using hB.bound
  obtain ⟨r,hr,hball⟩ := Metric.mem_nhds_iff.mp hn
  refine ⟨C,hC,r,hr,?_⟩
  intro w hw
  exact hball (by simpa only [Metric.mem_ball,dist_zero_right] using hw)

end ABCFlow.NormalForm

