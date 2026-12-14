/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState90
import ABCFlow.Leg3Data.Q0TangentState89
import ABCFlow.Leg3Trace.Q0Step89

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step89 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step89
  inputBox := box89
  outputBox := box90
  tubeBox := ![![⟨(-47110421346785 : ℚ) / 1152921504606846976, (-9646262280911 : ℚ) / 576460752303423488⟩, ⟨(-621581714415453 : ℚ) / 1152921504606846976, (-273087938444481 : ℚ) / 576460752303423488⟩, ⟨(-658599669453695 : ℚ) / 1152921504606846976, (-293559714255775 : ℚ) / 576460752303423488⟩], ![⟨(-250247654695723 : ℚ) / 1152921504606846976, (-36349854559733 : ℚ) / 288230376151711744⟩, ⟨(-2564032271340607 : ℚ) / 1152921504606846976, (-563868325001259 : ℚ) / 288230376151711744⟩, ⟨(-1261613500538021 : ℚ) / 576460752303423488, (-1108908582588321 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step89_accepted : step89.check = true := by
  apply step89.check_of_parts ABCFlow.Leg3Trace.Q0.step89_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
