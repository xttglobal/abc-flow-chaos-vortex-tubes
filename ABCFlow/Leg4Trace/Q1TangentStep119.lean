/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState120
import ABCFlow.Leg4Data.Q1TangentState119
import ABCFlow.Leg4Trace.Q1Step119

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step119 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step119
  inputBox := box119
  outputBox := box120
  tubeBox := ![![⟨(38679907204667 : ℚ) / 288230376151711744, (185239823918335 : ℚ) / 1152921504606846976⟩, ⟨(-22443099978645 : ℚ) / 576460752303423488, (-950310919709 : ℚ) / 1152921504606846976⟩, ⟨(-38744747885293 : ℚ) / 144115188075855872, (-292740185171211 : ℚ) / 1152921504606846976⟩], ![⟨(324479113218031 : ℚ) / 576460752303423488, (390862105192385 : ℚ) / 576460752303423488⟩, ⟨(-20073754634013 : ℚ) / 288230376151711744, (101791429861807 : ℚ) / 1152921504606846976⟩, ⟨(-298449486473185 : ℚ) / 288230376151711744, (-1093996458364769 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step119_accepted : step119.check = true := by
  apply step119.check_of_parts ABCFlow.Leg4Trace.Q1.step119_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
