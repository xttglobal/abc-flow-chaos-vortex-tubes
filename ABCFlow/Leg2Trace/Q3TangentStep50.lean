/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState51
import ABCFlow.Leg2Data.Q3TangentState50
import ABCFlow.Leg2Trace.Q3Step50

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step50 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step50
  inputBox := box50
  outputBox := box51
  tubeBox := ![![⟨(169036034261059 : ℚ) / 1152921504606846976, (197937724036369 : ℚ) / 1152921504606846976⟩, ⟨(-76184571901997 : ℚ) / 576460752303423488, (-127307946699433 : ℚ) / 1152921504606846976⟩, ⟨(122832627743167 : ℚ) / 1152921504606846976, (145249109114505 : ℚ) / 1152921504606846976⟩], ![⟨(971954482624631 : ℚ) / 1152921504606846976, (1146498599017399 : ℚ) / 1152921504606846976⟩, ⟨(-1375083821691715 : ℚ) / 1152921504606846976, (-309943068489777 : ℚ) / 288230376151711744⟩, ⟨(354363455500263 : ℚ) / 1152921504606846976, (527430680618609 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step50_accepted : step50.check = true := by
  apply step50.check_of_parts ABCFlow.Leg2Trace.Q3.step50_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
