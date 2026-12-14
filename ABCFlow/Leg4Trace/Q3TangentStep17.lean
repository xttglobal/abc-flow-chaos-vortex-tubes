/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState18
import ABCFlow.Leg4Data.Q3TangentState17
import ABCFlow.Leg4Trace.Q3Step17

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step17 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step17
  inputBox := box17
  outputBox := box18
  tubeBox := ![![⟨(1364156298061 : ℚ) / 1152921504606846976, (1569752442973 : ℚ) / 1152921504606846976⟩, ⟨(-2995466453 : ℚ) / 9007199254740992, (-313440780597 : ℚ) / 1152921504606846976⟩, ⟨(1657293656063 : ℚ) / 1152921504606846976, (1805693248447 : ℚ) / 1152921504606846976⟩], ![⟨(-113721680030343 : ℚ) / 1152921504606846976, (-97888975477131 : ℚ) / 1152921504606846976⟩, ⟨(-57315807621661 : ℚ) / 144115188075855872, (-53886093400483 : ℚ) / 144115188075855872⟩, ⟨(-427187749770465 : ℚ) / 1152921504606846976, (-399656915755017 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step17_accepted : step17.check = true := by
  apply step17.check_of_parts ABCFlow.Leg4Trace.Q3.step17_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
