/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState76
import ABCFlow.Leg3Data.Q0TangentState75
import ABCFlow.Leg3Trace.Q0Step75

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step75 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step75
  inputBox := box75
  outputBox := box76
  tubeBox := ![![⟨(82796187608103 : ℚ) / 576460752303423488, (185147734068495 : ℚ) / 1152921504606846976⟩, ⟨(-198460644898923 : ℚ) / 1152921504606846976, (-185547893697773 : ℚ) / 1152921504606846976⟩, ⟨(-662981093707 : ℚ) / 9007199254740992, (-12907311816489 : ℚ) / 288230376151711744⟩], ![⟨(755956817955257 : ℚ) / 1152921504606846976, (445774922430723 : ℚ) / 576460752303423488⟩, ⟨(-1189755987773691 : ℚ) / 1152921504606846976, (-1071668914074845 : ℚ) / 1152921504606846976⟩, ⟨(-22535663160377 : ℚ) / 1152921504606846976, (158310040118597 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step75_accepted : step75.check = true := by
  apply step75.check_of_parts ABCFlow.Leg3Trace.Q0.step75_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
