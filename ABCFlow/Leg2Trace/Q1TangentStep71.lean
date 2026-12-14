/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState72
import ABCFlow.Leg2Data.Q1TangentState71
import ABCFlow.Leg2Trace.Q1Step71

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step71 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step71
  inputBox := box71
  outputBox := box72
  tubeBox := ![![⟨(259587075346923 : ℚ) / 1152921504606846976, (298056464382241 : ℚ) / 1152921504606846976⟩, ⟨(-291757286253743 : ℚ) / 1152921504606846976, (-128002316939945 : ℚ) / 576460752303423488⟩, ⟨(24447267787817 : ℚ) / 576460752303423488, (12156496741191 : ℚ) / 144115188075855872⟩], ![⟨(1304720546609189 : ℚ) / 1152921504606846976, (777193375229159 : ℚ) / 576460752303423488⟩, ⟨(-454032963697077 : ℚ) / 288230376151711744, (-1565161321674433 : ℚ) / 1152921504606846976⟩, ⟨(21932997666435 : ℚ) / 36028797018963968, (972141031166795 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step71_accepted : step71.check = true := by
  apply step71.check_of_parts ABCFlow.Leg2Trace.Q1.step71_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
