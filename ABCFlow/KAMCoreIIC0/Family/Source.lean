/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIC0.Family.Block0
import ABCFlow.DoubletonPiSource
import ABCFlow.KAMCoreIIHit
set_option autoImplicit false
set_option maxHeartbeats 32000000
set_option maxRecDepth 65536
noncomputable section
namespace ABCFlow.KAMCoreIIC0.Family
open Set KAM PlanarLoop
def piHat : ℚ := (628318530717958647693 : ℚ) / 200000000000000000000
def sourceCenter : RationalVector := ![(14687714647742953 : ℚ) / 9007199254740992, (2648383939625533 : ℚ) / 4503599627370496, (5639616993893515 : ℚ) / 9007199254740992]
def sourceFrame : Fin 2 → RationalVector := ![![(725 : ℚ) / 281474976710656, (-725 : ℚ) / 281474976710656, (0 : ℚ) / 1], ![(31207 : ℚ) / 4503599627370496, (0 : ℚ) / 1, (31207 : ℚ) / 4503599627370496]]
def sourceParameters : Fin 2 → RationalInterval := fun _ => ⟨-1,1⟩

theorem parameters_mem {v : Plane} (hv : v ∈ cube (Fin 2)) :
    ∀ j, v j ∈ sourceParameters j := by
  intro j
  have h := mem_cube.mp hv j
  change ((-1 : ℚ) : ℝ) ≤ v j ∧ v j ≤ ((1 : ℚ) : ℝ)
  norm_num only [Rat.cast_neg, Rat.cast_one]
  exact h

theorem initial_mem (v : Plane) (hv : v ∈ cube (Fin 2)) : state0.MemAt v (coreIIStart v) := by
  have hp : ∀ j, v j ∈ state0.parameters j := by
    intro j
    have h := parameters_mem hv j
    exact RationalInterval.mem_of_included (by fin_cases j <;> decide +kernel) h
  have h := DoubletonPiSource.mem state0 sourceCenter sourceFrame piHat
    (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by intro i; fin_cases i <;> decide +kernel) hp
  have he : coreIIStart v = Real.pi • (rationalVector sourceCenter + affineCombination sourceFrame v) := by
    ext i
    fin_cases i <;> norm_num [coreIIStart, chart_ii, coreIIParam, intervalParam,
      recordedFixedA, recordedFixedB, sectionC, sourceCenter, sourceFrame,
      affineCombination, rationalVector, Fin.sum_univ_two, Fin.ext_iff] <;> ring
  rw [he]
  exact h
end ABCFlow.KAMCoreIIC0.Family
