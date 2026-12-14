/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState44
import ABCFlow.Leg2Data.Q2TangentState43
import ABCFlow.Leg2Trace.Q2Step43

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step43 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step43
  inputBox := box43
  outputBox := box44
  tubeBox := ![![⟨(56039442695829 : ℚ) / 1152921504606846976, (65548067052733 : ℚ) / 1152921504606846976⟩, ⟨(-21206084139317 : ℚ) / 576460752303423488, (-4395071577995 : ℚ) / 144115188075855872⟩, ⟨(38482068793795 : ℚ) / 1152921504606846976, (22623056194865 : ℚ) / 576460752303423488⟩], ![⟨(151062536651007 : ℚ) / 576460752303423488, (89698539744645 : ℚ) / 288230376151711744⟩, ⟨(-859481283016759 : ℚ) / 1152921504606846976, (-837619402909373 : ℚ) / 1152921504606846976⟩, ⟨(-188825511484383 : ℚ) / 576460752303423488, (-309001189510979 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step43_accepted : step43.check = true := by
  apply step43.check_of_parts ABCFlow.Leg2Trace.Q2.step43_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
