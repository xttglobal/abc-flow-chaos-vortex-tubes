/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState119
import ABCFlow.Leg8Data.Q2TangentState118
import ABCFlow.Leg8Trace.Q2Step118

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step118 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step118
  inputBox := box118
  outputBox := box119
  tubeBox := ![![⟨(174066776646221 : ℚ) / 1152921504606846976, (208228688123799 : ℚ) / 1152921504606846976⟩, ⟨(-25861137242097 : ℚ) / 1152921504606846976, (1286050397879 : ℚ) / 72057594037927936⟩, ⟨(-20427916458759 : ℚ) / 72057594037927936, (-304402640592245 : ℚ) / 1152921504606846976⟩], ![⟨(92118918170985 : ℚ) / 144115188075855872, (884050822859929 : ℚ) / 1152921504606846976⟩, ⟨(12252040010483 : ℚ) / 1152921504606846976, (204321658702463 : ℚ) / 1152921504606846976⟩, ⟨(-636067197144381 : ℚ) / 576460752303423488, (-575212133717561 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step118_accepted : step118.check = true := by
  apply step118.check_of_parts ABCFlow.Leg8Trace.Q2.step118_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
