/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState50
import ABCFlow.Leg6Data.Q2TangentState49
import ABCFlow.Leg6Trace.Q2Step49

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step49 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step49
  inputBox := box49
  outputBox := box50
  tubeBox := ![![⟨(-4801475829 : ℚ) / 9007199254740992, (2490247012983 : ℚ) / 1152921504606846976⟩, ⟨(-3825080549955 : ℚ) / 144115188075855872, (-14035265120505 : ℚ) / 576460752303423488⟩, ⟨(20363328895735 : ℚ) / 1152921504606846976, (720174938943 : ℚ) / 36028797018963968⟩], ![⟨(47789416960919 : ℚ) / 576460752303423488, (122027346953691 : ℚ) / 1152921504606846976⟩, ⟨(-153492170486403 : ℚ) / 1152921504606846976, (-104477648884507 : ℚ) / 1152921504606846976⟩, ⟨(487901307564455 : ℚ) / 1152921504606846976, (61423243086845 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step49_accepted : step49.check = true := by
  apply step49.check_of_parts ABCFlow.Leg6Trace.Q2.step49_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
