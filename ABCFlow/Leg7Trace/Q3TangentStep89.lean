/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState90
import ABCFlow.Leg7Data.Q3TangentState89
import ABCFlow.Leg7Trace.Q3Step89

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step89 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step89
  inputBox := box89
  outputBox := box90
  tubeBox := ![![⟨(-27808222123415 : ℚ) / 1152921504606846976, (38954981775 : ℚ) / 9007199254740992⟩, ⟨(-711588561023489 : ℚ) / 1152921504606846976, (-623545596310661 : ℚ) / 1152921504606846976⟩, ⟨(-763291232176487 : ℚ) / 1152921504606846976, (-339639660015599 : ℚ) / 576460752303423488⟩], ![⟨(-179944104658973 : ℚ) / 1152921504606846976, (-68020611419883 : ℚ) / 1152921504606846976⟩, ⟨(-2614543128221069 : ℚ) / 1152921504606846976, (-1147440810210857 : ℚ) / 576460752303423488⟩, ⟨(-2568857419584829 : ℚ) / 1152921504606846976, (-2248107829673433 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step89_accepted : step89.check = true := by
  apply step89.check_of_parts ABCFlow.Leg7Trace.Q3.step89_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
