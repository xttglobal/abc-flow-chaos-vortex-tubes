/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState35
import ABCFlow.Leg3Data.Q2TangentState34
import ABCFlow.Leg3Trace.Q2Step34

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step34 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step34
  inputBox := box34
  outputBox := box35
  tubeBox := ![![⟨(3389459079577 : ℚ) / 288230376151711744, (15656222806651 : ℚ) / 1152921504606846976⟩, ⟨(-6884010372887 : ℚ) / 1152921504606846976, (-1394434732199 : ℚ) / 288230376151711744⟩, ⟨(2472837424951 : ℚ) / 288230376151711744, (11223006052309 : ℚ) / 1152921504606846976⟩], ![⟨(13488821771053 : ℚ) / 288230376151711744, (17023898607699 : ℚ) / 288230376151711744⟩, ⟨(-794312351751713 : ℚ) / 1152921504606846976, (-196662855014463 : ℚ) / 288230376151711744⟩, ⟨(-341747434902305 : ℚ) / 576460752303423488, (-671949799765883 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step34_accepted : step34.check = true := by
  apply step34.check_of_parts ABCFlow.Leg3Trace.Q2.step34_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
