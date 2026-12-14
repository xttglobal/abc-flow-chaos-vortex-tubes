/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState36
import ABCFlow.Leg8Data.Q1TangentState35
import ABCFlow.Leg8Trace.Q1Step35

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step35 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step35
  inputBox := box35
  outputBox := box36
  tubeBox := ![![⟨(4782328639111 : ℚ) / 288230376151711744, (5531369046813 : ℚ) / 288230376151711744⟩, ⟨(-10293735492665 : ℚ) / 1152921504606846976, (-8378128580951 : ℚ) / 1152921504606846976⟩, ⟨(13711131123539 : ℚ) / 1152921504606846976, (7810936377289 : ℚ) / 576460752303423488⟩], ![⟨(34468294502765 : ℚ) / 576460752303423488, (85294915058037 : ℚ) / 1152921504606846976⟩, ⟨(-805034712050871 : ℚ) / 1152921504606846976, (-199704680538405 : ℚ) / 288230376151711744⟩, ⟨(-169574690767193 : ℚ) / 288230376151711744, (-330962642696365 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step35_accepted : step35.check = true := by
  apply step35.check_of_parts ABCFlow.Leg8Trace.Q1.step35_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
