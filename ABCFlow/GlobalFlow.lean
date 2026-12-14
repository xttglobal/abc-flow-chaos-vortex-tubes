/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.ODE.ExistUnique
import Mathlib.Dynamics.Flow

/-!
# Complete flows of bounded Lipschitz vector fields

Picard–Lindelöf gives solutions on every bounded interval because the speed
bound is global. Uniqueness makes these solutions compatible. This file glues
them without postulating a complete flow.
-/

open Set Metric Filter
open scoped Topology NNReal

namespace ABCFlow

structure BoundedLipschitzField (E : Type*) [NormedAddCommGroup E] where
  toFun : E → E
  K : ℝ≥0
  L : ℝ≥0
  lipschitz : LipschitzWith K toFun
  norm_le : ∀ x, ‖toFun x‖ ≤ L

namespace BoundedLipschitzField

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

instance : CoeFun (BoundedLipschitzField E) (fun _ => E → E) := ⟨toFun⟩

variable (v : BoundedLipschitzField E)

omit [NormedSpace ℝ E] [CompleteSpace E] in
theorem picard (x : E) (R r : ℝ≥0) :
    IsPicardLindelof (fun _ => v) (⟨0, by simp⟩ : Icc (-(R : ℝ)) R)
      x (r + v.L * R) r v.L v.K where
  lipschitzOnWith := fun _ _ => v.lipschitz.lipschitzOnWith
  continuousOn := fun _ _ => continuousOn_const
  norm_le := fun _ _ y _ => v.norm_le y
  mul_max_le := by simp

theorem exists_segment (x : E) (R : ℝ≥0) :
    ∃ f : ℝ → E, f 0 = x ∧ ∀ t ∈ Icc (-(R : ℝ)) R,
      HasDerivWithinAt f (v (f t)) (Icc (-(R : ℝ)) R) t := by
  exact (v.picard x R 0).exists_eq_forall_mem_Icc_hasDerivWithinAt₀

noncomputable def segment (x : E) (R : ℝ≥0) : ℝ → E :=
  (v.exists_segment x R).choose

@[simp] theorem segment_zero (x : E) (R : ℝ≥0) : v.segment x R 0 = x :=
  (v.exists_segment x R).choose_spec.1

theorem segment_hasDerivAt (x : E) (R : ℝ≥0) {t : ℝ} (ht : |t| < R) :
    HasDerivAt (v.segment x R) (v (v.segment x R t)) t :=
  ((v.exists_segment x R).choose_spec.2 t
    (Ioo_subset_Icc_self (abs_lt.mp ht))).hasDerivAt
      (Icc_mem_nhds (abs_lt.mp ht).1 (abs_lt.mp ht).2)

omit [CompleteSpace E] in
theorem unique_on {f g : ℝ → E} {R : ℝ} (hR : 0 < R)
    (hf : ∀ t ∈ Ioo (-R) R, HasDerivAt f (v (f t)) t)
    (hg : ∀ t ∈ Ioo (-R) R, HasDerivAt g (v (g t)) t)
    (h0 : f 0 = g 0) : EqOn f g (Ioo (-R) R) := by
  apply ODE_solution_unique_of_mem_Ioo
    (v := fun _ => v) (s := fun _ => univ)
    (fun _ _ => v.lipschitz.lipschitzOnWith) (show 0 ∈ Ioo (-R) R by constructor <;> linarith)
    (fun t ht => ⟨hf t ht, mem_univ _⟩)
    (fun t ht => ⟨hg t ht, mem_univ _⟩) h0

theorem segment_eq (x : E) (R S : ℝ≥0) {t : ℝ}
    (hR : |t| < R) (hS : |t| < S) : v.segment x R t = v.segment x S t := by
  have ht : |t| < min (R : ℝ) S := lt_min hR hS
  have hpos : 0 < min (R : ℝ) S := lt_of_le_of_lt (abs_nonneg t) ht
  exact v.unique_on hpos
    (fun u hu => v.segment_hasDerivAt x R
      ((abs_lt.mpr hu).trans_le (min_le_left _ _)))
    (fun u hu => v.segment_hasDerivAt x S
      ((abs_lt.mpr hu).trans_le (min_le_right _ _)))
    (by simp) (abs_lt.mp ht)

/-- A globally defined solution, obtained from compatible bounded-time solutions. -/
noncomputable def trajectory (x : E) (t : ℝ) : E :=
  v.segment x ⟨|t| + 1, by positivity⟩ t

theorem trajectory_eq_segment (x : E) (R : ℝ≥0) {t : ℝ} (ht : |t| < R) :
    v.trajectory x t = v.segment x R t :=
  v.segment_eq x _ R (show |t| < |t| + 1 from lt_add_one _) ht

