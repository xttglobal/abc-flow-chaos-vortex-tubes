/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState10
import ABCFlow.Leg2Data.Q2TangentState9
import ABCFlow.Leg2Trace.Q2Step9

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step9 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step9
  inputBox := box9
  outputBox := box10
  tubeBox := ![![⟨(-7011277991 : ℚ) / 576460752303423488, (170749943547 : ℚ) / 1152921504606846976⟩, ⟨(-1460256178201 : ℚ) / 1152921504606846976, (-1299688613771 : ℚ) / 1152921504606846976⟩, ⟨(1224896350137 : ℚ) / 1152921504606846976, (1268975994375 : ℚ) / 1152921504606846976⟩], ![⟨(-71685751881617 : ℚ) / 288230376151711744, (-130221689638549 : ℚ) / 576460752303423488⟩, ⟨(-242422976104349 : ℚ) / 1152921504606846976, (-13060345809553 : ℚ) / 72057594037927936⟩, ⟨(-202798917744591 : ℚ) / 1152921504606846976, (-87001354535021 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step9_accepted : step9.check = true := by
  apply step9.check_of_parts ABCFlow.Leg2Trace.Q2.step9_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
