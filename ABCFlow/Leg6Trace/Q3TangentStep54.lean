/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState55
import ABCFlow.Leg6Data.Q3TangentState54
import ABCFlow.Leg6Trace.Q3Step54

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step54 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step54
  inputBox := box54
  outputBox := box55
  tubeBox := ![![⟨(-12783179005393 : ℚ) / 576460752303423488, (-9475639661149 : ℚ) / 576460752303423488⟩, ⟨(-55016025897497 : ℚ) / 1152921504606846976, (-24102571285363 : ℚ) / 576460752303423488⟩, ⟨(9686836020879 : ℚ) / 288230376151711744, (44410195746859 : ℚ) / 1152921504606846976⟩], ![⟨(-34311088840377 : ℚ) / 288230376151711744, (-4604376326623 : ℚ) / 72057594037927936⟩, ⟨(-239001807125275 : ℚ) / 576460752303423488, (-397131319214013 : ℚ) / 1152921504606846976⟩, ⟨(285666606555381 : ℚ) / 576460752303423488, (152930435848825 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step54_accepted : step54.check = true := by
  apply step54.check_of_parts ABCFlow.Leg6Trace.Q3.step54_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
