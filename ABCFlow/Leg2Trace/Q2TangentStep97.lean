/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState98
import ABCFlow.Leg2Data.Q2TangentState97
import ABCFlow.Leg2Trace.Q2Step97

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step97 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step97
  inputBox := box97
  outputBox := box98
  tubeBox := ![![⟨(-239281997004201 : ℚ) / 1152921504606846976, (-228116335188045 : ℚ) / 1152921504606846976⟩, ⟨(-140712056835017 : ℚ) / 144115188075855872, (-275339226789025 : ℚ) / 288230376151711744⟩, ⟨(-1173275856037245 : ℚ) / 1152921504606846976, (-287741806426715 : ℚ) / 288230376151711744⟩], ![⟨(-864371406194907 : ℚ) / 1152921504606846976, (-832356916627973 : ℚ) / 1152921504606846976⟩, ⟨(-1091541908939435 : ℚ) / 288230376151711744, (-2124154565455693 : ℚ) / 576460752303423488⟩, ⟨(-4421665974435373 : ℚ) / 1152921504606846976, (-4307727392257207 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step97_accepted : step97.check = true := by
  apply step97.check_of_parts ABCFlow.Leg2Trace.Q2.step97_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
