/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState15
import ABCFlow.Leg6Data.Q0TangentState14
import ABCFlow.Leg6Trace.Q0Step14

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step14 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step14
  inputBox := box14
  outputBox := box15
  tubeBox := ![![⟨(-8797949402231 : ℚ) / 576460752303423488, (-2141201745381 : ℚ) / 144115188075855872⟩, ⟨(-18149586729561 : ℚ) / 1152921504606846976, (-8473065262131 : ℚ) / 576460752303423488⟩, ⟨(286468804253 : ℚ) / 1152921504606846976, (340682174967 : ℚ) / 576460752303423488⟩], ![⟨(-100103195195373 : ℚ) / 1152921504606846976, (-86690195844641 : ℚ) / 1152921504606846976⟩, ⟨(199031428623037 : ℚ) / 1152921504606846976, (221813707070743 : ℚ) / 1152921504606846976⟩, ⟨(257618774467745 : ℚ) / 1152921504606846976, (146534843521829 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step14_accepted : step14.check = true := by
  apply step14.check_of_parts ABCFlow.Leg6Trace.Q0.step14_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
