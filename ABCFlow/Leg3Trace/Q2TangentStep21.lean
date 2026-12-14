/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState22
import ABCFlow.Leg3Data.Q2TangentState21
import ABCFlow.Leg3Trace.Q2Step21

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step21 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step21
  inputBox := box21
  outputBox := box22
  tubeBox := ![![⟨(1229604116157 : ℚ) / 576460752303423488, (87075189103 : ℚ) / 36028797018963968⟩, ⟨(-40836319301 : ℚ) / 144115188075855872, (-146060154925 : ℚ) / 576460752303423488⟩, ⟨(2530669044217 : ℚ) / 1152921504606846976, (2782552142929 : ℚ) / 1152921504606846976⟩], ![⟨(-62815699139499 : ℚ) / 1152921504606846976, (-52205065688963 : ℚ) / 1152921504606846976⟩, ⟨(-71084391911801 : ℚ) / 144115188075855872, (-4226176241717 : ℚ) / 9007199254740992⟩, ⟨(-133063261050981 : ℚ) / 288230376151711744, (-505537715923343 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step21_accepted : step21.check = true := by
  apply step21.check_of_parts ABCFlow.Leg3Trace.Q2.step21_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
