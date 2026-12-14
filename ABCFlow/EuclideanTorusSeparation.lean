/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.EuclideanSeparation

/-! The printed separation in the flat Euclidean torus metric.
The default product metric on the existing Torus is a sup metric. Here the
Euclidean distance is defined explicitly by the L2 norm of the three circle
distances. The nearest lattice representative in each coordinate connects
it to the all-translates covering-space estimate. -/

set_option autoImplicit false
namespace ABCFlow
open Set

noncomputable def torusEuclideanDistance (x y : Torus) : ℝ :=
  Real.sqrt (∑ l : Fin 3, dist (x l) (y l)^2)

namespace EuclideanSeparation

theorem cube_nonzero_lattice_separation (x y : Space)
    (hx : x ∈ Icc (0 : Space) 4) (hy : y ∈ Icc (0 : Space) 4)
    (k : Fin 3 → ℤ) (hk : k ≠ 0) :
    epsilon^2 ≤ ∑ l : Fin 3, (x l - y l + deck k l)^2 := by
  obtain ⟨l, hl⟩ : ∃ l, k l ≠ 0 := by
    by_contra h
    push Not at h
    exact hk (funext h)
  have hi : (1 : ℝ) ≤ |(k l : ℝ)| := by exact_mod_cast Int.one_le_abs hl
  have hd : |x l - y l| ≤ 4 := by
    have hx0 := hx.1 l
    have hx1 := hx.2 l
    have hy0 := hy.1 l
    have hy1 := hy.2 l
    change 0 ≤ x l at hx0
    change x l ≤ 4 at hx1
    change 0 ≤ y l at hy0
    change y l ≤ 4 at hy1
    rw [abs_le]
    constructor <;> linarith
  have hklarge : 2 * Real.pi ≤ |deck k l| := by
    rw [deck, abs_mul, abs_of_pos (by positivity : 0 < 2 * Real.pi)]
    nlinarith [Real.pi_pos]
  have habs : 2 ≤ |x l - y l + deck k l| := by
    have hh := abs_sub (x l - y l + deck k l) (x l - y l)
    have he : x l - y l + deck k l - (x l - y l) = deck k l := by ring
    rw [he] at hh
    linarith [Real.pi_gt_three]
  have hsq : (2 : ℝ)^2 ≤ (x l - y l + deck k l)^2 := by
    nlinarith [sq_abs (x l - y l + deck k l)]
  have hsum : (x l - y l + deck k l)^2 ≤
      ∑ m : Fin 3, (x m - y m + deck k m)^2 :=
    Finset.single_le_sum (fun m _ => sq_nonneg (x m - y m + deck k m)) (Finset.mem_univ l)
  have heps : epsilon^2 ≤ (2 : ℝ)^2 := by norm_num [epsilon]
  exact heps.trans (hsq.trans hsum)

theorem reduced_lattice_separation_of_lt {i j : Fin 8} (hij : i < j) {u v : Plane}
    (hu : u ∈ HSet.square) (hv : v ∈ HSet.square) (k : Fin 3 → ℤ) :
    epsilon^2 ≤ ∑ l : Fin 3,
      (Disjointness.reducedChart i u l - Disjointness.reducedChart j v l + deck k l)^2 := by
  by_cases hk : k = 0
  · subst k
    have h := reduced_horizontal_separation hij hu hv
    simp only [deck, Pi.zero_apply, Int.cast_zero, zero_mul, add_zero,
      Fin.sum_univ_three]
    exact h.trans (le_add_of_nonneg_right (sq_nonneg _))
  · exact cube_nonzero_lattice_separation _ _
      (Disjointness.reducedChart_mem_cube i hu) (Disjointness.reducedChart_mem_cube j hv) k hk

theorem reduced_lattice_separation {i j : Fin 8} (hij : i ≠ j) {u v : Plane}
    (hu : u ∈ HSet.square) (hv : v ∈ HSet.square) (k : Fin 3 → ℤ) :
    epsilon^2 ≤ ∑ l : Fin 3,
      (Disjointness.reducedChart i u l - Disjointness.reducedChart j v l + deck k l)^2 := by
  rcases lt_or_gt_of_ne hij with h | h
  · exact reduced_lattice_separation_of_lt h hu hv k
  · calc
      _ ≤ ∑ l : Fin 3, (Disjointness.reducedChart j v l -
          Disjointness.reducedChart i u l + deck (-k) l)^2 :=
        reduced_lattice_separation_of_lt h hv hu (-k)
      _ = _ := by
        apply Finset.sum_congr rfl
        intro l _
        simp only [deck, Pi.neg_apply, Int.cast_neg]
        ring

theorem circle_distance_formula (x y : ℝ) :
    dist (x : AddCircle (2 * Real.pi)) (y : AddCircle (2 * Real.pi)) =
      |x - y + ((-round ((2 * Real.pi)⁻¹ * (x-y)) : ℤ) : ℝ) * (2 * Real.pi)| := by
  rw [dist_eq_norm, ← AddCircle.coe_sub, AddCircle.norm_eq]
  simp only [Int.cast_neg]
  congr 1
  ring

/-- The coordinatewise nearest lattice translate realizes the displayed
Euclidean torus-distance formula. This does not use the product sup metric. -/
theorem torusEuclideanDistance_project_sq (x y : Space) :
    torusEuclideanDistance (project x) (project y)^2 =
      ∑ l : Fin 3, (x l - y l +
        deck (fun m => -round ((2 * Real.pi)⁻¹ * (x m-y m))) l)^2 := by
  rw [torusEuclideanDistance, Real.sq_sqrt (Finset.sum_nonneg (fun _ _ => sq_nonneg _))]
  apply Finset.sum_congr rfl
  intro l _
  rw [show dist (project x l) (project y l) = _ from circle_distance_formula (x l) (y l)]
  simp only [sq_abs, deck]

end EuclideanSeparation

/-- Literal retained 3.3003e-6 Euclidean separation, over every point of
both closed h-sets and every pair of distinct rectangles on the torus. -/
theorem rectangles_euclidean_separation {i j : Fin 8} (hij : i ≠ j)
    {x y : Torus} (hx : x ∈ (Geometry.rectangles i).carrier)
    (hy : y ∈ (Geometry.rectangles j).carrier) :
    (33003 : ℝ) / 10000000000 ≤ torusEuclideanDistance x y := by
  obtain ⟨u, hu, rfl⟩ := hx
  obtain ⟨v, hv, rfl⟩ := hy
  change EuclideanSeparation.epsilon ≤
    torusEuclideanDistance (project ((Geometry.rectangles i).chart u))
      (project ((Geometry.rectangles j).chart v))
  rw [← Disjointness.project_reducedChart i u, ← Disjointness.project_reducedChart j v]
  have h := EuclideanSeparation.reduced_lattice_separation hij hu hv
    (fun l => -round ((2*Real.pi)⁻¹ *
      (Disjointness.reducedChart i u l - Disjointness.reducedChart j v l)))
  rw [← EuclideanSeparation.torusEuclideanDistance_project_sq] at h
  have hd : 0 ≤ torusEuclideanDistance (project (Disjointness.reducedChart i u))
      (project (Disjointness.reducedChart j v)) := Real.sqrt_nonneg _
  nlinarith [EuclideanSeparation.epsilon_pos]

end ABCFlow

