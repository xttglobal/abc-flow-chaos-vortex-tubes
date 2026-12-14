/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState9
import ABCFlow.Leg6Data.Q0TangentState8
import ABCFlow.Leg6Trace.Q0Step8

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step8 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step8
  inputBox := box8
  outputBox := box9
  tubeBox := ![![⟨(-14629135418625 : ℚ) / 1152921504606846976, (-3532284133121 : ℚ) / 288230376151711744⟩, ⟨(-2822531312985 : ℚ) / 288230376151711744, (-5075446457871 : ℚ) / 576460752303423488⟩, ⟨(733218599573 : ℚ) / 576460752303423488, (1512066104309 : ℚ) / 1152921504606846976⟩], ![⟨(-9136934565715 : ℚ) / 288230376151711744, (-29389565832737 : ℚ) / 1152921504606846976⟩, ⟨(15335465888333 : ℚ) / 144115188075855872, (130105825531875 : ℚ) / 1152921504606846976⟩, ⟨(56776130208885 : ℚ) / 576460752303423488, (131730077084325 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step8_accepted : step8.check = true := by
  apply step8.check_of_parts ABCFlow.Leg6Trace.Q0.step8_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
