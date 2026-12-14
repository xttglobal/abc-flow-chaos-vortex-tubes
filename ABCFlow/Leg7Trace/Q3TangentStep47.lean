/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState48
import ABCFlow.Leg7Data.Q3TangentState47
import ABCFlow.Leg7Trace.Q3Step47

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step47 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step47
  inputBox := box47
  outputBox := box48
  tubeBox := ![![⟨(13443030196789 : ℚ) / 144115188075855872, (126063079909187 : ℚ) / 1152921504606846976⟩, ⟨(-88475431206047 : ℚ) / 1152921504606846976, (-73581304692225 : ℚ) / 1152921504606846976⟩, ⟨(74904847836695 : ℚ) / 1152921504606846976, (44311822148081 : ℚ) / 576460752303423488⟩], ![⟨(548064738719673 : ℚ) / 1152921504606846976, (324586011986271 : ℚ) / 576460752303423488⟩, ⟨(-538230696279679 : ℚ) / 576460752303423488, (-1018044293935887 : ℚ) / 1152921504606846976⟩, ⟨(-41727600378583 : ℚ) / 288230376151711744, (-56279690697903 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step47_accepted : step47.check = true := by
  apply step47.check_of_parts ABCFlow.Leg7Trace.Q3.step47_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
