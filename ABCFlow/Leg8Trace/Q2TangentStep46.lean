/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState47
import ABCFlow.Leg8Data.Q2TangentState46
import ABCFlow.Leg8Trace.Q2Step46

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step46 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step46
  inputBox := box46
  outputBox := box47
  tubeBox := ![![⟨(101947722960901 : ℚ) / 1152921504606846976, (119497385669323 : ℚ) / 1152921504606846976⟩, ⟨(-83693308055645 : ℚ) / 1152921504606846976, (-34784348033221 : ℚ) / 576460752303423488⟩, ⟨(8910212262789 : ℚ) / 144115188075855872, (5267939466603 : ℚ) / 72057594037927936⟩], ![⟨(497896439640349 : ℚ) / 1152921504606846976, (589879976807727 : ℚ) / 1152921504606846976⟩, ⟨(-983993989331251 : ℚ) / 1152921504606846976, (-465583110689173 : ℚ) / 576460752303423488⟩, ⟨(-153471526756641 : ℚ) / 1152921504606846976, (-3276933156351 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step46_accepted : step46.check = true := by
  apply step46.check_of_parts ABCFlow.Leg8Trace.Q2.step46_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
