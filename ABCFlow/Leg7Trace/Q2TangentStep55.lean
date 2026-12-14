/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState56
import ABCFlow.Leg7Data.Q2TangentState55
import ABCFlow.Leg7Trace.Q2Step55

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step55 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step55
  inputBox := box55
  outputBox := box56
  tubeBox := ![![⟨(375113896603841 : ℚ) / 1152921504606846976, (216817217338525 : ℚ) / 576460752303423488⟩, ⟨(-360972973598173 : ℚ) / 1152921504606846976, (-306445557766555 : ℚ) / 1152921504606846976⟩, ⟨(140997424046433 : ℚ) / 576460752303423488, (82140972108395 : ℚ) / 288230376151711744⟩], ![⟨(1991698003165005 : ℚ) / 1152921504606846976, (1157771098984353 : ℚ) / 576460752303423488⟩, ⟨(-2421577721389917 : ℚ) / 1152921504606846976, (-1064722228879293 : ℚ) / 576460752303423488⟩, ⟨(1284124667873551 : ℚ) / 1152921504606846976, (1589622333828755 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step55_accepted : step55.check = true := by
  apply step55.check_of_parts ABCFlow.Leg7Trace.Q2.step55_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
