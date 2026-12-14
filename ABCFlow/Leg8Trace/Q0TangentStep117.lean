/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState118
import ABCFlow.Leg8Data.Q0TangentState117
import ABCFlow.Leg8Trace.Q0Step117

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step117 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step117
  inputBox := box117
  outputBox := box118
  tubeBox := ![![⟨(37241854781207 : ℚ) / 288230376151711744, (89359486433325 : ℚ) / 576460752303423488⟩, ⟨(-32485055892323 : ℚ) / 576460752303423488, (-5217284521431 : ℚ) / 288230376151711744⟩, ⟨(-309042098191533 : ℚ) / 1152921504606846976, (-294446994887633 : ℚ) / 1152921504606846976⟩], ![⟨(635722568069001 : ℚ) / 1152921504606846976, (761573011265571 : ℚ) / 1152921504606846976⟩, ⟨(-140766078517177 : ℚ) / 1152921504606846976, (39764734371159 : ℚ) / 1152921504606846976⟩, ⟨(-1173418922245443 : ℚ) / 1152921504606846976, (-271320844188865 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step117_accepted : step117.check = true := by
  apply step117.check_of_parts ABCFlow.Leg8Trace.Q0.step117_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
