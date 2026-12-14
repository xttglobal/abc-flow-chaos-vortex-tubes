/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState19
import ABCFlow.Leg8Data.Q0TangentState18
import ABCFlow.Leg8Trace.Q0Step18

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step18 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step18
  inputBox := box18
  outputBox := box19
  tubeBox := ![![⟨(31984509439 : ℚ) / 18014398509481984, (2338218268843 : ℚ) / 1152921504606846976⟩, ⟨(-428930561293 : ℚ) / 1152921504606846976, (-179444071195 : ℚ) / 576460752303423488⟩, ⟨(1179185182171 : ℚ) / 576460752303423488, (20141083829 : ℚ) / 9007199254740992⟩], ![⟨(-98005502135865 : ℚ) / 1152921504606846976, (-41811640129781 : ℚ) / 576460752303423488⟩, ⟨(-15218084769509 : ℚ) / 36028797018963968, (-229583554191025 : ℚ) / 576460752303423488⟩, ⟨(-28367072086815 : ℚ) / 72057594037927936, (-426426511814735 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step18_accepted : step18.check = true := by
  apply step18.check_of_parts ABCFlow.Leg8Trace.Q0.step18_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
