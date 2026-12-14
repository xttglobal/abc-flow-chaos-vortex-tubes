/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState101
import ABCFlow.N0ReturnData.Q3TangentState100
import ABCFlow.N0ReturnTrace.Q3Step100

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step100 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step100
  inputBox := box100
  outputBox := box101
  tubeBox := ![![⟨(-56826029554313 : ℚ) / 288230376151711744, (-6315387850227 : ℚ) / 36028797018963968⟩, ⟨(-266441240270305 : ℚ) / 288230376151711744, (-969209879845561 : ℚ) / 1152921504606846976⟩, ⟨(-141388497737017 : ℚ) / 144115188075855872, (-518038048220821 : ℚ) / 576460752303423488⟩], ![⟨(-737022973389169 : ℚ) / 1152921504606846976, (-157623736175277 : ℚ) / 288230376151711744⟩, ⟨(-1937361462558011 : ℚ) / 576460752303423488, (-3507405941156691 : ℚ) / 1152921504606846976⟩, ⟨(-1997096141058793 : ℚ) / 576460752303423488, (-3636931248978603 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step100_accepted : step100.check = true := by
  apply step100.check_of_parts ABCFlow.N0ReturnTrace.Q3.step100_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
