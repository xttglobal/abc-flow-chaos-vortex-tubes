/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState123
import ABCFlow.Leg2Data.Q1TangentState122
import ABCFlow.Leg2Trace.Q1Step122

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step122 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step122
  inputBox := box122
  outputBox := box123
  tubeBox := ![![⟨(284975946647531 : ℚ) / 1152921504606846976, (84603491047647 : ℚ) / 288230376151711744⟩, ⟨(149568492544451 : ℚ) / 1152921504606846976, (104145218345761 : ℚ) / 576460752303423488⟩, ⟨(-52266399742389 : ℚ) / 144115188075855872, (-91632897694817 : ℚ) / 288230376151711744⟩], ![⟨(1336907089644851 : ℚ) / 1152921504606846976, (400792913621601 : ℚ) / 288230376151711744⟩, ⟨(100239602030565 : ℚ) / 144115188075855872, (1088053630694863 : ℚ) / 1152921504606846976⟩, ⟨(-243509020151807 : ℚ) / 144115188075855872, (-1670924339316685 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step122_accepted : step122.check = true := by
  apply step122.check_of_parts ABCFlow.Leg2Trace.Q1.step122_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
