/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState12
import ABCFlow.Leg3Data.Q0TangentState11
import ABCFlow.Leg3Trace.Q0Step11

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step11 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step11
  inputBox := box11
  outputBox := box12
  tubeBox := ![![⟨(166275379345 : ℚ) / 576460752303423488, (255250318695 : ℚ) / 576460752303423488⟩, ⟨(-533521850569 : ℚ) / 576460752303423488, (-458386977009 : ℚ) / 576460752303423488⟩, ⟨(609797250023 : ℚ) / 576460752303423488, (1270218403853 : ℚ) / 1152921504606846976⟩], ![⟨(-235556642054723 : ℚ) / 1152921504606846976, (-209466814178173 : ℚ) / 1152921504606846976⟩, ⟨(-74510906148347 : ℚ) / 288230376151711744, (-269202095658591 : ℚ) / 1152921504606846976⟩, ⟨(-64986690877185 : ℚ) / 288230376151711744, (-115574527839565 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step11_accepted : step11.check = true := by
  apply step11.check_of_parts ABCFlow.Leg3Trace.Q0.step11_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
