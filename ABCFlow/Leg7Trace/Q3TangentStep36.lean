/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState37
import ABCFlow.Leg7Data.Q3TangentState36
import ABCFlow.Leg7Trace.Q3Step36

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step36 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step36
  inputBox := box36
  outputBox := box37
  tubeBox := ![![⟨(10089823408117 : ℚ) / 576460752303423488, (2917543548143 : ℚ) / 144115188075855872⟩, ⟨(-11084283801499 : ℚ) / 1152921504606846976, (-2264713504289 : ℚ) / 288230376151711744⟩, ⟨(7116303361865 : ℚ) / 576460752303423488, (16240918757735 : ℚ) / 1152921504606846976⟩], ![⟨(79576014885357 : ℚ) / 1152921504606846976, (97307152657035 : ℚ) / 1152921504606846976⟩, ⟨(-219263869636433 : ℚ) / 288230376151711744, (-434879897690277 : ℚ) / 576460752303423488⟩, ⟨(-740096968789041 : ℚ) / 1152921504606846976, (-361147418078277 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step36_accepted : step36.check = true := by
  apply step36.check_of_parts ABCFlow.Leg7Trace.Q3.step36_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
