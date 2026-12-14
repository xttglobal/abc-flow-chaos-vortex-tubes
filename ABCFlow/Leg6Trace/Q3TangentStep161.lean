/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState162
import ABCFlow.Leg6Data.Q3TangentState161
import ABCFlow.Leg6Trace.Q3Step161

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step161 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step161
  inputBox := box161
  outputBox := box162
  tubeBox := ![![⟨(155252410342203 : ℚ) / 576460752303423488, (44260995540371 : ℚ) / 144115188075855872⟩, ⟨(1539084406085679 : ℚ) / 1152921504606846976, (1708778916203161 : ℚ) / 1152921504606846976⟩, ⟨(1645846301587767 : ℚ) / 1152921504606846976, (907959598684251 : ℚ) / 576460752303423488⟩], ![⟨(-723602196488997 : ℚ) / 1152921504606846976, (-288223609698983 : ℚ) / 576460752303423488⟩, ⟨(-2166421750821075 : ℚ) / 576460752303423488, (-3854400074402375 : ℚ) / 1152921504606846976⟩, ⟨(-2171744262389315 : ℚ) / 576460752303423488, (-3868031847115385 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step161_accepted : step161.check = true := by
  apply step161.check_of_parts ABCFlow.Leg6Trace.Q3.step161_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
