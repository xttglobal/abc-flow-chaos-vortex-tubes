/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState4
import ABCFlow.Leg3Data.Q3TangentState3
import ABCFlow.Leg3Trace.Q3Step3

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step3 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step3
  inputBox := box3
  outputBox := box4
  tubeBox := ![![⟨(-646960036765 : ℚ) / 1152921504606846976, (-601318493747 : ℚ) / 1152921504606846976⟩, ⟨(-110028310661 : ℚ) / 72057594037927936, (-212365349633 : ℚ) / 144115188075855872⟩, ⟨(282610283313 : ℚ) / 576460752303423488, (748266359567 : ℚ) / 1152921504606846976⟩], ![⟨(-377604005473707 : ℚ) / 1152921504606846976, (-186747010445243 : ℚ) / 576460752303423488⟩, ⟨(-10474499891081 : ℚ) / 1152921504606846976, (38172405423017 : ℚ) / 1152921504606846976⟩, ⟨(-13831876264405 : ℚ) / 288230376151711744, (-39242436360683 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step3_accepted : step3.check = true := by
  apply step3.check_of_parts ABCFlow.Leg3Trace.Q3.step3_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
