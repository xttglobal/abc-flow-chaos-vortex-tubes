/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState18
import ABCFlow.Leg2Data.Q1TangentState17
import ABCFlow.Leg2Trace.Q1Step17

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step17 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step17
  inputBox := box17
  outputBox := box18
  tubeBox := ![![⟨(1558977281333 : ℚ) / 1152921504606846976, (1793604347069 : ℚ) / 1152921504606846976⟩, ⟨(-215957059679 : ℚ) / 576460752303423488, (-175763473797 : ℚ) / 576460752303423488⟩, ⟨(1899071786697 : ℚ) / 1152921504606846976, (2068850135949 : ℚ) / 1152921504606846976⟩], ![⟨(-112514685615933 : ℚ) / 1152921504606846976, (-48249158273199 : ℚ) / 576460752303423488⟩, ⟨(-458588863840763 : ℚ) / 1152921504606846976, (-215606694292903 : ℚ) / 576460752303423488⟩, ⟨(-425304519545369 : ℚ) / 1152921504606846976, (-397916646683077 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step17_accepted : step17.check = true := by
  apply step17.check_of_parts ABCFlow.Leg2Trace.Q1.step17_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
