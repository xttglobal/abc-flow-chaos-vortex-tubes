/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState110
import ABCFlow.Leg6Data.Q2TangentState109
import ABCFlow.Leg6Trace.Q2Step109

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step109 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step109
  inputBox := box109
  outputBox := box110
  tubeBox := ![![⟨(-231298577660367 : ℚ) / 1152921504606846976, (-49243789389095 : ℚ) / 288230376151711744⟩, ⟨(48338338993197 : ℚ) / 576460752303423488, (127084332615893 : ℚ) / 1152921504606846976⟩, ⟨(-198241786218641 : ℚ) / 1152921504606846976, (-87687537928523 : ℚ) / 576460752303423488⟩], ![⟨(414422662755443 : ℚ) / 576460752303423488, (984372208484285 : ℚ) / 1152921504606846976⟩, ⟨(-361292874326241 : ℚ) / 288230376151711744, (-1339705253830179 : ℚ) / 1152921504606846976⟩, ⟨(-7735263226283 : ℚ) / 576460752303423488, (153368445143977 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step109_accepted : step109.check = true := by
  apply step109.check_of_parts ABCFlow.Leg6Trace.Q2.step109_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
