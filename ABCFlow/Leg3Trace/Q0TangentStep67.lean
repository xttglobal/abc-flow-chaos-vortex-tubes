/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState68
import ABCFlow.Leg3Data.Q0TangentState67
import ABCFlow.Leg3Trace.Q0Step67

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step67 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step67
  inputBox := box67
  outputBox := box68
  tubeBox := ![![⟨(401410664601989 : ℚ) / 1152921504606846976, (28249049486521 : ℚ) / 72057594037927936⟩, ⟨(-217734326159663 : ℚ) / 576460752303423488, (-96995417740769 : ℚ) / 288230376151711744⟩, ⟨(238325181760281 : ℚ) / 1152921504606846976, (293438763421323 : ℚ) / 1152921504606846976⟩], ![⟨(146450724355981 : ℚ) / 72057594037927936, (2687852371572455 : ℚ) / 1152921504606846976⟩, ⟨(-2947935847161307 : ℚ) / 1152921504606846976, (-2607649390703329 : ℚ) / 1152921504606846976⟩, ⟨(911381722669419 : ℚ) / 576460752303423488, (1076853846732049 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step67_accepted : step67.check = true := by
  apply step67.check_of_parts ABCFlow.Leg3Trace.Q0.step67_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
