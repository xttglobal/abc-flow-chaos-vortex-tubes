/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMSharedNumeratorCore

/-! Semantic flux bounds for one shared context. All six coefficients belong
to the same core point; compactness is supplied by explicit interval inclusion.
No concrete numerical inclusion or raw return jet is assumed proved here. -/
set_option autoImplicit false
namespace ABCFlow.KAM.SharedNumeratorCore
open RationalInterval FluxJetBounds
variable {c : Core} {m : Plane} {G : Fin 6 → RationalInterval}

theorem flux_mem_of_included (n : ℕ) (hm : m ∈ recordedFixedBox c)
    (hG : ∀ j, (FluxDensityBounds.boxes n c j).Included (G j)) (j : Fin 6) :
    FluxDensityBounds.values c m j ∈ G j :=
  mem_of_included (hG j) (FluxDensityBounds.boxes_mem n c hm j)

theorem context_rho_pos (c : Core) (G : Fin 6 → RationalInterval) :
    0 < (mkContext c G).rho.lo := by
  have hp : 0 < densityFloor c := by cases c <;> norm_num [densityFloor]
  exact hp.trans_le (le_max_left _ _)

theorem context_rho_mem (hm : m ∈ recordedFixedBox c)
    (hG : ∀ j, FluxDensityBounds.values c m j ∈ G j) :
    density c m ∈ (mkContext c G).rho := by
  have h := hG 0
  change density c m ∈ G 0 at h
  have hf : (densityFloor c : ℝ) ≤ density c m := by
    have hx := recordedFixedBox_subset_fluxBox c hm
    cases c
    · simpa [densityFloor] using (density_i_lower hx).le
    · simpa [densityFloor] using (density_ii_lower hx).le
  change ((max (densityFloor c) (G 0).lo : ℚ) : ℝ) ≤ density c m ∧
    density c m ≤ ((G 0).hi : ℝ)
  rw [Rat.cast_max]
  exact ⟨max_le hf h.1, h.2⟩

theorem context_r_mem (hm : m ∈ recordedFixedBox c)
    (hG : ∀ j, FluxDensityBounds.values c m j ∈ G j) :
    densityReciprocal c m ∈ (mkContext c G).r :=
  positiveReciprocal_mem (context_rho_pos c G) (context_rho_mem hm hG)

theorem context_r2_mem (hm : m ∈ recordedFixedBox c)
    (hG : ∀ j, FluxDensityBounds.values c m j ∈ G j) :
    (densityReciprocal c m)^2 ∈ (mkContext c G).r2 :=
  pow_mem (context_r_mem hm hG) 2

theorem context_r3_mem (hm : m ∈ recordedFixedBox c)
    (hG : ∀ j, FluxDensityBounds.values c m j ∈ G j) :
    (densityReciprocal c m)^3 ∈ (mkContext c G).r3 :=
  pow_mem (context_r_mem hm hG) 3

theorem context_hCorrections_mem (hm : m ∈ recordedFixedBox c)
    (hG : ∀ j, FluxDensityBounds.values c m j ∈ G j) :
    densityA c m*(densityReciprocal c m)^2 ∈ (mkContext c G).hCorrections 0 ∧
    densityB c m*densityReciprocal c m ∈ (mkContext c G).hCorrections 1 :=
  ⟨mul_mem (hG 1) (context_r2_mem hm hG),
   mul_mem (hG 2) (context_r_mem hm hG)⟩

theorem context_kCorrections_mem (hm : m ∈ recordedFixedBox c)
    (hG : ∀ j, FluxDensityBounds.values c m j ∈ G j) :
    densityAA c m*(densityReciprocal c m)^3 ∈ (mkContext c G).kCorrections 0 ∧
    densityAB c m*(densityReciprocal c m)^2 ∈ (mkContext c G).kCorrections 1 ∧
    densityBB c m*densityReciprocal c m ∈ (mkContext c G).kCorrections 2 :=
  ⟨mul_mem (hG 3) (context_r3_mem hm hG),
   mul_mem (hG 4) (context_r2_mem hm hG),
   mul_mem (hG 5) (context_r_mem hm hG)⟩

theorem context_secondBox_mem
    (hG : ∀ j, FluxDensityBounds.values c m j ∈ G j)
    {u v : Plane} {U V : PlaneBox} (hu : Mem u U) (hv : Mem v V) :
    Mem (LocalJet.second (straighten c (m 0)) m u v)
      (secondBox (mkContext c G) U V) := by
  rw [straighten_second_formula]
  intro j
  fin_cases j
  · exact add_mem (mul_mem (mul_mem (hG 1) (hu 0)) (hv 0))
      (mul_mem (hG 2) (add_mem (mul_mem (hu 0) (hv 1)) (mul_mem (hu 1) (hv 0))))
  · change (0 : ℝ) ∈ point 0
    simpa using mem_point 0

theorem context_thirdBox_mem
    (hG : ∀ j, FluxDensityBounds.values c m j ∈ G j)
    {w u v : Plane} {W U V : PlaneBox}
    (hw : Mem w W) (hu : Mem u U) (hv : Mem v V) :
    Mem (LocalJet.third (straighten c (m 0)) m w u v)
      (thirdBox (mkContext c G) W U V) := by
  rw [straighten_third_formula]
  intro j
  fin_cases j
  · exact add_mem
      (add_mem
        (mul_mem (mul_mem (mul_mem (hG 3) (hw 0)) (hu 0)) (hv 0))
        (mul_mem (hG 4)
          (add_mem (add_mem (mul_mem (mul_mem (hw 0) (hu 0)) (hv 1))
            (mul_mem (mul_mem (hw 0) (hu 1)) (hv 0)))
            (mul_mem (mul_mem (hw 1) (hu 0)) (hv 0)))))
      (mul_mem (hG 5)
        (add_mem (add_mem (mul_mem (mul_mem (hw 0) (hu 1)) (hv 1))
          (mul_mem (mul_mem (hw 1) (hu 0)) (hv 1)))
          (mul_mem (mul_mem (hw 1) (hu 1)) (hv 0))))
  · change (0 : ℝ) ∈ point 0
    simpa using mem_point 0

end ABCFlow.KAM.SharedNumeratorCore