@[simp] theorem trajectory_zero (x : E) : v.trajectory x 0 = x := by
  simp [trajectory]

theorem trajectory_hasDerivAt (x : E) (t : ℝ) :
    HasDerivAt (v.trajectory x) (v (v.trajectory x t)) t := by
  let R : ℝ≥0 := ⟨|t| + 1, by positivity⟩
  have ht : |t| < R := show |t| < |t| + 1 from lt_add_one _
  rw [v.trajectory_eq_segment x R ht]
  apply (v.segment_hasDerivAt x R ht).congr_of_eventuallyEq
  filter_upwards [Ioo_mem_nhds (abs_lt.mp ht).1 (abs_lt.mp ht).2] with u hu
  exact v.trajectory_eq_segment x R (abs_lt.mpr hu)

omit [CompleteSpace E] in
theorem trajectory_unique {f g : ℝ → E}
    (hf : ∀ t, HasDerivAt f (v (f t)) t)
    (hg : ∀ t, HasDerivAt g (v (g t)) t)
    (h0 : f 0 = g 0) : f = g :=
  ODE_solution_unique_univ (v := fun _ => v) (s := fun _ => univ)
    (fun _ => v.lipschitz.lipschitzOnWith)
    (fun t => ⟨hf t, mem_univ _⟩) (fun t => ⟨hg t, mem_univ _⟩) h0

theorem trajectory_add (x : E) (s t : ℝ) :
    v.trajectory x (s + t) = v.trajectory (v.trajectory x s) t := by
  have heq : (fun t => v.trajectory x (s + t)) = v.trajectory (v.trajectory x s) := by
    apply v.trajectory_unique
    · intro u
      simpa [Function.comp_def] using! (v.trajectory_hasDerivAt x (s + u)).scomp u
        ((hasDerivAt_id u).const_add s)
    · exact v.trajectory_hasDerivAt _
    · simp
  exact congrFun heq t

theorem trajectory_continuous : Continuous (fun p : E × ℝ => v.trajectory p.1 p.2) := by
  rw [continuous_iff_continuousAt]
  intro p
  let R : ℝ≥0 := ⟨|p.2| + 1, by positivity⟩
  have ht : |p.2| < R := show |p.2| < |p.2| + 1 from lt_add_one _
  have hR : 0 < (R : ℝ) := lt_of_le_of_lt (abs_nonneg _) ht
  obtain ⟨f, hf, hc⟩ :=
    (v.picard p.1 R 1).exists_forall_mem_closedBall_eq_hasDerivWithinAt_continuousOn
  have hc' : ContinuousAt f p := hc.continuousAt
    (prod_mem_nhds (closedBall_mem_nhds p.1 (by norm_num))
      (Icc_mem_nhds (abs_lt.mp ht).1 (abs_lt.mp ht).2))
  apply hc'.congr_of_eventuallyEq
  filter_upwards [prod_mem_nhds (closedBall_mem_nhds p.1 (by norm_num : (0 : ℝ) < 1))
    (Ioo_mem_nhds (abs_lt.mp ht).1 (abs_lt.mp ht).2)] with q hq
  have heq : EqOn (fun t => f (q.1, t)) (v.trajectory q.1) (Ioo (-(R : ℝ)) R) :=
    v.unique_on hR
      (fun t ht' => ((hf q.1 hq.1).2 t (Ioo_subset_Icc_self ht')).hasDerivAt
        (Icc_mem_nhds ht'.1 ht'.2))
      (fun t _ => v.trajectory_hasDerivAt q.1 t)
      (by simpa using (hf q.1 hq.1).1)
  exact (heq hq.2).symm

/-- The complete continuous flow, in the original (unscaled) time variable. -/
noncomputable def flow : Flow ℝ E where
  toFun t x := v.trajectory x t
  cont' := v.trajectory_continuous.comp continuous_swap
  map_add' s t x := by rw [add_comm]; exact v.trajectory_add x t s
  map_zero' := v.trajectory_zero

@[simp] theorem flow_apply (t : ℝ) (x : E) : v.flow t x = v.trajectory x t := rfl

theorem trajectory_time_lipschitz (x : E) : LipschitzWith v.L (v.trajectory x) := by
  apply lipschitzWith_of_nnnorm_deriv_le
    (fun t => (v.trajectory_hasDerivAt x t).differentiableAt)
  intro t
  rw [(v.trajectory_hasDerivAt x t).deriv]
  exact v.norm_le _

end BoundedLipschitzField
end ABCFlow
