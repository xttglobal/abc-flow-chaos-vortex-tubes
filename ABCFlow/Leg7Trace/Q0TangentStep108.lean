/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState109
import ABCFlow.Leg7Data.Q0TangentState108
import ABCFlow.Leg7Trace.Q0Step108

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step108 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step108
  inputBox := box108
  outputBox := box109
  tubeBox := ![![⟨(-25944954240273 : ℚ) / 576460752303423488, (-2865053125533 : ℚ) / 144115188075855872⟩, ⟨(-551211939273405 : ℚ) / 1152921504606846976, (-235456117142625 : ℚ) / 576460752303423488⟩, ⟨(-612426857946305 : ℚ) / 1152921504606846976, (-132566453423581 : ℚ) / 288230376151711744⟩], ![⟨(-54482740446709 : ℚ) / 1152921504606846976, (51573366946247 : ℚ) / 1152921504606846976⟩, ⟨(-1968604475641177 : ℚ) / 1152921504606846976, (-1669766979994643 : ℚ) / 1152921504606846976⟩, ⟨(-527963614183621 : ℚ) / 288230376151711744, (-1818353024236213 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step108_accepted : step108.check = true := by
  apply step108.check_of_parts ABCFlow.Leg7Trace.Q0.step108_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
