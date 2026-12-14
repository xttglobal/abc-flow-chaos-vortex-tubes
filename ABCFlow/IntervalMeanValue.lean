/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.SourceGrid
import Mathlib.Analysis.Calculus.Deriv.MeanValue

/-!
Rational interval mean-value enclosures on a convex source domain. The
derivative is only required within that domain, so closed source cells
and their faces are included.
-/

set_option autoImplicit false

namespace ABCFlow

open Set

theorem plane_linear_apply_eq_sum (L : Plane →L[ℝ] ℝ) (v : Plane) :
    L v = ∑ j : Fin 2, L (HSet.coordinateDirection j) * v j := by
  have hv : v = v 0 • HSet.coordinateDirection 0 + v 1 • HSet.coordinateDirection 1 := by
    ext j
    fin_cases j <;> simp [HSet.coordinateDirection]
  rw [hv, map_add, map_smul, map_smul]
  simp [Fin.sum_univ_two, HSet.coordinateDirection, mul_comm]

namespace RationalInterval

theorem scalar_meanValue_mem {s : Set ℝ} (hs : Convex ℝ s)
    {f f' : ℝ → ℝ} (hf : ∀ x ∈ s, HasDerivWithinAt f (f' x) s x)
    {c v : ℝ} (hc : c ∈ s) (hv : v ∈ s)
    {C J V : RationalInterval} (hC : f c ∈ C) (hJ : ∀ x ∈ s, f' x ∈ J)
    (hV : v - c ∈ V) : f v ∈ C.add (J.mul V) := by
  let g := (AffineMap.lineMap c v : ℝ → ℝ)
  have hg : MapsTo g (Icc 0 1) s := hs.mapsTo_lineMap hc hv
  have hd : ∀ t ∈ Icc (0 : ℝ) 1,
      HasDerivWithinAt (f ∘ g) (f' (g t) * (v - c)) (Icc 0 1) t := by
    intro t ht
    exact (hf (g t) (hg ht)).comp t AffineMap.hasDerivWithinAt_lineMap hg
  have hcont : ContinuousOn (f ∘ g) (Icc (0 : ℝ) 1) :=
    fun t ht => (hd t ht).continuousWithinAt
  obtain ⟨t, ht, he⟩ := exists_hasDerivAt_eq_slope (f ∘ g)
    (fun t => f' (g t) * (v - c)) (by norm_num : (0 : ℝ) < 1) hcont
      (fun t ht => (hd t (Ioo_subset_Icc_self ht)).hasDerivAt (Icc_mem_nhds ht.1 ht.2))
  have he' : f' (g t) * (v - c) = f v - f c := by simpa [g] using he
  have hh := add_mem hC (mul_mem (hJ (g t) (hg (Ioo_subset_Icc_self ht))) hV)
  rw [he'] at hh
  simpa only [add_sub_cancel] using hh

def meanValue (centerValue : RationalInterval) (derivative offset : Fin 2 → RationalInterval) :
    RationalInterval := centerValue.add (sum Finset.univ fun j => (derivative j).mul (offset j))

/-- Each scalar coordinate may have a different mean-value point. No
vector-valued mean-value equality is assumed. -/
theorem meanValue_mem {s : Set Plane} (hs : Convex ℝ s)
    {f : Plane → ℝ} {f' : Plane → Plane →L[ℝ] ℝ}
    (hf : ∀ x ∈ s, HasFDerivWithinAt f (f' x) s x)
    {c v : Plane} (hc : c ∈ s) (hv : v ∈ s)
    {C : RationalInterval} {J V : Fin 2 → RationalInterval}
    (hC : f c ∈ C) (hJ : ∀ x ∈ s, ∀ j, f' x (HSet.coordinateDirection j) ∈ J j)
    (hV : ∀ j, v j - c j ∈ V j) : f v ∈ meanValue C J V := by
  let g := (AffineMap.lineMap c v : ℝ → Plane)
  have hg : MapsTo g (Icc 0 1) s := hs.mapsTo_lineMap hc hv
  have hd : ∀ t ∈ Icc (0 : ℝ) 1,
      HasDerivWithinAt (f ∘ g) (f' (g t) (v - c)) (Icc 0 1) t := by
    intro t ht
    simpa using (hf (g t) (hg ht)).comp_hasDerivWithinAt t
      AffineMap.hasDerivWithinAt_lineMap hg
  have hcont : ContinuousOn (f ∘ g) (Icc (0 : ℝ) 1) :=
    fun t ht => (hd t ht).continuousWithinAt
  obtain ⟨t, ht, he⟩ := exists_hasDerivAt_eq_slope (f ∘ g)
    (fun t => f' (g t) (v - c)) (by norm_num : (0 : ℝ) < 1) hcont
      (fun t ht => (hd t (Ioo_subset_Icc_self ht)).hasDerivAt (Icc_mem_nhds ht.1 ht.2))
  have hsum : f' (g t) (v - c) ∈ sum Finset.univ (fun j => (J j).mul (V j)) := by
    rw [plane_linear_apply_eq_sum]
    exact sum_mem _ _ _ (fun j _ => mul_mem (hJ (g t) (hg (Ioo_subset_Icc_self ht)) j) (hV j))
  have he' : f' (g t) (v - c) = f v - f c := by
    simpa [g] using he
  have hh := add_mem hC hsum
  rw [he'] at hh
  simpa only [meanValue, add_sub_cancel] using! hh

end RationalInterval

namespace SourceGrid

theorem cell_convex (n : Fin 2 → ℕ) (k : Index n) : Convex ℝ (cell n k) := by
  intro x hx y hy a b ha hb hab j
  exact (convex_Icc ((interval (n j) (k j)).lo : ℝ)
    ((interval (n j) (k j)).hi : ℝ)) (hx j) (hy j) ha hb hab

theorem center_mem_cell {n : Fin 2 → ℕ} (k : Index n) :
    (fun j => (parameterCenter n k j : ℝ)) ∈ cell n k := by
  intro j
  have hr : (0 : ℚ) ≤ radius (n j) := by unfold radius; positivity
  change ((center (n j) (k j) - radius (n j) : ℚ) : ℝ) ≤ (center (n j) (k j) : ℝ) ∧
    (center (n j) (k j) : ℝ) ≤ ((center (n j) (k j) + radius (n j) : ℚ) : ℝ)
  exact_mod_cast (show center (n j) (k j) - radius (n j) ≤ center (n j) (k j) ∧
    center (n j) (k j) ≤ center (n j) (k j) + radius (n j) from ⟨by linarith, by linarith⟩)

theorem left_index_of_mem {n : ℕ} (hn : 0 < n) {k : Fin n}
    (hx : (-1 : ℝ) ∈ interval n k) : k.val = 0 := by
  have hh := (mem_iff hn k (-1)).mp hx
  norm_num at hh
  exact_mod_cast hh.1

theorem right_index_of_mem {n : ℕ} (hn : 0 < n) {k : Fin n}
    (hx : (1 : ℝ) ∈ interval n k) : k.val + 1 = n := by
  have hh := (mem_iff hn k 1).mp hx
  norm_num at hh
  have hle : n ≤ k.val + 1 := by exact_mod_cast hh
  omega

end SourceGrid
end ABCFlow
