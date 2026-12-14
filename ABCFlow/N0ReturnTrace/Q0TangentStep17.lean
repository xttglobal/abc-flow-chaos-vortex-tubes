/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState18
import ABCFlow.N0ReturnData.Q0TangentState17
import ABCFlow.N0ReturnTrace.Q0Step17

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step17 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step17
  inputBox := box17
  outputBox := box18
  tubeBox := ![![⟨(1675745932167 : ℚ) / 1152921504606846976, (481989304375 : ℚ) / 288230376151711744⟩, ⟨(-464221328071 : ℚ) / 1152921504606846976, (-377815006471 : ℚ) / 1152921504606846976⟩, ⟨(7974072785 : ℚ) / 4503599627370496, (1111932036577 : ℚ) / 576460752303423488⟩], ![⟨(-28131634946687 : ℚ) / 288230376151711744, (-48255429284627 : ℚ) / 576460752303423488⟩, ⟨(-458565986440367 : ℚ) / 1152921504606846976, (-215597555490111 : ℚ) / 576460752303423488⟩, ⟨(-425278791832261 : ℚ) / 1152921504606846976, (-99473268955581 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step17_accepted : step17.check = true := by
  apply step17.check_of_parts ABCFlow.N0ReturnTrace.Q0.step17_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
