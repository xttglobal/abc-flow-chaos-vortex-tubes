/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState61
import ABCFlow.Leg2Data.Q2TangentState60
import ABCFlow.Leg2Trace.Q2Step60

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step60 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step60
  inputBox := box60
  outputBox := box61
  tubeBox := ![![⟨(602247876573273 : ℚ) / 1152921504606846976, (322491688887997 : ℚ) / 576460752303423488⟩, ⟨(-37029367454233 : ℚ) / 72057594037927936, (-136481719369291 : ℚ) / 288230376151711744⟩, ⟨(116031264993691 : ℚ) / 288230376151711744, (248651839472727 : ℚ) / 576460752303423488⟩], ![⟨(1774634212456385 : ℚ) / 576460752303423488, (3809911162888261 : ℚ) / 1152921504606846976⟩, ⟨(-3925581457712339 : ℚ) / 1152921504606846976, (-3645958135697891 : ℚ) / 1152921504606846976⟩, ⟨(2844987409829405 : ℚ) / 1152921504606846976, (775080092247747 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step60_accepted : step60.check = true := by
  apply step60.check_of_parts ABCFlow.Leg2Trace.Q2.step60_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
