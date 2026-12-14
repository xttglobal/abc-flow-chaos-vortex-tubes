/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState35
import ABCFlow.Leg7Data.Q0TangentState34
import ABCFlow.Leg7Trace.Q0Step34

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step34 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step34
  inputBox := box34
  outputBox := box35
  tubeBox := ![![⟨(1899845240973 : ℚ) / 144115188075855872, (8758192130889 : ℚ) / 576460752303423488⟩, ⟨(-7406035635169 : ℚ) / 1152921504606846976, (-6003951209541 : ℚ) / 1152921504606846976⟩, ⟨(11098079777395 : ℚ) / 1152921504606846976, (12554473575007 : ℚ) / 1152921504606846976⟩], ![⟨(6334768661341 : ℚ) / 144115188075855872, (8010301405439 : ℚ) / 144115188075855872⟩, ⟨(-108007074003083 : ℚ) / 144115188075855872, (-852572285788325 : ℚ) / 1152921504606846976⟩, ⟨(-756935666074043 : ℚ) / 1152921504606846976, (-187465886622697 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step34_accepted : step34.check = true := by
  apply step34.check_of_parts ABCFlow.Leg7Trace.Q0.step34_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
