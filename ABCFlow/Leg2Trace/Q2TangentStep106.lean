/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState107
import ABCFlow.Leg2Data.Q2TangentState106
import ABCFlow.Leg2Trace.Q2Step106

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step106 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step106
  inputBox := box106
  outputBox := box107
  tubeBox := ![![⟨(-63630612026097 : ℚ) / 1152921504606846976, (-38217793279423 : ℚ) / 1152921504606846976⟩, ⟨(-509615593878681 : ℚ) / 1152921504606846976, (-437222432940677 : ℚ) / 1152921504606846976⟩, ⟨(-562092304566981 : ℚ) / 1152921504606846976, (-243557201753501 : ℚ) / 576460752303423488⟩], ![⟨(-132634652574019 : ℚ) / 1152921504606846976, (-30612141510281 : ℚ) / 1152921504606846976⟩, ⟨(-498296379217309 : ℚ) / 288230376151711744, (-425249641447005 : ℚ) / 288230376151711744⟩, ⟨(-531611826040603 : ℚ) / 288230376151711744, (-229262460492281 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step106_accepted : step106.check = true := by
  apply step106.check_of_parts ABCFlow.Leg2Trace.Q2.step106_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
