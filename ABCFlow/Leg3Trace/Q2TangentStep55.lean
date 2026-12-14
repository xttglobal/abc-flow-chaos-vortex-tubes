/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState56
import ABCFlow.Leg3Data.Q2TangentState55
import ABCFlow.Leg3Trace.Q2Step55

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step55 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step55
  inputBox := box55
  outputBox := box56
  tubeBox := ![![⟨(336449434631429 : ℚ) / 1152921504606846976, (24128197873653 : ℚ) / 72057594037927936⟩, ⟨(-327587503287265 : ℚ) / 1152921504606846976, (-70085906925039 : ℚ) / 288230376151711744⟩, ⟨(63909485687095 : ℚ) / 288230376151711744, (295320343611909 : ℚ) / 1152921504606846976⟩], ![⟨(129826891807539 : ℚ) / 72057594037927936, (2395417080313979 : ℚ) / 1152921504606846976⟩, ⟨(-1237013708798711 : ℚ) / 576460752303423488, (-2178052562464839 : ℚ) / 1152921504606846976⟩, ⟨(716293420967771 : ℚ) / 576460752303423488, (54139598649595 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step55_accepted : step55.check = true := by
  apply step55.check_of_parts ABCFlow.Leg3Trace.Q2.step55_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
