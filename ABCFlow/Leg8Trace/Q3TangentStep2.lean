/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState3
import ABCFlow.Leg8Trace.Q3TangentStep1
import ABCFlow.Leg8Trace.Q3Step2

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step2 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step2
  inputBox := box2
  outputBox := box3
  tubeBox := ![![⟨(-831883594279 : ℚ) / 1152921504606846976, (-795629609985 : ℚ) / 1152921504606846976⟩, ⟨(-2119755907625 : ℚ) / 1152921504606846976, (-252572248287 : ℚ) / 144115188075855872⟩, ⟨(119106517641 : ℚ) / 288230376151711744, (718014920073 : ℚ) / 1152921504606846976⟩], ![⟨(-378750196342093 : ℚ) / 1152921504606846976, (-23546511311447 : ℚ) / 72057594037927936⟩, ⟨(37812364428815 : ℚ) / 1152921504606846976, (43187246407483 : ℚ) / 576460752303423488⟩, ⟨(-9910197244843 : ℚ) / 288230376151711744, (-12741858315295 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step2_accepted : step2.check = true := by
  apply step2.check_of_parts ABCFlow.Leg8Trace.Q3.step2_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
