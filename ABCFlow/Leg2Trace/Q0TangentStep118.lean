/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState119
import ABCFlow.Leg2Data.Q0TangentState118
import ABCFlow.Leg2Trace.Q0Step118

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step118 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step118
  inputBox := box118
  outputBox := box119
  tubeBox := ![![⟨(2403083654677 : ℚ) / 18014398509481984, (183323725970735 : ℚ) / 1152921504606846976⟩, ⟨(-1128677033617 : ℚ) / 72057594037927936, (22064156944537 : ℚ) / 1152921504606846976⟩, ⟨(-142584101497901 : ℚ) / 576460752303423488, (-132775682281169 : ℚ) / 576460752303423488⟩], ![⟨(368287469081953 : ℚ) / 576460752303423488, (880065085343583 : ℚ) / 1152921504606846976⟩, ⟨(16708654680985 : ℚ) / 576460752303423488, (55254900154471 : ℚ) / 288230376151711744⟩, ⟨(-157328460351155 : ℚ) / 144115188075855872, (-569397329257373 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step118_accepted : step118.check = true := by
  apply step118.check_of_parts ABCFlow.Leg2Trace.Q0.step118_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
