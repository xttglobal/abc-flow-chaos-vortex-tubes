/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState94
import ABCFlow.Leg3Data.Q2TangentState93
import ABCFlow.Leg3Trace.Q2Step93

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step93 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step93
  inputBox := box93
  outputBox := box94
  tubeBox := ![![⟨(-166917290957327 : ℚ) / 1152921504606846976, (-135103541542993 : ℚ) / 1152921504606846976⟩, ⟨(-950932816234791 : ℚ) / 1152921504606846976, (-863372087878021 : ℚ) / 1152921504606846976⟩, ⟨(-244814001259649 : ℚ) / 288230376151711744, (-27919746615367 : ℚ) / 36028797018963968⟩], ![⟨(-688270705059051 : ℚ) / 1152921504606846976, (-142508628783443 : ℚ) / 288230376151711744⟩, ⟨(-3893731839339205 : ℚ) / 1152921504606846976, (-1762425201950509 : ℚ) / 576460752303423488⟩, ⟨(-1928491349657205 : ℚ) / 576460752303423488, (-3485574326118477 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step93_accepted : step93.check = true := by
  apply step93.check_of_parts ABCFlow.Leg3Trace.Q2.step93_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
