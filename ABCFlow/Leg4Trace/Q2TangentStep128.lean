/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState129
import ABCFlow.Leg4Data.Q2TangentState128
import ABCFlow.Leg4Trace.Q2Step128

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step128 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step128
  inputBox := box128
  outputBox := box129
  tubeBox := ![![⟨(302671772050161 : ℚ) / 576460752303423488, (638624886222245 : ℚ) / 1152921504606846976⟩, ⟨(234249566097857 : ℚ) / 576460752303423488, (499151970905513 : ℚ) / 1152921504606846976⟩, ⟨(-360516732339955 : ℚ) / 576460752303423488, (-85919453082529 : ℚ) / 144115188075855872⟩], ![⟨(2468679177745099 : ℚ) / 1152921504606846976, (661565999672713 : ℚ) / 288230376151711744⟩, ⟨(1995989081641243 : ℚ) / 1152921504606846976, (2155380847244329 : ℚ) / 1152921504606846976⟩, ⟨(-2999410484365029 : ℚ) / 1152921504606846976, (-2813164201520585 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step128_accepted : step128.check = true := by
  apply step128.check_of_parts ABCFlow.Leg4Trace.Q2.step128_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
