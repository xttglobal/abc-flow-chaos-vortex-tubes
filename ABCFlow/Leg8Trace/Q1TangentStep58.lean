/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState59
import ABCFlow.Leg8Data.Q1TangentState58
import ABCFlow.Leg8Trace.Q1Step58

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step58 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step58
  inputBox := box58
  outputBox := box59
  tubeBox := ![![⟨(295727309258077 : ℚ) / 576460752303423488, (655905264021163 : ℚ) / 1152921504606846976⟩, ⟨(-292088108287023 : ℚ) / 576460752303423488, (-519719747334331 : ℚ) / 1152921504606846976⟩, ⟨(455271088011831 : ℚ) / 1152921504606846976, (506743755568111 : ℚ) / 1152921504606846976⟩], ![⟨(1523139025296373 : ℚ) / 576460752303423488, (3390743601217655 : ℚ) / 1152921504606846976⟩, ⟨(-3456783275530993 : ℚ) / 1152921504606846976, (-3116831909252755 : ℚ) / 1152921504606846976⟩, ⟨(586261181992517 : ℚ) / 288230376151711744, (667598363372975 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step58_accepted : step58.check = true := by
  apply step58.check_of_parts ABCFlow.Leg8Trace.Q1.step58_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
