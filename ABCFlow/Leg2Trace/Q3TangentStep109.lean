/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState110
import ABCFlow.Leg2Data.Q3TangentState109
import ABCFlow.Leg2Trace.Q3Step109

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step109 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step109
  inputBox := box109
  outputBox := box110
  tubeBox := ![![⟨(-1046386574383 : ℚ) / 576460752303423488, (17663891473403 : ℚ) / 1152921504606846976⟩, ⟨(-42912741790989 : ℚ) / 144115188075855872, (-36441557260439 : ℚ) / 144115188075855872⟩, ⟨(-99632141942519 : ℚ) / 288230376151711744, (-349403098444373 : ℚ) / 1152921504606846976⟩], ![⟨(104487279106319 : ℚ) / 1152921504606846976, (182588229722961 : ℚ) / 1152921504606846976⟩, ⟨(-336356168602411 : ℚ) / 288230376151711744, (-282760644829585 : ℚ) / 288230376151711744⟩, ⟨(-1530332192929331 : ℚ) / 1152921504606846976, (-670263603415697 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step109_accepted : step109.check = true := by
  apply step109.check_of_parts ABCFlow.Leg2Trace.Q3.step109_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
