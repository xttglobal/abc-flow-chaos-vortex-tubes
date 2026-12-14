/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState75
import ABCFlow.Leg7Data.Q3TangentState74
import ABCFlow.Leg7Trace.Q3Step74

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step74 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step74
  inputBox := box74
  outputBox := box75
  tubeBox := ![![⟨(259534435125357 : ℚ) / 1152921504606846976, (295280542907819 : ℚ) / 1152921504606846976⟩, ⟨(-297394805451851 : ℚ) / 1152921504606846976, (-133431322232037 : ℚ) / 576460752303423488⟩, ⟨(-13937450449743 : ℚ) / 576460752303423488, (22797195932977 : ℚ) / 1152921504606846976⟩], ![⟨(560707252202225 : ℚ) / 576460752303423488, (1335500041443145 : ℚ) / 1152921504606846976⟩, ⟨(-102452201814041 : ℚ) / 72057594037927936, (-1432033639540895 : ℚ) / 1152921504606846976⟩, ⟨(173647647239903 : ℚ) / 576460752303423488, (599400582717931 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step74_accepted : step74.check = true := by
  apply step74.check_of_parts ABCFlow.Leg7Trace.Q3.step74_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
