/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState48
import ABCFlow.M0QuadraticData.TangentState47
import ABCFlow.M0QuadraticTrace.Step47

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step47 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step47
  inputBox := box47
  outputBox := box48
  tubeBox := ![![⟨(-14405877600195 : ℚ) / 144115188075855872, (-6127090608243 : ℚ) / 72057594037927936⟩, ⟨(33091131329479 : ℚ) / 576460752303423488, (19856071688431 : ℚ) / 288230376151711744⟩, ⟨(-5442682045443 : ℚ) / 72057594037927936, (-72978025812199 : ℚ) / 1152921504606846976⟩], ![⟨(33149059952641 : ℚ) / 72057594037927936, (158667965354633 : ℚ) / 288230376151711744⟩, ⟨(-3360361932429 : ℚ) / 576460752303423488, (109372202888405 : ℚ) / 1152921504606846976⟩, ⟨(463204954110221 : ℚ) / 576460752303423488, (989679895583485 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step47_accepted : step47.check = true := by
  apply step47.check_of_parts M0QuadraticTrace.step47_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
