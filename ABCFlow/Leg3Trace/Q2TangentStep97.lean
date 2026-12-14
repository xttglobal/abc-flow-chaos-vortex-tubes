/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState98
import ABCFlow.Leg3Data.Q2TangentState97
import ABCFlow.Leg3Trace.Q2Step97

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step97 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step97
  inputBox := box97
  outputBox := box98
  tubeBox := ![![⟨(-226564416219481 : ℚ) / 1152921504606846976, (-107317336364307 : ℚ) / 576460752303423488⟩, ⟨(-1069539226184049 : ℚ) / 1152921504606846976, (-262444867474733 : ℚ) / 288230376151711744⟩, ⟨(-558711534307199 : ℚ) / 576460752303423488, (-1091602174821715 : ℚ) / 1152921504606846976⟩], ![⟨(-863918959235373 : ℚ) / 1152921504606846976, (-826461716371393 : ℚ) / 1152921504606846976⟩, ⟨(-68160078381293 : ℚ) / 18014398509481984, (-4260896487740413 : ℚ) / 1152921504606846976⟩, ⟨(-4430776951115761 : ℚ) / 1152921504606846976, (-4297943667989553 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step97_accepted : step97.check = true := by
  apply step97.check_of_parts ABCFlow.Leg3Trace.Q2.step97_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
