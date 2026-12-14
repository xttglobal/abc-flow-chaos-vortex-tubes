/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState47
import ABCFlow.Leg4Data.Q1TangentState46
import ABCFlow.Leg4Trace.Q1Step46

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step46 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step46
  inputBox := box46
  outputBox := box47
  tubeBox := ![![⟨(39436706616579 : ℚ) / 576460752303423488, (92504328544475 : ℚ) / 1152921504606846976⟩, ⟨(-64722778696091 : ℚ) / 1152921504606846976, (-6724131398197 : ℚ) / 144115188075855872⟩, ⟨(55504473531433 : ℚ) / 1152921504606846976, (65705137133195 : ℚ) / 1152921504606846976⟩], ![⟨(200286380727251 : ℚ) / 576460752303423488, (475544356672281 : ℚ) / 1152921504606846976⟩, ⟨(-886619455993163 : ℚ) / 1152921504606846976, (-424240793727803 : ℚ) / 576460752303423488⟩, ⟨(-216973680029753 : ℚ) / 1152921504606846976, (-16200714317137 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step46_accepted : step46.check = true := by
  apply step46.check_of_parts ABCFlow.Leg4Trace.Q1.step46_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
