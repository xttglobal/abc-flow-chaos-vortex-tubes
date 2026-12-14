/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState125
import ABCFlow.Leg6Data.Q1TangentState124
import ABCFlow.Leg6Trace.Q1Step124

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step124 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step124
  inputBox := box124
  outputBox := box125
  tubeBox := ![![⟨(-1008530044468349 : ℚ) / 1152921504606846976, (-960466414838803 : ℚ) / 1152921504606846976⟩, ⟨(881169314839247 : ℚ) / 1152921504606846976, (916974461848271 : ℚ) / 1152921504606846976⟩, ⟨(-368454009179565 : ℚ) / 576460752303423488, (-340789258912849 : ℚ) / 576460752303423488⟩], ![⟨(4144004645343297 : ℚ) / 1152921504606846976, (2205061372822865 : ℚ) / 576460752303423488⟩, ⟨(-2367415763929903 : ℚ) / 576460752303423488, (-4509465701727731 : ℚ) / 1152921504606846976⟩, ⟨(1739560195553483 : ℚ) / 576460752303423488, (3679979471628313 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step124_accepted : step124.check = true := by
  apply step124.check_of_parts ABCFlow.Leg6Trace.Q1.step124_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
