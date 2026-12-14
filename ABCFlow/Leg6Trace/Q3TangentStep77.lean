/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState78
import ABCFlow.Leg6Data.Q3TangentState77
import ABCFlow.Leg6Trace.Q3Step77

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step77 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step77
  inputBox := box77
  outputBox := box78
  tubeBox := ![![⟨(-19018984930607 : ℚ) / 576460752303423488, (-31888752295147 : ℚ) / 1152921504606846976⟩, ⟨(-8726078943141 : ℚ) / 144115188075855872, (-32586993059183 : ℚ) / 576460752303423488⟩, ⟨(-6532763627285 : ℚ) / 576460752303423488, (-4374360435709 : ℚ) / 1152921504606846976⟩], ![⟨(-295973930863431 : ℚ) / 1152921504606846976, (-59209777157817 : ℚ) / 288230376151711744⟩, ⟨(-869179636742943 : ℚ) / 1152921504606846976, (-836780680650481 : ℚ) / 1152921504606846976⟩, ⟨(-8986075949787 : ℚ) / 36028797018963968, (-95050708681441 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step77_accepted : step77.check = true := by
  apply step77.check_of_parts ABCFlow.Leg6Trace.Q3.step77_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
