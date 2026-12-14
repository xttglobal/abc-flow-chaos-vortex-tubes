/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState118
import ABCFlow.Leg7Data.Q3TangentState117
import ABCFlow.Leg7Trace.Q3Step117

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step117 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step117
  inputBox := box117
  outputBox := box118
  tubeBox := ![![⟨(4127269803135 : ℚ) / 36028797018963968, (160183644875939 : ℚ) / 1152921504606846976⟩, ⟨(-112971792387169 : ℚ) / 1152921504606846976, (-33773722153601 : ℚ) / 576460752303423488⟩, ⟨(-314624436488159 : ℚ) / 1152921504606846976, (-306281552921267 : ℚ) / 1152921504606846976⟩], ![⟨(303722620470267 : ℚ) / 576460752303423488, (366156287361797 : ℚ) / 576460752303423488⟩, ⟨(-346897335926743 : ℚ) / 1152921504606846976, (-75472235214337 : ℚ) / 576460752303423488⟩, ⟨(-615984142054985 : ℚ) / 576460752303423488, (-1165452722066461 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step117_accepted : step117.check = true := by
  apply step117.check_of_parts ABCFlow.Leg7Trace.Q3.step117_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
