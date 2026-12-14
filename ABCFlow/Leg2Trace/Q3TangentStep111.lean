/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState112
import ABCFlow.Leg2Data.Q3TangentState111
import ABCFlow.Leg2Trace.Q3Step111

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step111 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step111
  inputBox := box111
  outputBox := box112
  tubeBox := ![![⟨(31735308517855 : ℚ) / 1152921504606846976, (24492242396379 : ℚ) / 576460752303423488⟩, ⟨(-64538028764829 : ℚ) / 288230376151711744, (-215566878455365 : ℚ) / 1152921504606846976⟩, ⟨(-327321354811247 : ℚ) / 1152921504606846976, (-73271946039521 : ℚ) / 288230376151711744⟩], ![⟨(234848946081593 : ℚ) / 1152921504606846976, (304492276447901 : ℚ) / 1152921504606846976⟩, ⟨(-1001756204190607 : ℚ) / 1152921504606846976, (-821047800243685 : ℚ) / 1152921504606846976⟩, ⟨(-1276842742446691 : ℚ) / 1152921504606846976, (-1146832093196971 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step111_accepted : step111.check = true := by
  apply step111.check_of_parts ABCFlow.Leg2Trace.Q3.step111_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
