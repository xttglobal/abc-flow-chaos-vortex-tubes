/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState16
import ABCFlow.Leg6Data.Q2TangentState15
import ABCFlow.Leg6Trace.Q2Step15

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step15 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step15
  inputBox := box15
  outputBox := box16
  tubeBox := ![![⟨(-17890175628113 : ℚ) / 1152921504606846976, (-8747710318615 : ℚ) / 576460752303423488⟩, ⟨(-9698980732667 : ℚ) / 576460752303423488, (-9074359091535 : ℚ) / 576460752303423488⟩, ⟨(-220990385197 : ℚ) / 1152921504606846976, (286483542515 : ℚ) / 1152921504606846976⟩], ![⟨(-114797705360379 : ℚ) / 1152921504606846976, (-3128100952533 : ℚ) / 36028797018963968⟩, ⟨(221819252499967 : ℚ) / 1152921504606846976, (248842422115919 : ℚ) / 1152921504606846976⟩, ⟨(146536379562915 : ℚ) / 576460752303423488, (166654075076305 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step15_accepted : step15.check = true := by
  apply step15.check_of_parts ABCFlow.Leg6Trace.Q2.step15_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
