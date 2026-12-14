/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState48
import ABCFlow.Leg2Data.Q2TangentState47
import ABCFlow.Leg2Trace.Q2Step47

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step47 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step47
  inputBox := box47
  outputBox := box48
  tubeBox := ![![⟨(26285205242285 : ℚ) / 288230376151711744, (1926298886143 : ℚ) / 18014398509481984⟩, ⟨(-88700067274725 : ℚ) / 1152921504606846976, (-73799965658549 : ℚ) / 1152921504606846976⟩, ⟨(74253057009987 : ℚ) / 1152921504606846976, (43943765114247 : ℚ) / 576460752303423488⟩], ![⟨(147791641474649 : ℚ) / 288230376151711744, (174955615122013 : ℚ) / 288230376151711744⟩, ⟨(-1047148545398627 : ℚ) / 1152921504606846976, (-978065504148443 : ℚ) / 1152921504606846976⟩, ⟨(-10597799620371 : ℚ) / 288230376151711744, (9159205255755 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step47_accepted : step47.check = true := by
  apply step47.check_of_parts ABCFlow.Leg2Trace.Q2.step47_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
