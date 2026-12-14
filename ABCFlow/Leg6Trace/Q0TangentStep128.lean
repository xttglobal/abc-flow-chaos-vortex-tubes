/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState129
import ABCFlow.Leg6Data.Q0TangentState128
import ABCFlow.Leg6Trace.Q0Step128

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step128 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step128
  inputBox := box128
  outputBox := box129
  tubeBox := ![![⟨(-754890543956037 : ℚ) / 1152921504606846976, (-334930310536041 : ℚ) / 576460752303423488⟩, ⟨(312141806633327 : ℚ) / 576460752303423488, (701828241363417 : ℚ) / 1152921504606846976⟩, ⟨(-448927747315679 : ℚ) / 1152921504606846976, (-354051989240631 : ℚ) / 1152921504606846976⟩], ![⟨(2688483724171023 : ℚ) / 1152921504606846976, (390241195905575 : ℚ) / 144115188075855872⟩, ⟨(-1768288907510529 : ℚ) / 576460752303423488, (-3112465577808661 : ℚ) / 1152921504606846976⟩, ⟨(2170343146445141 : ℚ) / 1152921504606846976, (1285336172752897 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step128_accepted : step128.check = true := by
  apply step128.check_of_parts ABCFlow.Leg6Trace.Q0.step128_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
