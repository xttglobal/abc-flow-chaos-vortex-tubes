/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIC0.Family.Trace
import ABCFlow.CoordinateShooting
import ABCFlow.ScaledTrigInterval
set_option autoImplicit false
namespace ABCFlow.KAMCoreIC0.Family
def delta : ℚ := (1 : ℚ) / 100000000000
def window : JetChecker.Box := fun i => (finalBox i).pad (2*delta)
def sinBox : Fin 3 → ScaledInterval := ![⟨-1, 1⟩, ⟨-350916, -350915⟩, ⟨1048575, 1048577⟩]
def cosBox : Fin 3 → ScaledInterval := ![⟨1048575, 1048577⟩, ⟨988114, 988115⟩, ⟨-1, 1⟩]
def fieldBox : JetChecker.Box := ![⟨(2036689 : ℚ) / 1048576, (509173 : ℚ) / 262144⟩, ⟨(-1 : ℚ) / 524288, (1 : ℚ) / 524288⟩, ⟨(697659 : ℚ) / 1048576, (348831 : ℚ) / 524288⟩]
theorem sin_included (i : Fin 3) :
    (TrigInterval.reducedSin 24 (window i) 0 false).Included ((sinBox i).toRational 1048576) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 24 (window i) 0 false
    (sinBox i) (by decide +kernel : 0 < 1048576)).mpr
  fin_cases i <;> decide +kernel
theorem cos_included (i : Fin 3) :
    (TrigInterval.reducedCos 24 (window i) 0 false).Included ((cosBox i).toRational 1048576) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 24 (window i) 0 false
    (cosBox i) (by decide +kernel : 0 < 1048576)).mpr
  fin_cases i <;> decide +kernel
end ABCFlow.KAMCoreIC0.Family
