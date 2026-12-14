/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState111
import ABCFlow.Leg2Data.Q3TangentState110
import ABCFlow.Leg2Trace.Q3Step110

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step110 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step110
  inputBox := box110
  outputBox := box111
  tubeBox := ![![⟨(15362648649191 : ℚ) / 1152921504606846976, (33669246594291 : ℚ) / 1152921504606846976⟩, ⟨(-18665958621467 : ℚ) / 72057594037927936, (-126016615674605 : ℚ) / 576460752303423488⟩, ⟨(-359382656444831 : ℚ) / 1152921504606846976, (-159005461397289 : ℚ) / 576460752303423488⟩], ![⟨(42927776564841 : ℚ) / 288230376151711744, (7634676647217 : ℚ) / 36028797018963968⟩, ⟨(-1166146636768651 : ℚ) / 1152921504606846976, (-971051175966639 : ℚ) / 1152921504606846976⟩, ⟨(-1389440225709195 : ℚ) / 1152921504606846976, (-1230746834860211 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step110_accepted : step110.check = true := by
  apply step110.check_of_parts ABCFlow.Leg2Trace.Q3.step110_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
