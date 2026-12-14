/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState80
import ABCFlow.Leg8Data.Q1TangentState79
import ABCFlow.Leg8Trace.Q1Step79

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step79 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step79
  inputBox := box79
  outputBox := box80
  tubeBox := ![![⟨(73114461320311 : ℚ) / 576460752303423488, (160367572330541 : ℚ) / 1152921504606846976⟩, ⟨(-247709080578605 : ℚ) / 1152921504606846976, (-117349599671347 : ℚ) / 576460752303423488⟩, ⟨(-61183075357547 : ℚ) / 288230376151711744, (-208837060242837 : ℚ) / 1152921504606846976⟩], ![⟨(233491752102617 : ℚ) / 576460752303423488, (272171739971749 : ℚ) / 576460752303423488⟩, ⟨(-257928491386817 : ℚ) / 288230376151711744, (-504932836471035 : ℚ) / 576460752303423488⟩, ⟨(-18933391921001 : ℚ) / 36028797018963968, (-57392384374981 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step79_accepted : step79.check = true := by
  apply step79.check_of_parts ABCFlow.Leg8Trace.Q1.step79_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
