/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState116
import ABCFlow.Leg3Data.Q3TangentState115
import ABCFlow.Leg3Trace.Q3Step115

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step115 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step115
  inputBox := box115
  outputBox := box116
  tubeBox := ![![⟨(10906590123079 : ℚ) / 144115188075855872, (106134253421629 : ℚ) / 1152921504606846976⟩, ⟨(-7384925611811 : ℚ) / 72057594037927936, (-84313853756029 : ℚ) / 1152921504606846976⟩, ⟨(-124843451150657 : ℚ) / 576460752303423488, (-14945235725153 : ℚ) / 72057594037927936⟩], ![⟨(236306107384929 : ℚ) / 576460752303423488, (282489980781655 : ℚ) / 576460752303423488⟩, ⟨(-55118866854601 : ℚ) / 144115188075855872, (-69463955923315 : ℚ) / 288230376151711744⟩, ⟨(-541499318645449 : ℚ) / 576460752303423488, (-1046229372256583 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step115_accepted : step115.check = true := by
  apply step115.check_of_parts ABCFlow.Leg3Trace.Q3.step115_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
