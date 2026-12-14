/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState92
import ABCFlow.Leg3Data.Q2TangentState91
import ABCFlow.Leg3Trace.Q2Step91

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step91 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step91
  inputBox := box91
  outputBox := box92
  tubeBox := ![![⟨(-53342335158435 : ℚ) / 576460752303423488, (-75033661791465 : ℚ) / 1152921504606846976⟩, ⟨(-786320951813661 : ℚ) / 1152921504606846976, (-349920891627833 : ℚ) / 576460752303423488⟩, ⟨(-408430010993517 : ℚ) / 576460752303423488, (-733624023014395 : ℚ) / 1152921504606846976⟩], ![⟨(-236077510816239 : ℚ) / 576460752303423488, (-22144885466273 : ℚ) / 72057594037927936⟩, ⟨(-3238801347164001 : ℚ) / 1152921504606846976, (-1439154765212461 : ℚ) / 576460752303423488⟩, ⟨(-3193095780193553 : ℚ) / 1152921504606846976, (-708823367114071 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step91_accepted : step91.check = true := by
  apply step91.check_of_parts ABCFlow.Leg3Trace.Q2.step91_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
