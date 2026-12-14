/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState108
import ABCFlow.Leg3Data.Q3TangentState107
import ABCFlow.Leg3Trace.Q3Step107

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step107 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step107
  inputBox := box107
  outputBox := box108
  tubeBox := ![![⟨(-10577247446105 : ℚ) / 288230376151711744, (-19806497997887 : ℚ) / 1152921504606846976⟩, ⟨(-434953930097631 : ℚ) / 1152921504606846976, (-372240503253647 : ℚ) / 1152921504606846976⟩, ⟨(-484019478336297 : ℚ) / 1152921504606846976, (-104978316908277 : ℚ) / 288230376151711744⟩], ![⟨(-60624789091965 : ℚ) / 1152921504606846976, (17032498052265 : ℚ) / 576460752303423488⟩, ⟨(-56156505374937 : ℚ) / 36028797018963968, (-764177905996169 : ℚ) / 576460752303423488⟩, ⟨(-60573530353421 : ℚ) / 36028797018963968, (-837435742365907 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step107_accepted : step107.check = true := by
  apply step107.check_of_parts ABCFlow.Leg3Trace.Q3.step107_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
