/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState7
import ABCFlow.Leg3Data.Q3TangentState6
import ABCFlow.Leg3Trace.Q3Step6

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step6 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step6
  inputBox := box6
  outputBox := box7
  tubeBox := ![![⟨(-438497557157 : ℚ) / 1152921504606846976, (-157893006473 : ℚ) / 576460752303423488⟩, ⟨(-1692362933671 : ℚ) / 1152921504606846976, (-401628479397 : ℚ) / 288230376151711744⟩, ⟨(957919607567 : ℚ) / 1152921504606846976, (1061354395955 : ℚ) / 1152921504606846976⟩], ![⟨(-351589232266931 : ℚ) / 1152921504606846976, (-83268135405727 : ℚ) / 288230376151711744⟩, ⟨(-70920881128895 : ℚ) / 576460752303423488, (-98075201360579 : ℚ) / 1152921504606846976⟩, ⟨(-15006321790659 : ℚ) / 144115188075855872, (-95494281039995 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step6_accepted : step6.check = true := by
  apply step6.check_of_parts ABCFlow.Leg3Trace.Q3.step6_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
