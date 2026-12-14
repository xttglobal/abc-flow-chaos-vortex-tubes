/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState63
import ABCFlow.Leg3Data.Q3TangentState62
import ABCFlow.Leg3Trace.Q3Step62

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step62 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step62
  inputBox := box62
  outputBox := box63
  tubeBox := ![![⟨(75298770757569 : ℚ) / 144115188075855872, (307195692934887 : ℚ) / 576460752303423488⟩, ⟨(-36101911296557 : ℚ) / 72057594037927936, (-559429210081669 : ℚ) / 1152921504606846976⟩, ⟨(457271734088853 : ℚ) / 1152921504606846976, (234888308102577 : ℚ) / 576460752303423488⟩], ![⟨(116824785252059 : ℚ) / 36028797018963968, (3816379203914177 : ℚ) / 1152921504606846976⟩, ⟨(-999385550826451 : ℚ) / 288230376151711744, (-3889162808857465 : ℚ) / 1152921504606846976⟩, ⟨(3065473597960637 : ℚ) / 1152921504606846976, (1578549603645735 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step62_accepted : step62.check = true := by
  apply step62.check_of_parts ABCFlow.Leg3Trace.Q3.step62_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
