/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState82
import ABCFlow.Leg7Data.Q1TangentState81
import ABCFlow.Leg7Trace.Q1Step81

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step81 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step81
  inputBox := box81
  outputBox := box82
  tubeBox := ![![⟨(70743388928709 : ℚ) / 576460752303423488, (155818430126153 : ℚ) / 1152921504606846976⟩, ⟨(-140985867817295 : ℚ) / 576460752303423488, (-131113693726465 : ℚ) / 576460752303423488⟩, ⟨(-297402577585905 : ℚ) / 1152921504606846976, (-257959420739307 : ℚ) / 1152921504606846976⟩], ![⟨(447991947776315 : ℚ) / 1152921504606846976, (16450067883863 : ℚ) / 36028797018963968⟩, ⟨(-1184983969798607 : ℚ) / 1152921504606846976, (-1133634819395437 : ℚ) / 1152921504606846976⟩, ⟨(-412838410919133 : ℚ) / 576460752303423488, (-165682851101897 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step81_accepted : step81.check = true := by
  apply step81.check_of_parts ABCFlow.Leg7Trace.Q1.step81_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
