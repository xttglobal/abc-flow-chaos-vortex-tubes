/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState126
import ABCFlow.Leg7Data.Q2TangentState125
import ABCFlow.Leg7Trace.Q2Step125

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step125 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step125
  inputBox := box125
  outputBox := box126
  tubeBox := ![![⟨(455814373740369 : ℚ) / 1152921504606846976, (542430308537713 : ℚ) / 1152921504606846976⟩, ⟨(302282679411351 : ℚ) / 1152921504606846976, (390107247376257 : ℚ) / 1152921504606846976⟩, ⟨(-632441187283779 : ℚ) / 1152921504606846976, (-546105432461285 : ℚ) / 1152921504606846976⟩], ![⟨(1950308102649709 : ℚ) / 1152921504606846976, (588816515822647 : ℚ) / 288230376151711744⟩, ⟨(348902145568447 : ℚ) / 288230376151711744, (14055523621721 : ℚ) / 9007199254740992⟩, ⟨(-1366432566139099 : ℚ) / 576460752303423488, (-1154451844955041 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step125_accepted : step125.check = true := by
  apply step125.check_of_parts ABCFlow.Leg7Trace.Q2.step125_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
