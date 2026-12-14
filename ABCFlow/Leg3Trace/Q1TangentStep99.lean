/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState100
import ABCFlow.Leg3Data.Q1TangentState99
import ABCFlow.Leg3Trace.Q1Step99

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step99 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step99
  inputBox := box99
  outputBox := box100
  tubeBox := ![![⟨(-108006429974721 : ℚ) / 576460752303423488, (-200490746380911 : ℚ) / 1152921504606846976⟩, ⟨(-507221300853299 : ℚ) / 576460752303423488, (-118142100201893 : ℚ) / 144115188075855872⟩, ⟨(-1067552318137661 : ℚ) / 1152921504606846976, (-1002109470796537 : ℚ) / 1152921504606846976⟩], ![⟨(-100513711092929 : ℚ) / 144115188075855872, (-180823301595153 : ℚ) / 288230376151711744⟩, ⟨(-64419529689539 : ℚ) / 18014398509481984, (-3822027300522229 : ℚ) / 1152921504606846976⟩, ⟨(-1054232925807175 : ℚ) / 288230376151711744, (-3935859595729711 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step99_accepted : step99.check = true := by
  apply step99.check_of_parts ABCFlow.Leg3Trace.Q1.step99_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
