/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState52
import ABCFlow.N0ReturnData.Q0TangentState51
import ABCFlow.N0ReturnTrace.Q0Step51

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step51 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step51
  inputBox := box51
  outputBox := box52
  tubeBox := ![![⟨(212834566895687 : ℚ) / 1152921504606846976, (62198320489585 : ℚ) / 288230376151711744⟩, ⟨(-97831353057993 : ℚ) / 576460752303423488, (-163892793987861 : ℚ) / 1152921504606846976⟩, ⟨(156176544448767 : ℚ) / 1152921504606846976, (23037619819479 : ℚ) / 144115188075855872⟩], ![⟨(569154872748063 : ℚ) / 576460752303423488, (1339753503490651 : ℚ) / 1152921504606846976⟩, ⟨(-765835420501235 : ℚ) / 576460752303423488, (-683931486337009 : ℚ) / 576460752303423488⟩, ⟨(130904222612447 : ℚ) / 288230376151711744, (360092294264553 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step51_accepted : step51.check = true := by
  apply step51.check_of_parts ABCFlow.N0ReturnTrace.Q0.step51_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
