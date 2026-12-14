/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState10
import ABCFlow.Leg8Data.Q0TangentState9
import ABCFlow.Leg8Trace.Q0Step9

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step9 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step9
  inputBox := box9
  outputBox := box10
  tubeBox := ![![⟨(-1068494837 : ℚ) / 72057594037927936, (194171762777 : ℚ) / 1152921504606846976⟩, ⟨(-1670650327851 : ℚ) / 1152921504606846976, (-371851339173 : ℚ) / 288230376151711744⟩, ⟨(1398145326203 : ℚ) / 1152921504606846976, (90516059329 : ℚ) / 72057594037927936⟩], ![⟨(-286512753245119 : ℚ) / 1152921504606846976, (-260235737450259 : ℚ) / 1152921504606846976⟩, ⟨(-242118268921503 : ℚ) / 1152921504606846976, (-104314596358655 : ℚ) / 576460752303423488⟩, ⟨(-50890361439393 : ℚ) / 288230376151711744, (-10921814967389 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step9_accepted : step9.check = true := by
  apply step9.check_of_parts ABCFlow.Leg8Trace.Q0.step9_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
