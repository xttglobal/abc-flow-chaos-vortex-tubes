/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMFluxDensityBounds
import ABCFlow.KAMFluxTensorFormulas

/-! Finite uniform interval evaluation of the actual flux D, inverse linear
map U, Hessian and cubic. The same true core supplies every coefficient.
The proved positive flux floor is intersected with its computed density box;
no interval-width acceptance or higher-flow numerical certificate is claimed. -/
set_option autoImplicit false

namespace ABCFlow.KAM.FluxJetBounds
open RationalInterval

abbrev PlaneBox := Fin 2 → RationalInterval
def Mem (v : Plane) (B : PlaneBox) : Prop := ∀ j, v j ∈ B j

def densityFloor : Core → ℚ | .i => 1/2 | .ii => 1/3
def densityBox (n : ℕ) (c : Core) : RationalInterval :=
  ⟨max (densityFloor c) (FluxDensityBounds.boxes n c 0).lo,
    (FluxDensityBounds.boxes n c 0).hi⟩

theorem densityBox_pos (n : ℕ) (c : Core) : 0 < (densityBox n c).lo := by
  have hp : 0 < densityFloor c := by cases c <;> norm_num [densityFloor]
  exact hp.trans_le (le_max_left _ _)

theorem densityBox_mem (n : ℕ) (c : Core) {m : Plane} (hm : m ∈ recordedFixedBox c) :
    density c m ∈ densityBox n c := by
  have h := FluxDensityBounds.boxes_mem n c hm 0
  change density c m ∈ FluxDensityBounds.boxes n c 0 at h
  have hf : (densityFloor c : ℝ) ≤ density c m := by
    have hx := recordedFixedBox_subset_fluxBox c hm
    cases c
    · simpa [densityFloor] using (density_i_lower hx).le
    · simpa [densityFloor] using (density_ii_lower hx).le
  change ((max (densityFloor c) (FluxDensityBounds.boxes n c 0).lo : ℚ) : ℝ) ≤ density c m ∧
    density c m ≤ ((FluxDensityBounds.boxes n c 0).hi : ℝ)
  rw [Rat.cast_max]
  exact ⟨max_le hf h.1,h.2⟩

def firstBox (n : ℕ) (c : Core) (V : PlaneBox) : PlaneBox :=
  ![(densityBox n c).mul (V 0),V 1]
def inverseBox (n : ℕ) (c : Core) (V : PlaneBox) : PlaneBox :=
  ![(V 0).mul (densityBox n c).positiveReciprocal,V 1]
def secondBox (n : ℕ) (c : Core) (U V : PlaneBox) : PlaneBox :=
  let G := FluxDensityBounds.boxes n c
  ![(((G 1).mul (U 0)).mul (V 0)).add
    ((G 2).mul (((U 0).mul (V 1)).add ((U 1).mul (V 0)))),point 0]
def thirdBox (n : ℕ) (c : Core) (W U V : PlaneBox) : PlaneBox :=
  let G := FluxDensityBounds.boxes n c
  ![(((((G 3).mul (W 0)).mul (U 0)).mul (V 0)).add
    ((G 4).mul (((((W 0).mul (U 0)).mul (V 1)).add
      (((W 0).mul (U 1)).mul (V 0))).add (((W 1).mul (U 0)).mul (V 0))))).add
    ((G 5).mul (((((W 0).mul (U 1)).mul (V 1)).add
      (((W 1).mul (U 0)).mul (V 1))).add (((W 1).mul (U 1)).mul (V 0)))),point 0]

theorem firstBox_mem (n : ℕ) (c : Core) {m v : Plane} (hm : m ∈ recordedFixedBox c)
    {V : PlaneBox} (hv : Mem v V) :
    Mem (fderiv ℝ (straighten c (m 0)) m v) (firstBox n c V) := by
  rw [straighten_core_fderiv]
  intro j
  fin_cases j
  · exact mul_mem (densityBox_mem n c hm) (hv 0)
  · exact hv 1

theorem inverseBox_mem (n : ℕ) (c : Core) {m v : Plane} (hm : m ∈ recordedFixedBox c)
    {V : PlaneBox} (hv : Mem v V) : Mem (coreFluxInverse c m v) (inverseBox n c V) := by
  rw [coreFluxInverse_apply]
  intro j
  fin_cases j
  · change v 0 / density c m ∈ (V 0).mul (densityBox n c).positiveReciprocal
    simpa only [mul_one_div] using mul_mem (hv 0)
      (positiveReciprocal_mem (densityBox_pos n c) (densityBox_mem n c hm))
  · exact hv 1

theorem secondBox_mem (n : ℕ) (c : Core) {m u v : Plane} (hm : m ∈ recordedFixedBox c)
    {U V : PlaneBox} (hu : Mem u U) (hv : Mem v V) :
    Mem (LocalJet.second (straighten c (m 0)) m u v) (secondBox n c U V) := by
  rw [straighten_second_formula]
  intro j
  fin_cases j
  · exact add_mem (mul_mem (mul_mem (FluxDensityBounds.boxes_mem n c hm 1) (hu 0)) (hv 0))
      (mul_mem (FluxDensityBounds.boxes_mem n c hm 2)
        (add_mem (mul_mem (hu 0) (hv 1)) (mul_mem (hu 1) (hv 0))))
  · change (0 : ℝ) ∈ point 0
    simpa using mem_point 0

theorem thirdBox_mem (n : ℕ) (c : Core) {m w u v : Plane} (hm : m ∈ recordedFixedBox c)
    {W U V : PlaneBox} (hw : Mem w W) (hu : Mem u U) (hv : Mem v V) :
    Mem (LocalJet.third (straighten c (m 0)) m w u v) (thirdBox n c W U V) := by
  rw [straighten_third_formula]
  intro j
  fin_cases j
  · exact add_mem
      (add_mem
        (mul_mem (mul_mem (mul_mem (FluxDensityBounds.boxes_mem n c hm 3) (hw 0)) (hu 0)) (hv 0))
        (mul_mem (FluxDensityBounds.boxes_mem n c hm 4)
          (add_mem (add_mem (mul_mem (mul_mem (hw 0) (hu 0)) (hv 1))
            (mul_mem (mul_mem (hw 0) (hu 1)) (hv 0)))
            (mul_mem (mul_mem (hw 1) (hu 0)) (hv 0)))))
      (mul_mem (FluxDensityBounds.boxes_mem n c hm 5)
        (add_mem (add_mem (mul_mem (mul_mem (hw 0) (hu 1)) (hv 1))
          (mul_mem (mul_mem (hw 1) (hu 0)) (hv 1)))
          (mul_mem (mul_mem (hw 1) (hu 1)) (hv 0))))
  · change (0 : ℝ) ∈ point 0
    simpa using mem_point 0

end ABCFlow.KAM.FluxJetBounds

