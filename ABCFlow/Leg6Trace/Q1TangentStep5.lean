/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState6
import ABCFlow.Leg6Data.Q1TangentState5
import ABCFlow.Leg6Trace.Q1Step5

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step5 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step5
  inputBox := box5
  outputBox := box6
  tubeBox := ![![⟨(-13276474559015 : ℚ) / 1152921504606846976, (-6467349805357 : ℚ) / 576460752303423488⟩, ⟨(-7878614084859 : ℚ) / 1152921504606846976, (-828725267785 : ℚ) / 144115188075855872⟩, ⟨(604604304241 : ℚ) / 576460752303423488, (344829330515 : ℚ) / 288230376151711744⟩], ![⟨(-8760949547559 : ℚ) / 576460752303423488, (-12713625480295 : ℚ) / 1152921504606846976⟩, ⟨(54421593708069 : ℚ) / 576460752303423488, (112222441683577 : ℚ) / 1152921504606846976⟩, ⟨(66694707673029 : ℚ) / 1152921504606846976, (81322778780651 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step5_accepted : step5.check = true := by
  apply step5.check_of_parts ABCFlow.Leg6Trace.Q1.step5_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
