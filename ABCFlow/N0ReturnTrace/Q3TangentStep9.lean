/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState10
import ABCFlow.N0ReturnData.Q3TangentState9
import ABCFlow.N0ReturnTrace.Q3Step9

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step9 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step9
  inputBox := box9
  outputBox := box10
  tubeBox := ![![⟨(-15086128607 : ℚ) / 1152921504606846976, (22939439275 : ℚ) / 144115188075855872⟩, ⟨(-196212089671 : ℚ) / 144115188075855872, (-1397133825359 : ℚ) / 1152921504606846976⟩, ⟨(1316410381947 : ℚ) / 1152921504606846976, (1363764835535 : ℚ) / 1152921504606846976⟩], ![⟨(-286707291798383 : ℚ) / 1152921504606846976, (-130203089359239 : ℚ) / 576460752303423488⟩, ⟨(-242410272562453 : ℚ) / 1152921504606846976, (-208951871627071 : ℚ) / 1152921504606846976⟩, ⟨(-101441784182909 : ℚ) / 576460752303423488, (-87042928075993 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step9_accepted : step9.check = true := by
  apply step9.check_of_parts ABCFlow.N0ReturnTrace.Q3.step9_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
