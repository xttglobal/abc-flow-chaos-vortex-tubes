/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState3
import ABCFlow.Leg2Trace.Q0TangentStep1
import ABCFlow.Leg2Trace.Q0Step2

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step2 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step2
  inputBox := box2
  outputBox := box3
  tubeBox := ![![⟨(-181529179831 : ℚ) / 288230376151711744, (-21699056135 : ℚ) / 36028797018963968⟩, ⟨(-1854324234443 : ℚ) / 1152921504606846976, (-883888369795 : ℚ) / 576460752303423488⟩, ⟨(208619748267 : ℚ) / 576460752303423488, (314399033759 : ℚ) / 576460752303423488⟩], ![⟨(-189488246893959 : ℚ) / 576460752303423488, (-376941623942069 : ℚ) / 1152921504606846976⟩, ⟨(18737340659345 : ℚ) / 576460752303423488, (10757997333141 : ℚ) / 144115188075855872⟩, ⟨(-39166484906985 : ℚ) / 1152921504606846976, (-25163329221539 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step2_accepted : step2.check = true := by
  apply step2.check_of_parts ABCFlow.Leg2Trace.Q0.step2_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
