/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState107
import ABCFlow.Leg3Data.Q0TangentState106
import ABCFlow.Leg3Trace.Q0Step106

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step106 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step106
  inputBox := box106
  outputBox := box107
  tubeBox := ![![⟨(-62999957024491 : ℚ) / 1152921504606846976, (-9692980422189 : ℚ) / 288230376151711744⟩, ⟨(-492017830886667 : ℚ) / 1152921504606846976, (-52804456793655 : ℚ) / 144115188075855872⟩, ⟨(-270997212629249 : ℚ) / 576460752303423488, (-117472484583921 : ℚ) / 288230376151711744⟩], ![⟨(-71240540661923 : ℚ) / 576460752303423488, (-20416000264983 : ℚ) / 576460752303423488⟩, ⟨(-1003697244887335 : ℚ) / 576460752303423488, (-1714331611600521 : ℚ) / 1152921504606846976⟩, ⟨(-2139081019771563 : ℚ) / 1152921504606846976, (-461337165302207 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step106_accepted : step106.check = true := by
  apply step106.check_of_parts ABCFlow.Leg3Trace.Q0.step106_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
