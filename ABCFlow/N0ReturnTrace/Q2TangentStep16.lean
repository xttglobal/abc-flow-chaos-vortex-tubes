/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState17
import ABCFlow.N0ReturnData.Q2TangentState16
import ABCFlow.N0ReturnTrace.Q2Step16

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step16 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step16
  inputBox := box16
  outputBox := box17
  tubeBox := ![![⟨(1440634965441 : ℚ) / 1152921504606846976, (837809198861 : ℚ) / 576460752303423488⟩, ⟨(-4293697755 : ℚ) / 9007199254740992, (-221938303751 : ℚ) / 576460752303423488⟩, ⟨(941169476443 : ℚ) / 576460752303423488, (2041065180621 : ℚ) / 1152921504606846976⟩], ![⟨(-128524888710499 : ℚ) / 1152921504606846976, (-55363627256331 : ℚ) / 576460752303423488⟩, ⟨(-107840958866467 : ℚ) / 288230376151711744, (-101063908688641 : ℚ) / 288230376151711744⟩, ⟨(-99556971479121 : ℚ) / 288230376151711744, (-185363815702639 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step16_accepted : step16.check = true := by
  apply step16.check_of_parts ABCFlow.N0ReturnTrace.Q2.step16_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
