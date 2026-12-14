/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState24
import ABCFlow.Leg2Data.Q3TangentState23
import ABCFlow.Leg2Trace.Q3Step23

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step23 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step23
  inputBox := box23
  outputBox := box24
  tubeBox := ![![⟨(1694218261243 : ℚ) / 576460752303423488, (959963557137 : ℚ) / 288230376151711744⟩, ⟨(-264080885759 : ℚ) / 576460752303423488, (-13121448435 : ℚ) / 36028797018963968⟩, ⟨(3288970152431 : ℚ) / 1152921504606846976, (3624150894575 : ℚ) / 1152921504606846976⟩], ![⟨(-21859317830587 : ℚ) / 576460752303423488, (-34679515207549 : ℚ) / 1152921504606846976⟩, ⟨(-621889018542963 : ℚ) / 1152921504606846976, (-594842878468177 : ℚ) / 1152921504606846976⟩, ⟨(-581585625843757 : ℚ) / 1152921504606846976, (-556186966115257 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step23_accepted : step23.check = true := by
  apply step23.check_of_parts ABCFlow.Leg2Trace.Q3.step23_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
