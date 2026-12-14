/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState126
import ABCFlow.Leg8Data.Q0TangentState125
import ABCFlow.Leg8Trace.Q0Step125

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step125 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step125
  inputBox := box125
  outputBox := box126
  tubeBox := ![![⟨(507171249083655 : ℚ) / 1152921504606846976, (298688712483445 : ℚ) / 576460752303423488⟩, ⟨(364487305290633 : ℚ) / 1152921504606846976, (226332329226269 : ℚ) / 576460752303423488⟩, ⟨(-680419465489187 : ℚ) / 1152921504606846976, (-591177559293335 : ℚ) / 1152921504606846976⟩], ![⟨(1036445531915985 : ℚ) / 576460752303423488, (2472744965338811 : ℚ) / 1152921504606846976⟩, ⟨(397460993536431 : ℚ) / 288230376151711744, (1975663154348043 : ℚ) / 1152921504606846976⟩, ⟨(-2822418280679035 : ℚ) / 1152921504606846976, (-2410168556724657 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step125_accepted : step125.check = true := by
  apply step125.check_of_parts ABCFlow.Leg8Trace.Q0.step125_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
