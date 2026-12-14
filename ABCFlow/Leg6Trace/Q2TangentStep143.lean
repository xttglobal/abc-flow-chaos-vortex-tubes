/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState144
import ABCFlow.Leg6Data.Q2TangentState143
import ABCFlow.Leg6Trace.Q2Step143

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step143 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step143
  inputBox := box143
  outputBox := box144
  tubeBox := ![![⟨(-178975756926193 : ℚ) / 1152921504606846976, (-77737092819681 : ℚ) / 576460752303423488⟩, ⟨(111974840591155 : ℚ) / 288230376151711744, (250974810579465 : ℚ) / 576460752303423488⟩, ⟨(258028744835641 : ℚ) / 576460752303423488, (583748894871921 : ℚ) / 1152921504606846976⟩], ![⟨(225411388253119 : ℚ) / 1152921504606846976, (154614027659289 : ℚ) / 576460752303423488⟩, ⟨(-184384489907643 : ℚ) / 144115188075855872, (-21026951051613 : ℚ) / 18014398509481984⟩, ⟨(-572140986029039 : ℚ) / 576460752303423488, (-7334030912423 : ℚ) / 9007199254740992⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step143_accepted : step143.check = true := by
  apply step143.check_of_parts ABCFlow.Leg6Trace.Q2.step143_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
