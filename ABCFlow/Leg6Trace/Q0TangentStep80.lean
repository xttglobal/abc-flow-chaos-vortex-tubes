/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState81
import ABCFlow.Leg6Data.Q0TangentState80
import ABCFlow.Leg6Trace.Q0Step80

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step80 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step80
  inputBox := box80
  outputBox := box81
  tubeBox := ![![⟨(-24846485644791 : ℚ) / 1152921504606846976, (-1330031760741 : ℚ) / 72057594037927936⟩, ⟨(-61530403364419 : ℚ) / 1152921504606846976, (-59647262561421 : ℚ) / 1152921504606846976⟩, ⟨(-8058292146899 : ℚ) / 288230376151711744, (-12907523863195 : ℚ) / 576460752303423488⟩], ![⟨(-41198764443045 : ℚ) / 288230376151711744, (-128277951599819 : ℚ) / 1152921504606846976⟩, ⟨(-831698804192733 : ℚ) / 1152921504606846976, (-826075919190879 : ℚ) / 1152921504606846976⟩, ⟨(-127212794101617 : ℚ) / 288230376151711744, (-434810033455613 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step80_accepted : step80.check = true := by
  apply step80.check_of_parts ABCFlow.Leg6Trace.Q0.step80_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
