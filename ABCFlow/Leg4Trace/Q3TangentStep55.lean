/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState56
import ABCFlow.Leg4Data.Q3TangentState55
import ABCFlow.Leg4Trace.Q3Step55

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step55 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step55
  inputBox := box55
  outputBox := box56
  tubeBox := ![![⟨(81129744476153 : ℚ) / 288230376151711744, (93872008569221 : ℚ) / 288230376151711744⟩, ⟨(-79095032121545 : ℚ) / 288230376151711744, (-268625578886555 : ℚ) / 1152921504606846976⟩, ⟨(249251665439543 : ℚ) / 1152921504606846976, (145342574741929 : ℚ) / 576460752303423488⟩], ![⟨(874907961053247 : ℚ) / 576460752303423488, (254591813406631 : ℚ) / 144115188075855872⟩, ⟨(-533914227261175 : ℚ) / 288230376151711744, (-234431916955963 : ℚ) / 144115188075855872⟩, ⟨(1169414204995225 : ℚ) / 1152921504606846976, (1443472031239661 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step55_accepted : step55.check = true := by
  apply step55.check_of_parts ABCFlow.Leg4Trace.Q3.step55_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
