/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState107
import ABCFlow.Leg2Data.Q3TangentState106
import ABCFlow.Leg2Trace.Q3Step106

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step106 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step106
  inputBox := box106
  outputBox := box107
  tubeBox := ![![⟨(-7986898643277 : ℚ) / 144115188075855872, (-38437659803825 : ℚ) / 1152921504606846976⟩, ⟨(-31918244172103 : ℚ) / 72057594037927936, (-438149371552077 : ℚ) / 1152921504606846976⟩, ⟨(-140805686848527 : ℚ) / 288230376151711744, (-244041041687527 : ℚ) / 576460752303423488⟩], ![⟨(-16818043491547 : ℚ) / 144115188075855872, (-31929873122651 : ℚ) / 1152921504606846976⟩, ⟨(-2005274448817791 : ℚ) / 1152921504606846976, (-855681133398773 : ℚ) / 576460752303423488⟩, ⟨(-534837145851839 : ℚ) / 288230376151711744, (-57661757721803 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step106_accepted : step106.check = true := by
  apply step106.check_of_parts ABCFlow.Leg2Trace.Q3.step106_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
